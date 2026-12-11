const campusGallery = document.querySelector('[data-campus-gallery]');

if (campusGallery) {
    const photoStrip = campusGallery.querySelector('.portal-photo-strip');
    const slides = Array.from(campusGallery.querySelectorAll('.portal-slide'));
    const motion = window.matchMedia('(prefers-reduced-motion: reduce)');
    const slideDelay = 5000;
    let current = 0;
    let rotationTimer;

    const scheduleRotation = () => {
        window.clearTimeout(rotationTimer);
        if (motion.matches || document.hidden) {
            return;
        }
        const next = (current + 1) % slides.length;
        slides[next].querySelector('img').loading = 'eager';
        rotationTimer = window.setTimeout(() => {
            photoStrip.dataset.galleryAdvanced = '';
            slides[current].hidden = true;
            slides[next].hidden = false;
            current = next;
            scheduleRotation();
        }, slideDelay);
    };

    if (slides.length > 1) {
        scheduleRotation();
        document.addEventListener('visibilitychange', scheduleRotation);
        motion.addEventListener('change', scheduleRotation);
    }

    const backToTop = document.querySelector('.portal-back-top');
    const pageHeader = document.getElementById('dau-trang');
    if (backToTop && pageHeader && 'IntersectionObserver' in window) {
        const visibilityObserver = new IntersectionObserver(([entry]) => {
            backToTop.hidden = entry.isIntersecting;
        });
        visibilityObserver.observe(pageHeader);
    }
}
