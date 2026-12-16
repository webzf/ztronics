(function () {
  'use strict';

  function setupTallSidebar() {
    var sidebar = document.querySelector('#main .sidebar.sticky') ||
                  document.querySelector('#main .sidebar__left.sticky') ||
                  document.querySelector('#main .sidebar');
    if (!sidebar || window.innerWidth < 1025 || !('ResizeObserver' in window)) return;

    var sidebarHeight = 0;
    var framePending = false;
    var lastTop = '';

    function updateSidebarOffset() {
      framePending = false;
      if (!sidebarHeight) return;

      var top = Math.min(16, window.innerHeight - sidebarHeight - 16);
      var topValue = top + 'px';

      if (topValue === lastTop) return;
      lastTop = topValue;
      sidebar.style.setProperty('top', topValue, 'important');
    }

    function scheduleUpdate() {
      if (framePending) return;
      framePending = true;
      window.requestAnimationFrame(updateSidebarOffset);
    }

    // ResizeObserver supplies the measured size after layout, avoiding a
    // synchronous getBoundingClientRect() read that can force layout.
    var observer = new ResizeObserver(function (entries) {
      var entry = entries[entries.length - 1];
      var borderBox = entry.borderBoxSize;
      var size = Array.isArray(borderBox) ? borderBox[0] : borderBox;

      sidebarHeight = size && size.blockSize
        ? size.blockSize
        : entry.contentRect.height;

      scheduleUpdate();
    });

    observer.observe(sidebar);
    window.addEventListener('resize', scheduleUpdate, { passive: true });
  }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', setupTallSidebar, { once: true });
  } else {
    setupTallSidebar();
  }
})();
