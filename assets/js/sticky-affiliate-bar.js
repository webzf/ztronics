/**
 * Embedded Nerd — mobile sticky affiliate bar.
 * Show shortly after the visitor starts scrolling; hide only when the footer enters view.
 * Scroll/resize work is coalesced to one update per animation frame.
 */
(function () {
  'use strict';

  function initStickyAffiliateBar() {
    var bar = document.querySelector('[data-sticky-affiliate]');
    if (!bar) return;

    var footer = document.querySelector('.page__footer');
    var mobileQuery = window.matchMedia('(max-width: 767px)');
    var scrollThreshold = 100;
    var scheduled = false;
    var lastVisible = null;
    var footerVisible = false;
    var hasIntersectionObserver = !!(footer && 'IntersectionObserver' in window);

    // Track footer visibility asynchronously instead of measuring its geometry
    // on every scroll frame. This avoids repeated layout reads on mobile.
    if (hasIntersectionObserver) {
      var footerObserver = new IntersectionObserver(function (entries) {
        footerVisible = entries.some(function (entry) {
          return entry.isIntersecting;
        });
        scheduleUpdate();
      });
      footerObserver.observe(footer);
    }

    function updateVisibility() {
      scheduled = false;

      var scrollPosition = window.scrollY || window.pageYOffset || 0;
      // Preserve the original behavior on older browsers without IntersectionObserver.
      if (!hasIntersectionObserver && footer) {
        var footerRect = footer.getBoundingClientRect();
        footerVisible = footerRect.top < window.innerHeight && footerRect.bottom > 0;
      }

      var shouldShow = mobileQuery.matches &&
        scrollPosition > scrollThreshold &&
        !footerVisible;

      if (shouldShow === lastVisible) return;
      lastVisible = shouldShow;

      bar.classList.toggle('is-visible', shouldShow);
      bar.setAttribute('aria-hidden', shouldShow ? 'false' : 'true');
      bar.inert = !shouldShow;
    }

    function scheduleUpdate() {
      if (scheduled) return;
      scheduled = true;
      window.requestAnimationFrame(updateVisibility);
    }

    window.addEventListener('scroll', scheduleUpdate, { passive: true });
    window.addEventListener('resize', scheduleUpdate, { passive: true });
    window.addEventListener('pageshow', scheduleUpdate);

    if (mobileQuery.addEventListener) {
      mobileQuery.addEventListener('change', scheduleUpdate);
    } else if (mobileQuery.addListener) {
      mobileQuery.addListener(scheduleUpdate);
    }

    scheduleUpdate();
  }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', initStickyAffiliateBar, { once: true });
  } else {
    initStickyAffiliateBar();
  }
})();
