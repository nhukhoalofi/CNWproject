"""Kiểm thử luồng JSP–Servlet qua HTTP trên cơ sở dữ liệu thử nghiệm."""

import argparse
import os
from html.parser import HTMLParser
from http.cookiejar import CookieJar
from urllib.error import HTTPError
from urllib.parse import parse_qs, urlencode, urlsplit
from urllib.request import HTTPCookieProcessor, HTTPRedirectHandler, Request, build_opener
from uuid import uuid4


class NoRedirect(HTTPRedirectHandler):
    def redirect_request(self, request, fp, code, message, headers, new_url):
        return None


class Page(HTMLParser):
    def __init__(self, body):
        super().__init__()
        self.token = None
        self.links = []
        self.options = []
        self.feed(body)

    def handle_starttag(self, tag, attrs):
        values = dict(attrs)
        if tag == 'input' and values.get('name') == 'csrfToken':
            self.token = values.get('value')
        if tag == 'a' and values.get('href'):
            self.links.append(values['href'])
        if tag == 'option' and (values.get('value') or '').isdigit():
            self.options.append(values['value'])

    def major_ids(self):
        return {
            query['id'][0]
            for href in self.links
            if (target := urlsplit(href)).path.endswith('/major')
            and (query := parse_qs(target.query)).get('id')
        }


def check(condition, message):
    if not condition:
        raise AssertionError(message)


class Browser:
    def __init__(self, base):
        self.base = base
        self.cookies = CookieJar()
        self.opener = build_opener(NoRedirect(), HTTPCookieProcessor(self.cookies))

    def call(self, path, expected=200, *, form=None, redirect=None, includes=()):
        data = None if form is None else urlencode(form).encode('ascii')
        request = Request(self.base + path, data=data)
        try:
            response = self.opener.open(request, timeout=15)
        except HTTPError as error:
            response = error
        with response:
            status = response.code
            location = response.headers.get('Location')
            body = response.read().decode('utf-8', errors='replace')
        check(status == expected, f'{request.get_method()} {path}: expected {expected}, received {status}')
        if redirect is not None:
            expected_path = urlsplit(self.base).path + redirect
            check(location and location.endswith(expected_path),
                  f'{path}: expected redirect to {expected_path}, received {location}')
        for phrase in includes:
            check(phrase.casefold() in body.casefold(), f'{path}: missing {phrase!r}')
        return body

    def token(self, path):
        token = Page(self.call(path)).token
        check(bool(token), f'{path}: missing form token')
        return token

    def session_id(self):
        return next((cookie.value for cookie in self.cookies if cookie.name == 'JSESSIONID'), None)

    def login(self, email, password):
        token = self.token('/login')
        session = self.session_id()
        self.call('/login', 303, form={'email': email, 'password': password, 'csrfToken': token}, redirect='/')
        check(session and self.session_id() and session != self.session_id(), 'Login did not rotate JSESSIONID')
        check(self.token('/favorites') != token, 'Login did not rotate the form token')


def query(path, **parameters):
    return path + '?' + urlencode(parameters)


def registration(email, password, token):
    return {'name': 'Sinh viên Kiểm Thử', 'email': email, 'password': password,
            'confirmPassword': password, 'csrfToken': token}


