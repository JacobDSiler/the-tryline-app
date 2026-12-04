// Minimal service worker for The Tryline kitchen screen.
// Goal: keep the screen's own shell (HTML/JS/icons) available instantly on
// reload, including a brief wifi drop, without caching anything dynamic.
// Live order data comes from Firestore directly in the page, not through
// this worker, so there is nothing here that can ever show a stale order.
<<<<<<< HEAD
const CACHE = "tryline-shell-v3";
=======
const CACHE = "tryline-shell-v2";
>>>>>>> 84f333e673ea4bdfdf989e66b169939ac27b2a3e
const SHELL = [
  "/index.html",
  "/till.html",
  "/kitchen.html",
  "/specials.html",
  "/install.html",
<<<<<<< HEAD
  "/menu.html",
=======
>>>>>>> 84f333e673ea4bdfdf989e66b169939ac27b2a3e
  "/manifest.json",
  "/manifest-kitchen.json",
  "/icons/icon-192.png",
  "/icons/icon-512.png",
<<<<<<< HEAD
  "/icons/tryline.ico",
=======
>>>>>>> 84f333e673ea4bdfdf989e66b169939ac27b2a3e
];

self.addEventListener("install", (event) => {
  event.waitUntil(
    caches.open(CACHE).then((cache) => cache.addAll(SHELL)).catch(() => {})
  );
  self.skipWaiting();
});

self.addEventListener("activate", (event) => {
  event.waitUntil(
    caches.keys().then((keys) =>
      Promise.all(keys.filter((k) => k !== CACHE).map((k) => caches.delete(k)))
    )
  );
  self.clients.claim();
});

self.addEventListener("fetch", (event) => {
  const req = event.request;
  // Only handle same-origin GET requests for the shell files above.
  // Everything else (Firestore, fonts, etc.) passes straight through.
  if (req.method !== "GET" || new URL(req.url).origin !== self.location.origin) return;

  event.respondWith(
    fetch(req)
      .then((res) => {
        const copy = res.clone();
        caches.open(CACHE).then((cache) => cache.put(req, copy)).catch(() => {});
        return res;
      })
      .catch(() => caches.match(req))
  );
});
