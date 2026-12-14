# End-to-end tests

[Patrol](https://patrol.leancode.co) runs the Flutter web app against
a local backend. Tests use Dart and Patrol finders. Playwright launches
headless Chromium by default.

## How it works

- `e2e/run_web.sh` runs `make prepare-web` and starts a backend with
  config from `e2e/backend/config` and a fresh in-memory SQLite database.
  The backend uses ports 47124 and 47125 so it can run alongside the
  development backend.
- The app is built in debug mode with
  `--dart-define=DEBUG_SERVER_URL=http://127.0.0.1:47124`, so the web app
  connects to the backend instead of its own origin.
- The web app is served from port 47123. The backend allows CORS
  requests from that origin (`allowed_web_origins`).
- Tests log in using the demo account defined in
  `e2e/backend/config/server.toml` and create new accounts with it.
  The debug build can submit a complete test profile in one step.

## Running locally

1. Install the [web build dependencies](../README.md#web-builds-on-ubuntu-2204-and-macos)
   and Node.js 24.

2. Install the Patrol CLI and add it to your path.

   ```sh
   dart pub global activate patrol_cli 4.9.0
   export PATH="${PUB_CACHE:-$HOME/.pub-cache}/bin:$PATH"
   ```

3. Run `cargo build` in the sibling `afrodite-backend` directory, or
   download and extract a [backend release](https://github.com/afroditeapp/afrodite-backend/releases)
   with the same minor version as the app and set the executable path.

   ```sh
   export AFRODITE_BACKEND_BIN=/path/to/afrodite-backend
   ```

4. Run tests.

   ```sh
   e2e/run_web.sh
   # Only one test file
   e2e/run_web.sh --target e2e/patrol_test/demo_account_test.dart
   # Show the browser
   E2E_HEADED=1 e2e/run_web.sh
   ```

The runner replaces `build/e2e` on each run. Check `backend.log` and
`playwright-report/index.html` there for results.

### Troubleshooting

- If Playwright rejects Ubuntu 26.04, run
  `PLAYWRIGHT_HOST_PLATFORM_OVERRIDE=ubuntu24.04-x64 e2e/run_web.sh`.
- If `npx playwright install` hangs, check that you are using Node.js 24.
- If Flutter reports `Incorrect locale information provided`, check the
  browser locale. The runner sets `--web-locale en-US`.

## Writing tests

- Tests in one run share the backend. Create a fresh account for each
  test so they can run in any order.
- Scope finders for shared buttons to the expected screen. For example,
  `$(DemoAccountScreen).$(Icons.more_vert)` waits for the demo account
  menu even if the previous screen still shows a menu button.
- Uncaught async errors fail the test, which is useful for catching
  errors that are only logged when the app is used normally.

## CI

The `e2e-web` job in `.github/workflows/check.yml` downloads a backend release
and runs `e2e/run_web.sh`. When updating `AFRODITE_BACKEND_VERSION`, also
update `AFRODITE_BACKEND_SHA256` to match the Linux x86_64 archive.
