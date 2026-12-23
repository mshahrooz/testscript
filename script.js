/* Choice Concrete Ltd. — shared behaviours */
(function () {
  "use strict";

  /* mobile nav */
  var burger = document.querySelector(".burger");
  var links = document.getElementById("links");
  if (burger && links) {
    burger.addEventListener("click", function () {
      var open = links.classList.toggle("open");
      burger.setAttribute("aria-expanded", open ? "true" : "false");
    });
  }

  /* reveal on scroll */
  var io = new IntersectionObserver(
    function (entries) {
      entries.forEach(function (e) {
        if (e.isIntersecting) { e.target.classList.add("in"); io.unobserve(e.target); }
      });
    }, { threshold: 0.12 });
  document.querySelectorAll(".rv").forEach(function (el) { io.observe(el); });

  /* gallery lightbox */
  var dialog = document.querySelector("dialog");
  if (dialog) {
    var img = dialog.querySelector("img");
    var cap = dialog.querySelector(".bar span");
    var closeBtn = dialog.querySelector(".bar button");
    document.querySelectorAll(".gal figure").forEach(function (fig) {
      fig.addEventListener("click", function () {
        var src = fig.getAttribute("data-full");
        var alt = fig.getAttribute("data-cap") || "";
        if (src) {
          img.src = src; img.alt = alt; cap.textContent = alt;
          if (typeof dialog.showModal === "function") dialog.showModal();
        }
      });
    });
    if (closeBtn) closeBtn.addEventListener("click", function () { dialog.close(); });
    dialog.addEventListener("click", function (e) { if (e.target === dialog) dialog.close(); });
  }

  /* highlight today's row in hours table (Mon=0 … Sun=6) */
  var names = ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday"];
  var today = names[new Date().getDay() - 1 >= 0 ? new Date().getDay() - 1 : 6];
  document.querySelectorAll(".hours div[data-day]").forEach(function (row) {
    if (row.getAttribute("data-day") === today) row.classList.add("today");
  });

  /* footer year */
  document.querySelectorAll("[data-year]").forEach(function (el) {
    el.textContent = new Date().getFullYear();
  });
})();