def run(base, admin_email, admin_password):
    guest, user, other, admin = (Browser(base) for _ in range(4))
    homepage = guest.call('/', includes=('campus.webp', 'dut-giang-duong.webp', 'dut-smart-campus.webp',
                                         'id="dut-news-home-title">Tin tức',
                                         'id="overview-title">Bách khoa Đà Nẵng',
                                         'id="featured-title">Ngành đào tạo nổi bật',
                                         'id="dut-campus-title">Một vòng Bách khoa'))
    check('portal-gallery-controls' not in homepage and 'gallery-rotation' not in homepage,
          'The campus carousel must not have controls')
    news_index = Page(guest.call('/news', includes=('Tin tức', 'NIRSafe Food', '11/12/2026')))
    news_links = {href for href in news_index.links if urlsplit(href).path.endswith('/news/article')}
    check(len(news_links) >= 5, 'Missing news articles')
    for link in sorted(news_links):
        article = guest.call(link.removeprefix(urlsplit(base).path),
                             includes=('id="dut-news-article-title"', 'Nguồn tin', 'Về danh sách tin'))
        check(all(not urlsplit(href).netloc for href in Page(article).links), 'News article links leave the site')
    guest.call('/news/article?slug=khong-ton-tai', 404)
    guest.call('/news/article', 404)
    guest.call('/WEB-INF/data/news.properties', 404)
    section_content = {
        '/about': ('Giới thiệu về trường', 'Khoa và đơn vị hỗ trợ'),
        '/about/history': ('Lịch sử hình thành', 'Viện Đại học Đà Nẵng', 'history-30-years.webp'),
        '/about/mission': ('Sứ mạng và tầm nhìn', 'Tầm nhìn đến năm 2045'),
        '/about/accreditation': ('Kiểm định chất lượng', 'HCERES', 'datetime="2029-04"'),
        '/students/union': ('Đoàn Thanh niên', 'Hội Sinh viên', 'Sinh viên 5 tốt'),
        '/students/clubs': ('Câu lạc bộ sinh viên', 'Pioneer', 'HUGO'),
        '/students/activities': ('Hoạt động sinh viên', 'Nghiên cứu'),
        '/facilities': ('Cơ sở vật chất', 'dut-toa-s-2026.webp'),
        '/facilities/map': ('Sơ đồ khuôn viên', 'id="so-do"', '/facilities/library#thu-vien'),
        '/facilities/gallery': ('Khuôn viên và giảng đường', 'id="khu-a"', 'id="khu-f"'),
        '/facilities/library': ('Thư viện và học liệu', 'id="thu-vien"'),
        '/facilities/labs': ('Phòng thí nghiệm', 'id="phong-thi-nghiem"', 'dut-phong-robot-2026.webp'),
    }
    for path, content in section_content.items():
        guest.call(path, includes=content)
    guest.call('/about/khong-ton-tai', 404)
    guest.call('/students/khong-ton-tai', 404)
    guest.call('/facilities/khong-ton-tai', 404)
    department_page = Page(guest.call('/departments', includes=('Khoa Công nghệ thông tin', 'Các đơn vị hỗ trợ')))
    check('https://dut.udn.vn/Phong/CTSV' in department_page.links, 'Department sites must remain available')
    guest.call('/contact', includes=('54 Nguyễn Lương Bằng', 'tchc.dhbk@dut.udn.vn'))
    guest.call('/assets/images/campus.webp')
    guest.call('/assets/images/credits.html', includes=('Khuôn viên và hàng phượng, 2023', 'Quanghaile13'))
    listed = Page(guest.call('/majors', includes=('Công nghệ thông tin', 'PFIEV', 'Mô hình thông tin và trí tuệ nhân tạo',
                                                'Điểm chuẩn 2026', '23,00')))
    check(len(listed.major_ids()) >= 49, 'Missing entries from the 2026 admissions catalog')
    by_code = Page(guest.call(query('/majors', q='7480201'))).major_ids()
    check(len(by_code) == 5, 'IT search must include its five 2026 admissions choices')
    details = {item: guest.call(query('/major', id=item), includes=('Khung chương trình đào tạo', 'Điểm chuẩn 2026'))
               for item in by_code}
    major_id = next(item for item, content in details.items() if 'Mã xét tuyển <strong>7480201</strong>' in content)
    guest.call(query('/major', id=major_id, cohort=2023), includes=('1021083', '1024004', 'Cử nhân',
                                                                  'Kỹ sư', 'Học kỳ 10', '23,00', '15,71'))
    guest.call(query('/major', id=major_id, cohort=2022), includes=('Khóa 2022', 'Học kỳ 10'))
    guest.call(query('/major', id=major_id, cohort=2026), 404)
    guest.call(query('/major', id=major_id, cohort='abcd'), 400)
    check(any('phương án 180 tín chỉ' in content for content in details.values()),
          'Missing separately published full 2026 IT talent curriculum')
    check(major_id in Page(guest.call(query('/majors', q='công nghệ thông tin'))).major_ids(),
          'Search by Vietnamese name did not find IT')
    check(major_id in Page(guest.call(query('/majors', q='cong nghe thong tin'))).major_ids(),
          'Search without diacritics did not find IT')
    check(len(set(listed.options)) == 9, 'The department filter must show nine faculties')
    matching_departments = [department for department in listed.options
                            if Page(guest.call(query('/majors', department=department))).major_ids() & by_code]
    check(len(matching_departments) == 1, 'IT must be assigned to exactly one department')
    department_id = matching_departments[0]
    combined_search = query('/majors', q='7480201', department=department_id)
    check(Page(guest.call(combined_search)).major_ids() == by_code,
          'Search and department must work together')
    other_department = next(department for department in listed.options if department != department_id)
    check(not Page(guest.call(query('/majors', q='7480201', department=other_department))).major_ids(),
          'Search returned a major from the wrong department')
    detail = query('/major', id=major_id)
    guest.call(detail, includes=('7480201', 'chương trình', 'kiến thức', 'nghề nghiệp'))
    guest.call('/major?id=0', 400)
    guest.call('/major?id=2147483647', 404)
    guest.call('/WEB-INF/views/home.jsp', 404)
    guest.call('/favorites', 303, redirect='/login')
    guest.call('/favorites', 403, form={'action': 'add', 'majorId': major_id})
    guest.call('/logout', 403, form={})
    admin_pages = ('/admin/majors', '/admin/majors/new', '/admin/majors/edit?id=' + major_id)
    admin_writes = ('create', 'update', 'delete')
    for path in admin_pages:
        guest.call(path, 303, redirect='/login')
    for action in admin_writes:
        guest.call('/admin/majors/' + action, 403, form={'id': major_id})
    print('PASS public pages, search, department filter and Guest permissions')

    suffix = uuid4().hex[:12]
    password = 'Dut-test-' + uuid4().hex
    email = f'user-{suffix}@example.com'
    form = registration(email, password, user.token('/register'))
    user.call('/register', 400, form={**form, 'confirmPassword': 'different'})
    user.call('/register', 303, form=form, redirect='/login')
    user.call('/register', 409, form=form)
    user.call('/login', 400, form={'email': email, 'password': 'wrong-password',
                                   'csrfToken': user.token('/login')})
    user.login(email, password)
    public_pages = ('/', '/departments', '/majors', detail, '/contact', *section_content)
    for path in public_pages:
        user.call(path)
    check(Page(user.call(combined_search)).major_ids() == by_code, 'User could not search and filter majors')
    token = user.token('/favorites')
    for route in ('/login', '/register'):
        user.call(route, 303, redirect='/')
        user.call(route, 303, form={'csrfToken': token}, redirect='/')
    for path in admin_pages:
        user.call(path, 403)
    for action in admin_writes:
        user.call('/admin/majors/' + action, 403, form={'id': major_id, 'csrfToken': token})
    save = {'action': 'add', 'majorId': major_id, 'source': 'detail'}
    user.call('/favorites', 403, form=save)
    for _ in range(2):
        user.call('/favorites', 303, form={**save, 'csrfToken': token}, redirect=detail)
    saved = Page(user.call('/favorites'))
    check(saved.major_ids() == {major_id}, 'Saved major must be visible only once')
    saved_list = user.call('/favorites')
    check(saved_list.count('name="majorId"') == 1, 'Duplicate save created multiple records')

    second_email = f'other-{suffix}@example.com'
    other.call('/register', 303, form=registration(second_email, password, other.token('/register')),
               redirect='/login')
    other.login(second_email, password)
    check(not Page(other.call('/favorites')).major_ids(), 'Second account can see first account favorites')
    other.call('/favorites', 303, form={'action': 'remove', 'majorId': major_id,
                                       'csrfToken': other.token('/favorites')}, redirect='/favorites')
    check(major_id in Page(user.call('/favorites')).major_ids(), 'Second account removed first account favorite')
    user.call('/favorites', 303, form={'action': 'remove', 'majorId': major_id, 'csrfToken': token},
              redirect='/favorites')
    check(not Page(user.call('/favorites')).major_ids(), 'User could not remove favorite')
    user.call('/logout', 405)
    user.call('/logout', 303, form={'csrfToken': token}, redirect='/')
    user.call('/favorites', 303, redirect='/login')
    print('PASS registration, login, User authorization, personal favorites and logout')

    admin.login(admin_email, admin_password)
    for path in public_pages:
        admin.call(path)
    check(Page(admin.call(combined_search)).major_ids() == by_code, 'Admin could not search and filter majors')
    admin_token = admin.token('/admin/majors/new')
    for route in ('/login', '/register'):
        admin.call(route, 303, redirect='/')
        admin.call(route, 303, form={'csrfToken': admin_token}, redirect='/')
    admin.call('/admin/majors', includes=('7480201',))
    admin.call(query('/admin/majors', q='7480201', department=department_id), includes=('7480201',))
    code = 'TEST-' + suffix.upper()
    name = 'Ngành kiểm thử ' + suffix
    fields = {'code': code, 'name': name, 'departmentId': department_id,
              'description': 'Mô tả ngành phục vụ nghiệm thu chức năng.',
              'curriculum': 'Kiến thức cơ bản, cơ sở ngành và đồ án tốt nghiệp.',
              'knowledge': 'Kiến thức chuyên ngành cùng kỹ năng làm việc nhóm.',
              'careers': 'Vị trí kỹ sư và các công việc phù hợp với chuyên ngành.',
              'featured': 'true', 'csrfToken': admin_token}
    admin.call('/admin/majors/create', 403, form={key: value for key, value in fields.items()
                                                if key != 'csrfToken'})
    admin.call('/admin/majors/create', 400, form={**fields, 'name': ''})
    admin.call('/admin/majors/create', 303, form=fields, redirect='/admin/majors')
    created = Page(guest.call(query('/majors', q=code), includes=(name,))).major_ids()
    check(len(created) == 1, 'New major was not visible to Guest')
    new_id = next(iter(created))
    new_detail = query('/major', id=new_id)
    try:
        admin.call('/admin/majors/create', 409, form=fields)
        admin.call(query('/admin/majors/edit', id=new_id), includes=(name,))
        check(new_id in Page(guest.call('/')).major_ids(), 'Featured major did not appear on the home page')
        edited_name = 'Ngành đã cập nhật ' + suffix
        admin.call('/admin/majors/update', 303,
                   form={**fields, 'id': new_id, 'name': edited_name, 'featured': 'false'},
                   redirect='/admin/majors')
        guest.call(new_detail, includes=(edited_name,))
        check(new_id not in Page(guest.call('/')).major_ids(), 'Unfeatured major stayed on the home page')
        admin.call('/favorites', 303, form={'action': 'add', 'majorId': new_id, 'csrfToken': admin_token},
                   redirect='/favorites')
        check(new_id in Page(admin.call('/favorites')).major_ids(), 'Admin could not save a favorite')
        admin.call(query('/admin/majors/delete', id=new_id), 405)
    finally:
        admin.call('/admin/majors/delete', 303, form={'id': new_id, 'csrfToken': admin_token},
                   redirect='/admin/majors')
    guest.call(new_detail, 404)
    check(new_id not in Page(admin.call('/favorites')).major_ids(), 'Deleting major left a dangling favorite')
    admin.call('/logout', 303, form={'csrfToken': admin_token}, redirect='/')
    admin.call('/admin/majors', 303, redirect='/login')
    print('PASS Admin search, create, update, delete, duplicate validation and cascading favorites')


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('base_url', help='URL của bản triển khai thử nghiệm, gồm context path')
    args = parser.parse_args()
    email = os.environ.get('DUT_TEST_ADMIN_EMAIL')
    password = os.environ.get('DUT_TEST_ADMIN_PASSWORD')
    if not email or not password:
        parser.error('Đặt DUT_TEST_ADMIN_EMAIL và DUT_TEST_ADMIN_PASSWORD trước khi chạy.')
    run(args.base_url.rstrip('/'), email, password)
