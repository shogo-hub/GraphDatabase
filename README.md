# GraphSearch

GraphSearch is a C++ project for 3D shape search and a browser-based viewer for comparing models. The project is currently in the development environment setup stage.

## Development container

Start Docker on your host and install the Dev Containers extension in VS Code. Open the repository root in VS Code and select **Dev Containers: Reopen in Container** from the Command Palette. VS Code builds the image from `.devcontainer/Dockerfile` and starts Chroma inside the development container. To update an existing container, select **Dev Containers: Rebuild Container**.

Run these commands in the container terminal to check the installed tools and libraries.

```sh
g++ --version
clang++ --version
clang-tidy --version
clang-format --version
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

For Bazel C++ tests, add `@googletest//:gtest_main` to the `deps` of each `cc_test` that uses the default Google Test entry point. Bazel resolves Google Test through `MODULE.bazel`.

## Unit tests

Rebuild the development container to install Bazelisk. It downloads the Bazel version pinned in `.bazelversion` on first use. GitHub Actions uses the same installer and version.

Tag each C++ `cc_test` in `BUILD.bazel` with `unit` or `integration`. Run the two groups locally from the repository root.

```sh
bazel test //Backend/... --cxxopt=-std=c++20 --test_tag_filters=unit --test_output=errors
bazel test //Backend/... --cxxopt=-std=c++20 --test_tag_filters=integration --test_output=errors
```

On pushes and pull requests, C++ CI restores the Bazel disk cache from GitHub Actions for the same Bazel version and module dependencies. Bazel reuses successful results for individual tests when their inputs match. CI skips the build and test steps until the repository contains C++ targets.

## Viewer

The development container runs `npm ci --prefix viewer` when it is created. This installs the versions of React, TypeScript, Three.js, and the build tools recorded in `viewer/package-lock.json`. In an existing container, run that command once from the repository root.

Run `npm run dev --prefix viewer` and open [the viewer](http://localhost:5173). Run `npm run build --prefix viewer` to check TypeScript and build the production bundle in `viewer/dist`.

On pushes and pull requests, TypeScript CI uses Node.js 24. To run the same checks locally, run these commands from the repository root.

```sh
cd viewer
npm ci
npm run typecheck
npm run lint
npm run build:bundle
npm run test:unit:bazel
npm run test:integration
```

Vitest runs files named `*.integration.test.ts` or `*.integration.test.tsx` as integration tests. Other Vitest tests run in the unit test step.

Run `npm run test:unit` to run Vitest directly. The Bazel command generates `viewer/BUILD.bazel` with one test target per unit test file under `viewer/src`. CI restores Bazel's disk cache so successful tests can be reused when their inputs match. Each target includes its TypeScript imports, shared configuration and npm dependencies. Add shared fixtures under `src/` to `runtimeInputs` in `bazel-unit.mjs` when tests read them at runtime. Integration tests run on every CI run.

## Chroma

The development container sets `CHROMA_URL` to `http://127.0.0.1:8000`. Check the connection from the container terminal before running integration tests.

```sh
curl -fsS "$CHROMA_URL/api/v2/heartbeat"
```

The named volume `graphdatabase_devcontainer_chroma-data` keeps Chroma data in `/data` across rebuilds. If your previous Compose project used a different volume name, check `docker volume ls` and update the mount source in `.devcontainer/devcontainer.json` before rebuilding. Stop the old Chroma service before reusing its volume.

## Design notes

- [Graph and vector search design](docs/design.md)
- [GraphSearch architecture and MVP scope](docs/architecture.md)
