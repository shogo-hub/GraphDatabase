# GraphSearch

GraphSearch is a C++ project for 3D shape search and a browser-based viewer for comparing models. The project is currently in the development environment setup stage.

## Development container

Start Docker on your host and install the Dev Containers extension in VS Code. Open the repository root in VS Code and select **Dev Containers: Reopen in Container** from the Command Palette. VS Code builds the image from `.devcontainer/Dockerfile` and mounts the repository. To update an existing container, select **Dev Containers: Rebuild Container**.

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

## Try Chroma

Run the following command in a terminal on the **host**. On Docker Desktop, this makes Chroma available only through the host’s loopback address.

```sh
docker run -d --name graphdatabase-chroma -p 127.0.0.1:8000:8000 -v graphdatabase_chroma-data:/data chromadb/chroma
```

On Linux with Docker Engine, replace `127.0.0.1` with the Docker bridge gateway address so the development container can reach Chroma. Run `docker network inspect bridge --format '{{(index .IPAM.Config 0).Gateway}}'` to find the address.

Check the connection from **inside the development container**.

```sh
curl -fsS "$CHROMA_URL/api/v2/heartbeat"
```

On the host, run `docker stop graphdatabase-chroma` to stop Chroma and `docker start graphdatabase-chroma` to restart it. Docker stores the data in the named volume `graphdatabase_chroma-data`.

## Design notes

- [Graph and vector search design](docs/design.md)
- [Architecture proposal](docs/architecture.md)
