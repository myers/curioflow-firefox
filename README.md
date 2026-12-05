# Save to Curioflow for Firefox

A Firefox port of the "Save to Curioflow" extension from
[zellux/curioflow-web](https://github.com/zellux/curioflow-web). Click the
toolbar button (or press Alt+Shift+S) to send the current page to your
self-hosted [Curioflow](https://github.com/zellux/curioflow-web) server, then
open it there to read.

The code is upstream's, adapted to Firefox: it calls the `browser.*`
WebExtension API instead of `chrome.*`, says "this browser" where upstream says
"this Chrome profile", and the manifest runs the background as `scripts` (not
a service worker) and adds a `gecko` ID.

## Use

1. Install the add-on, click its button and choose **Set server address**.
2. Enter your server's HTTPS address, such as `https://curioflow.example.com`,
   save, and allow access to that site when Firefox asks.
3. Choose **Sign in to Curioflow** and sign in in a normal tab.
4. On any page, click the button or press Alt+Shift+S, then **Open article**.

The extension sends the page URL and title to `POST /api/urls` with your
Curioflow session cookie. It stores only the server address. Curioflow fetches
the article on the server, so pages behind a site login may not extract.

## Try it

about:debugging → This Firefox → Load Temporary Add-on → pick `manifest.json`.

## Develop

```sh
pnpm install
pnpm test   # upstream's tests, run against these files
pnpm lint   # web-ext lint
```

`.upstream-rev` records the upstream commit the files were copied from.

## Release

1. Bump `version` in `manifest.json`.
2. `./build.sh` creates `save-to-curioflow.zip`.
3. Upload it at https://addons.mozilla.org/developers/, or sign it with
   `web-ext sign`.

## License

MIT, as upstream. See `LICENSE`.
