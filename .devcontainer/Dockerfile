# Ubuntu 24.04 (Noble) provides the vscode user used by devcontainer.json.
FROM mcr.microsoft.com/devcontainers/base:noble

# CMake and Ninja build the C++ backend. GDB and Clang tools support debugging and linting.
# Eigen handles vector math, Assimp imports meshes, and Google Test runs unit tests.
# libcurl and nlohmann/json let the backend exchange JSON with Chroma over HTTP.
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential cmake ninja-build pkg-config curl \
    gdb clang-format clang-tidy \
    libeigen3-dev libassimp-dev libgtest-dev \
    libcurl4-openssl-dev nlohmann-json3-dev \
    && rm -rf /var/lib/apt/lists/*
