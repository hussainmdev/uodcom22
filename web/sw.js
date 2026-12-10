// 1. Import Workbox from Google CDN
importScripts('https://storage.googleapis.com/workbox-cdn/releases/7.3.0/workbox-sw.js');
const version = '5';
if (workbox) {
  console.log('Service Worker loaded via Workbox');

  // 2. Pre-cache your core entry points
  workbox.precaching.precacheAndRoute([
    { url: '/', revision: version },
    { url: 'index.html', revision: version },
    { url: 'main.dart.js', revision: version },
    { url: 'flutter_bootstrap.js', revision: version }
  ]);

  // 3. Strategy: Cache First for images, fonts, and assets
  workbox.routing.registerRoute(
    ({request}) => request.destination === 'image' || request.destination === 'font',
    new workbox.strategies.CacheFirst({
      cacheName: 'flutter-static-assets',
      plugins: [
        new workbox.expiration.ExpirationPlugin({
          maxEntries: 60,
          maxAgeSeconds: 30 * 24 * 60 * 60, // 30 Days
        }),
      ],
    })
  );

  // 4. Strategy: Stale While Revalidate for Flutter engine binaries (CanvasKit / WASM)
  workbox.routing.registerRoute(
    ({url}) => url.origin.includes('gstatic.com') || url.pathname.endsWith('.wasm'),
    new workbox.strategies.StaleWhileRevalidate({
      cacheName: 'flutter-engine-cache',
    })
  );
}