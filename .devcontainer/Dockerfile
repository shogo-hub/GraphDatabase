# Ubuntu 24.04 (Noble) provides the vscode user used by devcontainer.json.
FROM mcr.microsoft.com/devcontainers/base:noble

# CMake and Ninja build the C++ backend. GDB and Clang tools support debugging and linting.
# Eigen handles vector math, Assimp imports meshes, and Google Test runs unit tests.
# libcurl and nlohmann/json let the backend exchange JSON with Chroma over HTTP.
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential cmake ninja-build pkg-config curl ca-certificates \
    gdb clang clang-format clang-tidy python3-venv util-linux \
    libeigen3-dev libassimp-dev libgtest-dev \
    libcurl4-openssl-dev nlohmann-json3-dev \
    && rm -rf /var/lib/apt/lists/*

# Keep the development Chroma server in its own Python environment.
RUN python3 -m venv /opt/chroma \
    && /opt/chroma/bin/pip install --no-cache-dir chromadb==1.5.3

# Install Oat++ 1.3.1 for the C++ HTTP API.
RUN curl -fsSL https://codeload.github.com/oatpp/oatpp/tar.gz/refs/tags/1.3.1 -o /tmp/oatpp.tar.gz \
    && echo "9dd31f005ab0b3e8895a478d750d7dbce99e42750a147a3c42a9daecbddedd64  /tmp/oatpp.tar.gz" | sha256sum -c - \
    && mkdir /tmp/oatpp \
    && tar -xzf /tmp/oatpp.tar.gz -C /tmp/oatpp --strip-components=1 \
    && cmake -S /tmp/oatpp -B /tmp/oatpp/build -G Ninja \
        -DCMAKE_BUILD_TYPE=Release -DOATPP_BUILD_TESTS=OFF -DOATPP_LINK_TEST_LIBRARY=OFF \
    && cmake --build /tmp/oatpp/build --parallel 4 \
    && cmake --install /tmp/oatpp/build \
    && rm -rf /tmp/oatpp /tmp/oatpp.tar.gz

# Bazelisk reads the workspace's .bazelversion when running bazel.
COPY install-bazelisk.sh /tmp/install-bazelisk.sh
RUN sh /tmp/install-bazelisk.sh && rm /tmp/install-bazelisk.sh
