# GraphSearch

GraphSearch explores graph similarity and vector search. The C++ backend contains clustering and distance algorithms for comparing vectors.

## Repository layout

- [C++ algorithms](Backend/C++/GraphDatabase/Algorithm) include k-means clustering, inner product and L2 distance.
- [C++ tests](Backend/C++/GraphDatabase/test) cover k-means clustering.
- [Flask prototype](Backend/flaskr) contains experimental Python controllers.

## C++ development

Open the repository in VS Code and select **Dev Containers: Reopen in Container** to use the included C++ compiler, CMake, Ninja and OpenMP. The clustering code also requires Faiss, and the tests use Google Test.

## Design notes

- [Graph and vector search design](docs/design.md)
- [Architecture proposal](docs/architecture.md)
