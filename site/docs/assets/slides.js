// The home page's slideshow: one picture at a time, arrows, dots and a slow turn of its own (paused while pointed at).
// Works with the site's instant navigation: set up again whenever a page is shown.
(function () {
  function setUp() {
    document.querySelectorAll(".slideshow").forEach(function (show) {
      if (show.dataset.ready) return;
      show.dataset.ready = "1";
      var track = show.querySelector(".slides");
      var slides = show.querySelectorAll(".slide");
      var dots = show.querySelectorAll(".slide-dot");
      var at = 0, held = false;
      function go(i) {
        at = (i + slides.length) % slides.length;
        track.style.transform = "translateX(" + (-100 * at) + "%)";
        dots.forEach(function (d, j) { d.classList.toggle("on", j === at); });
      }
      show.querySelector(".prev").addEventListener("click", function () { go(at - 1); });
      show.querySelector(".next").addEventListener("click", function () { go(at + 1); });
      dots.forEach(function (d, j) { d.addEventListener("click", function () { go(j); }); });
      show.addEventListener("mouseenter", function () { held = true; });
      show.addEventListener("mouseleave", function () { held = false; });
      show.addEventListener("keydown", function (e) {
        if (e.key === "ArrowLeft") go(at - 1);
        if (e.key === "ArrowRight") go(at + 1);
      });
      var still = window.matchMedia("(prefers-reduced-motion: reduce)").matches;
      if (!still) setInterval(function () { if (!held && document.body.contains(show)) go(at + 1); }, 6000);
      go(0);
    });
  }
  if (window.document$) { window.document$.subscribe(setUp); } else { document.addEventListener("DOMContentLoaded", setUp); }
})();
