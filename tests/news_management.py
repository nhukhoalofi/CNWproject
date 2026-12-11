"""Kiểm thử luồng biên tập tin tức qua HTTP trên cơ sở dữ liệu thử nghiệm."""

import argparse
import os
from urllib.parse import parse_qs, urlsplit
from uuid import uuid4

from smoke import Browser, Page, check, query, registration


class EditorPage(Page):
    def __init__(self, body):
        self.versions = set()
        super().__init__(body)

    def handle_starttag(self, tag, attrs):
        super().handle_starttag(tag, attrs)
        fields = dict(attrs)
        value = fields.get('value', '')
        if tag == 'input' and fields.get('name') == 'version' and value.isdecimal():
            self.versions.add(int(value))


def editor_version(admin, editor):
    versions = EditorPage(admin.call(editor)).versions
    check(len(versions) == 1, f'{editor}: thiếu hoặc trùng phiên bản chỉnh sửa')
    return versions.pop()


def news_ids(admin, keyword, status=''):
    result = Page(admin.call(query('/admin/news', q=keyword, status=status)))
    return {
        parse_qs(target.query)['id'][0]
        for href in result.links
        if (target := urlsplit(href)).path.endswith('/admin/news/edit') and 'id' in parse_qs(target.query)
    }


def check_public(guest, member, slug, visible, *content):
    article = query('/news/article', slug=slug)
    for browser in (guest, member):
        browser.call(article, 200 if visible else 404, includes=content if visible else ())
        for route in ('/', '/news'):
            links = Page(browser.call(route)).links
            found = any(urlsplit(href).path.endswith('/news/article')
                        and parse_qs(urlsplit(href).query).get('slug') == [slug] for href in links)
            check(found == visible, f'{route}: trạng thái hiển thị bài viết không đúng')


def run(base, email, password):
    guest, member, admin = (Browser(base) for _ in range(3))
    suffix = uuid4().hex[:12]
    member_email = f'news-member-{suffix}@example.com'
    member_password = 'Dut-test-' + uuid4().hex
    member.call('/register', 303, form=registration(member_email, member_password, member.token('/register')),
                redirect='/login')
    member.login(member_email, member_password)
    admin.login(email, password)

    member_token = member.token('/favorites')
    admin_token = admin.token('/admin/news/new')
    for route in ('/admin/news', '/admin/news/new', '/admin/news/edit?id=1'):
        guest.call(route, 303, redirect='/login')
        member.call(route, 403)
    for action in ('create', 'update', 'publish', 'unpublish'):
        route = '/admin/news/' + action
        guest.call(route, 403, form={})
        member.call(route, 403, form={'csrfToken': member_token})

    slug = 'nghiem-thu-tin-' + suffix
    title = 'Bản tin kiểm thử ' + suffix
    form = {
        'slug': slug,
        'title': title,
        'category': 'Hoạt động sinh viên',
        'summary': 'Bản tin dùng để kiểm tra quy trình xuất bản.',
        'image': '/assets/images/dut-news-do-thi.webp',
        'imageAlt': 'Sinh viên tại buổi hội thảo đồ án xây dựng đô thị',
        'source': 'Nhóm kiểm thử DUT',
        'body': 'Nội dung tin đã được chuẩn bị.\n\nĐoạn thứ hai của bài viết.',
    }
    admin.call('/admin/news/create', 403, form=form)
    admin.call('/admin/news/create', 400, form={**form, 'title': '', 'csrfToken': admin_token})
    admin.call('/admin/news/create', 303, form={**form, 'csrfToken': admin_token})

    drafts = news_ids(admin, title, 'draft')
    check(len(drafts) == 1, 'Bản nháp phải xuất hiện đúng một lần trong danh sách quản trị')
    article_id = drafts.pop()
    editor = query('/admin/news/edit', id=article_id)
    check(not news_ids(admin, title, 'published'), 'Bản nháp bị xếp vào tin đã đăng')
    check_public(guest, member, slug, False)
    admin.call('/admin/news/create', 409, form={**form, 'csrfToken': admin_token})

    edited_title = 'Bản tin đã cập nhật ' + suffix
    editable = {key: value for key, value in form.items() if key != 'slug'}
    initial_version = editor_version(admin, editor)
    revision = {'id': article_id, 'version': initial_version, 'csrfToken': admin_token}
    admin.call('/admin/news/update', 303, form={**editable, **revision, 'title': edited_title}, redirect=editor)
    admin.call('/admin/news/update', 409, form={**editable, **revision})

    publish = {**revision, 'version': editor_version(admin, editor)}
    admin.call('/admin/news/publish', 303, form=publish, redirect=editor)
    try:
        check(news_ids(admin, edited_title, 'published') == {article_id}, 'Danh sách thiếu tin đã đăng')
        check_public(guest, member, slug, True, edited_title, 'Đoạn thứ hai của bài viết.')
        admin.call(query('/admin/news/unpublish', id=article_id), 405)
        admin.call('/admin/news/unpublish', 409, form=publish)
    finally:
        latest = {**revision, 'version': editor_version(admin, editor)}
        admin.call('/admin/news/unpublish', 303, form=latest, redirect=editor)

    check(news_ids(admin, edited_title, 'hidden') == {article_id}, 'Tin đã gỡ phải còn trong quản trị')
    check_public(guest, member, slug, False)
    print('PASS quyền Admin, nháp, chỉnh sửa phiên bản, xuất bản và gỡ tin')


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('base_url', help='URL bản triển khai thử nghiệm, gồm context path')
    args = parser.parse_args()
    email = os.environ.get('DUT_TEST_ADMIN_EMAIL')
    password = os.environ.get('DUT_TEST_ADMIN_PASSWORD')
    if not email or not password:
        parser.error('Đặt DUT_TEST_ADMIN_EMAIL và DUT_TEST_ADMIN_PASSWORD trước khi chạy.')
    run(args.base_url.rstrip('/'), email, password)
