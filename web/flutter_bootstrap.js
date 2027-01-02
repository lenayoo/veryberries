{{flutter_js}}
{{flutter_build_config}}

if ('serviceWorker' in navigator) {
  navigator.serviceWorker.register('offline.js').catch(console.warn);
}
_flutter.loader.load({config: {canvasKitBaseUrl: 'canvaskit/'}});
