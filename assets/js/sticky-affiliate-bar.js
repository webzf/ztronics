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

    function isFooterVisible() {
      if (!footer) return false;
      var rect = footer.getBoundingClientRect();
      return rect.top < window.innerHeight && rect.bottom > 0;
    }

    function updateVisibility() {
      scheduled = false;

      var scrollPosition = window.scrollY || window.pageYOffset || 0;
      var shouldShow = mobileQuery.matches &&
        scrollPosition > scrollThreshold &&
        !isFooterVisible();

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
