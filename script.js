/* 李元羿 ePortfolio — 交互脚本 */
(function () {
  'use strict';

  // 1. 导航链接平滑滚动（兼容不支持 scroll-behavior 的浏览器）
  document.querySelectorAll('a[href^="#"]').forEach(function (link) {
    link.addEventListener('click', function (e) {
      var id = this.getAttribute('href').slice(1);
      var target = id ? document.getElementById(id) : null;
      if (target) {
        e.preventDefault();
        target.scrollIntoView({ behavior: 'smooth', block: 'start' });
      }
    });
  });

  // 2. 滚动时高亮当前导航项
  var sections = Array.prototype.slice.call(document.querySelectorAll('section[id]'));
  var navLinks = Array.prototype.slice.call(document.querySelectorAll('.nav-links a'));
  if ('IntersectionObserver' in window && sections.length) {
    var observer = new IntersectionObserver(function (entries) {
      entries.forEach(function (entry) {
        if (!entry.isIntersecting) return;
        var id = entry.target.id;
        navLinks.forEach(function (a) {
          a.style.color = '';
          a.style.borderColor = '';
          if (a.getAttribute('href') === '#' + id) {
            a.style.color = '#2a9d8f';
            a.style.borderColor = '#2a9d8f';
          }
        });
      });
    }, { rootMargin: '-30% 0px -60% 0px', threshold: 0 });
    sections.forEach(function (s) { observer.observe(s); });
  }

  // 3. 图片加载失败时的降级提示
  document.querySelectorAll('img').forEach(function (img) {
    img.addEventListener('error', function () {
      this.style.opacity = '0.5';
      this.alt = '资源加载中或缺失：' + (this.alt || '');
    });
  });

  // 4. 图表懒加载（原生 loading=lazy 由 HTML 属性处理，此处仅作兼容占位）
  if (!('loading' in HTMLImageElement.prototype)) {
    document.querySelectorAll('img[data-src]').forEach(function (img) {
      img.src = img.getAttribute('data-src');
    });
  }
})();
