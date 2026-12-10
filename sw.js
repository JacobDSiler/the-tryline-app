// Minimal service worker for The Tryline kitchen screen.
// Goal: keep the screen's own shell (HTML/JS/icons) available instantly on
// reload, including a brief wifi drop, without caching anything dynamic.
// Live order data comes from Firestore directly in the page, not through
// this worker, so there is nothing here that can ever show a stale order.
<<<<<<< HEAD
const CACHE = "tryline-shell-v15";
=======
const CACHE = "tryline-shell-v12";
>>>>>>> 76f141a1b667482823184950e4d264d82fc51fae
const SHELL = [
  "/index.html",
  "/till.html",
  "/kitchen.html",
  "/specials.html",
  "/install.html",
  "/menu.html",
<<<<<<< HEAD
  "/privacy.html",
=======
>>>>>>> 76f141a1b667482823184950e4d264d82fc51fae
  "/manifest.json",
  "/manifest-kitchen.json",
  "/icons/icon-192.png",
  "/icons/icon-512.png",
  "/icons/tryline.ico",
  "/icons/tryline-v2.ico",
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
