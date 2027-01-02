// Cache only public app resources. Plans stay in the existing browser store.
const scope = self.registration.scope;
const cacheName = 'veryberries-' + scope;
self.addEventListener('install', event => {
  event.waitUntil(caches.open(cacheName).then(cache => cache.addAll([
    './', 'index.html', 'flutter_bootstrap.js', 'main.dart.js',
    'assets/FontManifest.json', 'assets/AssetManifest.bin.json',
    'assets/fonts/MaterialIcons-Regular.otf',
    'assets/packages/cupertino_icons/assets/CupertinoIcons.ttf',
    ...['nunito', 'notosansjp', 'notosanskr'].map(name =>
      'assets/assets/fonts/' + name + '.ttf'),
    ...['', 'chromium/'].flatMap(dir =>
      ['js', 'wasm'].map(ext => 'canvaskit/' + dir + 'canvaskit.' + ext))
  ])));
});
self.addEventListener('activate', event => event.waitUntil(self.clients.claim()));
self.addEventListener('fetch', event => {
  const request = event.request;
  if (request.method !== 'GET' || !request.url.startsWith(scope)) return;
  event.respondWith((async () => {
    const cache = await caches.open(cacheName);
    const saved = await cache.match(request);
    if (!saved) return fetch(request);
    try {
      const response = await fetch(request);
      if (response.ok) await cache.put(request, response.clone());
      return response;
    } catch {
      return saved;
    }
  })());
});
