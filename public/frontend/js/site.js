/* ==========================================================================
   VALIDEX — shared site behaviour
   --------------------------------------------------------------------------
   Drives the shared header/footer that every page includes:
     • mobile drawer toggle (open / close / Escape / resize / link click)
     • active navigation state derived from the current file name
     • scroll reveal for .reveal-on-scroll and .reveal elements
     • current year in the footer

   Loaded with `defer` on every page, so the DOM is ready when it runs.
   ========================================================================== */
(function () {
    "use strict";

    /* --------------------------------------------------------------
       Mobile drawer
       -------------------------------------------------------------- */
    function initDrawer() {
        var burger = document.getElementById("site-burger");
        var drawer = document.getElementById("site-drawer");
        var icon = document.getElementById("site-burger-icon");
        if (!burger || !drawer) return;

        function close() {
            drawer.classList.remove("is-open");
            burger.setAttribute("aria-expanded", "false");
            if (icon) icon.textContent = "menu";
        }

        function open() {
            drawer.classList.add("is-open");
            burger.setAttribute("aria-expanded", "true");
            if (icon) icon.textContent = "close";
        }

        burger.addEventListener("click", function () {
            if (drawer.classList.contains("is-open")) {
                close();
            } else {
                open();
            }
        });

        drawer.querySelectorAll("a").forEach(function (link) {
            link.addEventListener("click", close);
        });

        document.addEventListener("keydown", function (event) {
            if (event.key === "Escape") close();
        });

        window.addEventListener("resize", function () {
            if (window.innerWidth >= 1024) close();
        });
    }

    /* --------------------------------------------------------------
       Active navigation link
       -------------------------------------------------------------- */
    function currentPage() {
        var file = window.location.pathname.split("/").pop();
        if (!file) return "index.html";
        return decodeURIComponent(file).toLowerCase();
    }

    function initActiveLink() {
        var here = currentPage();
        var links = document.querySelectorAll(".site-nav a, .site-drawer__nav a");

        links.forEach(function (link) {
            var target = (link.getAttribute("href") || "").split("/").pop().split("#")[0].toLowerCase();
            if (!target) return;
            if (target === here) {
                link.classList.add("is-active");
                link.setAttribute("aria-current", "page");
            }
        });
    }

    /* --------------------------------------------------------------
       Scroll reveal
       -------------------------------------------------------------- */
    function initReveal() {
        var targets = document.querySelectorAll(".reveal-on-scroll:not(.active), .reveal:not(.active)");
        if (!targets.length) return;

        if (!("IntersectionObserver" in window)) {
            targets.forEach(function (el) {
                el.classList.add("active");
            });
            return;
        }

        var observer = new IntersectionObserver(
            function (entries) {
                entries.forEach(function (entry) {
                    if (entry.isIntersecting) {
                        entry.target.classList.add("active");
                        observer.unobserve(entry.target);
                    }
                });
            },
            { threshold: 0.1, rootMargin: "0px 0px -50px 0px" }
        );

        targets.forEach(function (el) {
            observer.observe(el);
        });
    }

    /* --------------------------------------------------------------
       Footer year
       -------------------------------------------------------------- */
    function initYear() {
        document.querySelectorAll("[data-site-year]").forEach(function (el) {
            el.textContent = String(new Date().getFullYear());
        });
    }

    initDrawer();
    initActiveLink();
    initReveal();
    initYear();
})();
