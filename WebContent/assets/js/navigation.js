const menuButton = document.querySelector('.menu-toggle');

if (menuButton) {
    const header = menuButton.closest('.site-header');
    const menu = document.getElementById(menuButton.getAttribute('aria-controls'));
    const groups = Array.from(menu.querySelectorAll('.portal-nav-group'));
    const utilities = Array.from(menu.querySelectorAll('.portal-search-toggle, .portal-account-toggle'));
    const compactMenu = window.matchMedia('(max-width: 76rem)');
    const desktopHover = window.matchMedia('(hover: hover) and (pointer: fine)');
    let hoverGroup = null;

    function setGroupExpanded(group, expanded) {
        group.open = expanded;
        group.firstElementChild.setAttribute('aria-expanded', String(expanded));
        if (!expanded && hoverGroup === group) {
            hoverGroup = null;
        }
    }

    function closeGroups(except) {
        groups.forEach((group) => {
            if (group !== except && group.open) {
                setGroupExpanded(group, false);
            }
        });
    }

    function closeUtilities(except) {
        utilities.forEach((utility) => {
            if (utility !== except) {
                utility.open = false;
            }
        });
    }

    function openGroup(group, fromHover = false) {
        closeGroups(group);
        closeUtilities();
        setGroupExpanded(group, true);
        hoverGroup = fromHover ? group : null;
    }

    function setMenuExpanded(expanded) {
        menuButton.setAttribute('aria-expanded', String(expanded));
        header.toggleAttribute('data-menu-open', expanded);
        if (!expanded) {
            closeGroups();
            closeUtilities();
        }
    }

    menuButton.hidden = false;
    header.dataset.menuReady = '';

    menuButton.addEventListener('click', () => {
        const expanded = menuButton.getAttribute('aria-expanded') === 'true';
        setMenuExpanded(!expanded);
    });

    utilities.forEach((utility) => {
        utility.addEventListener('toggle', () => {
            if (utility.open) {
                closeGroups();
                closeUtilities(utility);
            }
        });
        utility.addEventListener('focusout', (event) => {
            if (utility.open && !utility.contains(event.relatedTarget)) {
                utility.open = false;
            }
        });
    });

    groups.forEach((group) => {
        const trigger = group.firstElementChild;
        const panel = group.querySelector('.portal-dropdown');
        trigger.setAttribute('aria-expanded', String(group.open));

        trigger.addEventListener('pointerenter', (event) => {
            if (!compactMenu.matches && desktopHover.matches && event.pointerType !== 'touch'
                && !group.open && !utilities.some((utility) => utility.open)
                && !document.activeElement?.closest('.portal-dropdown')) {
                openGroup(group, true);
            }
        });

        group.addEventListener('pointerleave', () => {
            if (hoverGroup === group && !group.contains(document.activeElement)) {
                setGroupExpanded(group, false);
            }
        });

        trigger.addEventListener('click', (event) => {
            event.preventDefault();
            if (hoverGroup === group && event.detail > 0) {
                hoverGroup = null;
            } else if (group.open) {
                setGroupExpanded(group, false);
            } else {
                openGroup(group);
            }
        });

        trigger.addEventListener('keydown', (event) => {
            if (event.key === 'ArrowDown') {
                event.preventDefault();
                openGroup(group);
                panel.querySelector('a').focus();
            }
        });

        group.addEventListener('focusout', (event) => {
            if (group.open && !group.contains(event.relatedTarget)) {
                setGroupExpanded(group, false);
            }
        });
    });

    document.addEventListener('keydown', (event) => {
        if (event.key !== 'Escape') {
            return;
        }
        const utility = utilities.find((item) => item.open);
        if (utility) {
            event.preventDefault();
            utility.open = false;
            utility.firstElementChild.focus();
            return;
        }
        const group = groups.find((item) => item.open);
        if (group) {
            event.preventDefault();
            const containsFocus = group.contains(document.activeElement);
            setGroupExpanded(group, false);
            if (containsFocus) {
                group.firstElementChild.focus();
            }
        } else if (menuButton.getAttribute('aria-expanded') === 'true') {
            setMenuExpanded(false);
            menuButton.focus();
        }
    });

    document.addEventListener('pointerdown', (event) => {
        if (!header.contains(event.target)) {
            setMenuExpanded(false);
        } else {
            closeUtilities(utilities.find((utility) => utility.contains(event.target)));
        }
    });

    menu.addEventListener('click', (event) => {
        const link = event.target.closest('a');
        if (link && link.pathname === location.pathname && link.hash) {
            setMenuExpanded(false);
        }
    });

    compactMenu.addEventListener('change', () => setMenuExpanded(false));
}

