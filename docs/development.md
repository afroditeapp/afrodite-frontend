# Local web development

With Docker, Flutter, Rust, and wasm-pack 0.15.0 installed, run these two commands
in separate terminals.

In the [backend checkout](https://github.com/afroditeapp/afrodite-backend/blob/ac9da70aa7d04ef415e7b63cf29bafe311a04cf1/README.md#docker), run

```sh
make run-docker-dev
```

In the frontend checkout, run

```sh
make run-web-dev
```

Open <http://localhost:51758>. From the ⋮ menu, choose **Demo account login**
and submit the prefilled credentials. On the first run, choose **New account**.

The local API runs at `http://localhost:3000`.

## Debugging in Visual Studio Code

Start the backend, run `make prepare-web` in the frontend checkout, then launch
Chrome using this entry in the `configurations` array in `.vscode/launch.json`.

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
