# Local web development

Install Docker and Make. Open one terminal in the
[backend checkout](https://github.com/afroditeapp/afrodite-backend)
and another in the frontend checkout. Run this command in each terminal.

```sh
make run-docker-dev
```

Once Flutter is serving the app, open <http://localhost:51758>. From the ⋮ menu,
choose **Demo account login** and submit the prefilled credentials. On the first
run, choose **New account**.

After saving a Dart edit, press `r` in the frontend terminal to hot reload it.
The local API runs at `http://localhost:3000`.

The [web end-to-end tests](../e2e/README.md) start a separate backend, so you
can leave the development servers running.

## Debugging in Visual Studio Code

To debug with a local Flutter SDK, install the [web build dependencies](../README.md#web-builds-on-ubuntu-2204-and-macos)
and start the Docker backend. Run `make prepare-web` in the frontend checkout,
then launch Chrome using this entry in the `configurations` array in `.vscode/launch.json`.

```json
{
    "name": "app (Flutter Chrome)",
    "program": "lib/main.dart",
    "deviceId": "chrome",
    "request": "launch",
    "type": "dart",
    "toolArgs": [
        "--web-hostname",
        "localhost",
        "--web-port",
        "51758"
    ]
}
```

# Translations

The translations are in the `translations` Android Studio project to make
editing translations easier.

# Native code

If Rust dependencies are changed, update
LICENSE file of native_utils_ffi Dart package with

```
make update-licenses-for-native-utils
```
