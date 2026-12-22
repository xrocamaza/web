/* xavierrocamaza.org — small helpers. No libraries, nothing to build. */
(function () {
  "use strict";

  /* ---- light / dark toggle (remembers the choice) ---------------------- */
  var root = document.documentElement;
  try {
    var saved = localStorage.getItem("theme");
    if (saved === "light" || saved === "dark") root.setAttribute("data-theme", saved);
  } catch (e) { /* private mode: just follow the system */ }

  document.addEventListener("click", function (ev) {
    var btn = ev.target.closest(".theme-btn");
    if (!btn) return;
    var dark = root.getAttribute("data-theme")
      ? root.getAttribute("data-theme") === "dark"
      : window.matchMedia("(prefers-color-scheme: dark)").matches;
    var next = dark ? "light" : "dark";
    root.setAttribute("data-theme", next);
    try { localStorage.setItem("theme", next); } catch (e) {}
  });

  /* ---- mobile menu ------------------------------------------------------ */
  var toggle = document.querySelector(".nav-toggle");
  var nav = document.querySelector(".nav");
  if (toggle && nav) {
    toggle.addEventListener("click", function () {
      var open = nav.classList.toggle("open");
      toggle.setAttribute("aria-expanded", open ? "true" : "false");
    });
  }

  /* ---- live filter on long lists ---------------------------------------- */
  document.querySelectorAll("[data-filter]").forEach(function (input) {
    var list = document.getElementById(input.getAttribute("data-filter"));
    if (!list) return;
    var items = Array.prototype.slice.call(list.children);
    var counter = document.getElementById(input.getAttribute("data-count"));
    var empty = document.getElementById(input.getAttribute("data-empty"));
    var total = items.length;

    items.forEach(function (li) {
      li.dataset.hay = (li.textContent || "").toLowerCase().replace(/\s+/g, " ");
    });

    function run() {
      var q = input.value.toLowerCase().trim();
      var words = q ? q.split(/\s+/) : [];
      var shown = 0;
      items.forEach(function (li) {
        var hit = words.every(function (w) { return li.dataset.hay.indexOf(w) !== -1; });
        li.hidden = !hit;
        if (hit) shown++;
      });
      if (counter) counter.textContent = shown === total
        ? total + " entries"
        : shown + " of " + total;
      if (empty) empty.hidden = shown !== 0;
    }

    input.addEventListener("input", run);
    input.addEventListener("search", run);
    run();
  });
})();
