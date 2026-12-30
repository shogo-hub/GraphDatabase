# GraphSearch

GraphSearch is a C++ project for 3D shape search and a browser-based viewer for comparing models. The project is currently in the development environment setup stage.

## Development container

Start Docker on your host and install the Dev Containers extension in VS Code. Open the repository root in VS Code and select **Dev Containers: Reopen in Container** from the Command Palette. VS Code builds the image from `.devcontainer/Dockerfile` and starts Chroma inside the development container. To update an existing container, select **Dev Containers: Rebuild Container**.

Run these commands in the container terminal to check the installed tools and libraries.

```sh
g++ --version
cmake --version
ninja --version
node --version
npm --version
pkg-config --modversion eigen3 assimp libcurl gtest
```

Use CMake and Ninja to build C++20 code. VS Code forwards port 8080 for the API and port 5173 for the viewer.

The container image installs Oat++ 1.3.1 for the C++ HTTP API. Rebuild the container to install it. In the backend's CMake project, link Oat++ to the API executable (here named `graphsearch_api`).

```cmake
find_package(oatpp CONFIG REQUIRED)
target_link_libraries(graphsearch_api PRIVATE oatpp::oatpp)
```

## Viewer

The development container runs `npm ci --prefix viewer` when it is created. This installs the versions of React, TypeScript, Three.js, and the build tools recorded in `viewer/package-lock.json`. In an existing container, run that command once from the repository root.

Run `npm run dev --prefix viewer` and open [the viewer](http://localhost:5173). Run `npm run build --prefix viewer` to check TypeScript and build the production bundle in `viewer/dist`.

## Chroma

The development container sets `CHROMA_URL` to `http://127.0.0.1:8000`. Check the connection from the container terminal before running integration tests.

```sh
curl -fsS "$CHROMA_URL/api/v2/heartbeat"
```

The named volume `graphdatabase_devcontainer_chroma-data` keeps Chroma data in `/data` across rebuilds. If your previous Compose project used a different volume name, check `docker volume ls` and update the mount source in `.devcontainer/devcontainer.json` before rebuilding. Stop the old Chroma service before reusing its volume.

## Design notes

- [Graph and vector search design](docs/design.md)
- [Architecture proposal](docs/architecture.md)
