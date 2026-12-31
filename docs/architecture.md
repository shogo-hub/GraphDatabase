# GraphSearch architecture proposal

The [functional requirements](requirement/functional-requirements.md) and [non-functional requirements](requirement/non-functional-requirements.md) define the local MVP. The diagram shows the proposed runtime components. Port numbers reflect the development environment.

## MVP

![The local C++ API scores every registered part using features from the database.](diagrams/mvp-architecture.svg)

## Registration and search

The viewer previews an STL file locally. On registration, it sends the file, original filename, part name and operation ID to the API. The API assigns a stable part ID and stores the STL locally. The database holds the part ID, name, original filename, storage path, extracted shape features, feature version and registration state.

The API marks a part as ready only after both writes succeed. For each query, the backend extracts features using the same version, scores every ready record and returns up to 10 parts, closest first. The viewer requests the selected STL for comparison. Query files stay outside the registered collection.

### C++ search interfaces

The search service receives two dependencies. `CandidateRetriever` reads all ready part IDs and features from the database in the MVP. `SimilarityScorer` applies the configured rules to each candidate. The service can switch retrieval strategies independently of scoring.

## Deletion and recovery

The Register tab loads ready parts from the API. Selecting a row loads the STL by part ID for the details panel. The viewer sends a deletion request for that ID only after the user confirms the name and original filename. On success, the viewer removes the row and clears the preview.

The API marks a part as deleted before removing its stored features and STL. If cleanup is interrupted, the API resumes it on restart. The same readiness check keeps deleted and incomplete parts out of search results.

The viewer retains the operation ID until it confirms the outcome. The API records the outcome locally so the viewer can recover it after reopening. On normal shutdown the API stops accepting registrations and waits for active writes up to the agreed limit.

## Open design choices

The database engine, shape extraction algorithm and scoring weights remain open. The [open questions](requirement/open-questions.md) cover duplicate names and the shutdown wait limit.

## After MVP

### FAISS candidate retrieval

![The database supplies features for rebuilding FAISS. The C++ search service uses FAISS candidate IDs to load features from the database and score the candidates.](diagrams/indexed-search.svg)

The database remains the authoritative record. A FAISS adapter can implement `CandidateRetriever` using vectors derived from stored features and a mapping to stable part IDs. The backend loads the corresponding ready records and ranks candidates with the same C++ rules.

On registration or deletion, commit the database change first, then update the index. Track the database revision covered by the index. If the index is missing, stale or incompatible with the feature version, score all ready records. Rebuild from the database and publish the new index only if it covers the current revision.

Before enabling FAISS, compare query time and top-10 overlap against full scoring. A candidate omitted by FAISS cannot be recovered during scoring.

### Hosted inference

The viewer can use a hosted API through its configurable endpoint. The backend can replace feature extraction with model inference. If the model changes the feature representation, recompute features from the stored STL files and build a matching index. Switch query extraction, stored features and the index to the new version together.
