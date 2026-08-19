# Deploying apc_rfq_intake to Cloudflare Pages

Target: **Cloudflare Pages** with **GitHub git integration**. Push to `main`, Pages
builds and deploys automatically.

Repository: <https://github.com/tolani13/Kimi_Agent_POC_MVP_Intake>

---

## Why there is a build script

Cloudflare's build image ships **Go, Node.js, Python and Ruby**, plus Bun, Hugo,
npm, yarn, pnpm, pip, gem, poetry, pipx and bundler. It has **no Dart and no
Flutter**. Setting the build command to `flutter build web --release` fails
immediately with `flutter: command not found`.

`cloudflare-build.sh` installs the Flutter SDK first, then builds. `git`, `curl`,
`unzip` and `wget` are preinstalled in the image, which is what makes this work.

Source: <https://developers.cloudflare.com/workers/ci-cd/builds/build-image/>

## Why there is no wrangler.toml

For a Pages project, a Wrangler config file **becomes the source of truth** —
once present, the fields it covers are read-only in the dashboard. This app has
no Pages Functions and no bindings (no KV, D1, R2), so a Wrangler file would add
configuration lock-in and buy nothing. Build settings live in the dashboard.

If you later add Functions or bindings, Cloudflare recommends generating the file
with `npx wrangler pages download config` rather than hand-writing it.

Source: <https://developers.cloudflare.com/pages/functions/wrangler-configuration/>

---

## One-time setup

### 1. Commit these files

```
apc_rfq_intake/cloudflare-build.sh
apc_rfq_intake/web/_headers
apc_rfq_intake/.gitignore      (modified: adds .flutter-sdk/)
apc_rfq_intake/DEPLOY.md
```

`build/web` stays gitignored — CI builds it.

### 2. Create the Pages project

Cloudflare dashboard → **Workers & Pages** → **Create** → **Pages** →
**Connect to Git** → select `tolani13/Kimi_Agent_POC_MVP_Intake`.

You authenticate GitHub here, once. Every later deploy is automatic.

### 3. Build settings

| Setting | Value |
|---|---|
| Framework preset | None |
| Build command | `bash cloudflare-build.sh` |
| Build output directory | `build/web` |
| Root directory | `apc_rfq_intake` |
| Production branch | `main` |

**Verify the root directory before saving.** These paths assume the Flutter app
sits in an `apc_rfq_intake/` subfolder of the repo, which is what your local path
`Kimi_Agent_POC_MVP_Intake\apc_rfq_intake` implies. If `pubspec.yaml` is actually
at the repo root, leave **Root directory** blank instead — the other two values
are unchanged.

### 4. Optional build variables

| Variable | Value | When to set it |
|---|---|---|
| `FLUTTER_VERSION` | e.g. `stable` | If the pinned `3.47.0` tag fails to clone |
| `SKIP_DEPENDENCY_INSTALL` | `1` | If Pages tries to auto-run a package manager |

---

## Acceptance checks

Run these yourself. Do not take a green checkmark as proof the app works.

**Before pushing — local build produces the headers file:**

```
cd apc_rfq_intake
flutter build web --release
ls build/web/_headers
```
PASS: the file exists (Flutter copies `web/` into `build/web/`).
FAIL: it is missing — the headers will not apply; check the file is at
`web/_headers`, not `_headers`.

**Build script is syntactically valid:**

```
bash -n cloudflare-build.sh
```
PASS: no output.

**After the first Pages deploy — read the build log:**
PASS: log shows a Flutter version banner, then `Build complete.`
FAIL: `flutter: command not found` → the build command is wrong.
FAIL: `Remote branch 3.47.0 not found` → set `FLUTTER_VERSION=stable`.

**The deployed site loads:**
Open the `*.pages.dev` URL. PASS: the intake form renders and accepts input.
FAIL: blank white screen → open DevTools console; a blank Flutter web page is
almost always a failed asset fetch or a CSP problem.

**Headers actually applied:**
DevTools → Network → click the `index.html` request → Response Headers.
PASS: `cache-control: no-cache, must-revalidate` and `x-content-type-options: nosniff`.

**A second deploy actually replaces the app:**
Change visible text in `lib/main.dart`, commit, push, wait for the deploy, hard-reload.
PASS: new text appears. FAIL: old text persists → caching problem, revisit `_headers`.

---

## Notes and known gaps

- **First build is slow.** Cloning the Flutter SDK and precaching web artifacts
  adds roughly 2–4 minutes. Subsequent builds do not reuse the clone unless
  Cloudflare's build cache happens to retain it — assume every build pays it.
- **No `_redirects` file.** SPA fallback (`/* /index.html 200`) is only needed
  with path-based URL routing. This app has none — no `Navigator`, no `routes:`,
  no `usePathUrlStrategy()` in `lib/`. Adding it now would turn genuine 404s
  (including missing assets) into 200s and hide real errors. Add it if and when
  you introduce path routing.
- **Flutter 3.47.0 tag is unverified.** It comes from this project's
  `.dart_tool/version`. Whether that exact tag is clonable from the public
  Flutter repo could not be checked — network access to github.com is blocked
  from the environment these files were written in. The script comments the
  fallback.
- **Bundle size.** `build/web` is about 40 MB, `main.dart.js` about 2.5 MB,
  most of the rest CanvasKit. Within Pages limits (25 MB per file, 20,000 files),
  but first-load performance on slow connections is worth measuring.
