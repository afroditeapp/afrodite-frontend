
# Translations

The translations are in the `translations` Android Studio project to make
editing translations easier.

# Native code

If Rust dependencies are changed, update
LICENSE file of native_utils_ffi Dart package with

```
make update-licenses-for-native-utils
```

# Local web development

Install the [web build dependencies](../README.md#web-builds-on-ubuntu-2204-and-macos),
then complete the one-time setup for
[placeholder files](../README.md#placeholder-files-needed-for-compiling-the-project)
and [web build required commands](../README.md#web-build-required-commands).

From the backend checkout, start the
[Docker development server](https://github.com/afroditeapp/afrodite-backend/blob/ac9da70aa7d04ef415e7b63cf29bafe311a04cf1/README.md#docker)
and leave it running while you edit.

```sh
make run-docker-dev
```

On first run, this sets up SQLite, generates a web push key, and allows
requests from `http://localhost:51758`. The Docker target preserves existing
files in `config/`. If you have customized them, check the web origin and web
push settings in `simple_backend.toml` and the demo credentials in `server.toml`
against the examples in `dev-config/`.

In a second terminal, run Flutter from the frontend checkout.

```sh
flutter run -d web-server --web-hostname localhost --web-port 51758
```

Open <http://localhost:51758>. At that origin, non-release builds default to
the API at <http://localhost:3000>. In the ⋮ menu, choose **Demo account login**
and submit the prefilled credentials (`username` and `password`). On a fresh
database, select **New account** to create your first account.

To launch the same frontend in Chrome from Visual Studio Code, add this entry
to the `configurations` array in `.vscode/launch.json`.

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
