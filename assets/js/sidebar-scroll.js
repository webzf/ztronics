(function () {
  'use strict';

  function setupTallSidebar() {
    var sidebar = document.querySelector('#main .sidebar.sticky') ||
                  document.querySelector('#main .sidebar__left.sticky') ||
                  document.querySelector('#main .sidebar');
    if (!sidebar || window.innerWidth < 1025) return;

    var framePending = false;
    var lastHeight = -1;
    var lastTop = '';

    function updateSidebarOffset() {
      framePending = false;

      var height = sidebar.getBoundingClientRect().height;
      var top = Math.min(16, window.innerHeight - height - 16);
      var topValue = top + 'px';

      // ResizeObserver can fire after our own style changes. Avoid repeating
      // writes when the measured geometry has not changed.
      if (Math.abs(height - lastHeight) < 1 && topValue === lastTop) return;

      lastHeight = height;
      lastTop = topValue;

      sidebar.style.setProperty('position', 'sticky', 'important');
      sidebar.style.setProperty('top', topValue, 'important');
      sidebar.style.setProperty('height', 'max-content', 'important');
      sidebar.style.setProperty('max-height', 'none', 'important');
      sidebar.style.setProperty('overflow', 'visible', 'important');
    }

    function scheduleUpdate() {
      if (framePending) return;
      framePending = true;
      window.requestAnimationFrame(updateSidebarOffset);
    }

    scheduleUpdate();
    window.addEventListener('resize', scheduleUpdate, { passive: true });

    if ('ResizeObserver' in window) {
      new ResizeObserver(scheduleUpdate).observe(sidebar);
    }
  }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', setupTallSidebar, { once: true });
  } else {
    setupTallSidebar();
  }
})();
