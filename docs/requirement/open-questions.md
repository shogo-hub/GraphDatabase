# GraphSearch Open Questions

[Functional requirements](functional-requirements.md) · [Non-functional requirements](non-functional-requirements.md) · [Open questions](open-questions.md) · [Decision log](decision-log.md)

When a decision is made, update the relevant requirement, record the decision in the log, and remove the resolved question here.

## Deferred decision

### Ranking parts of different sizes (R3)

We will decide later how to rank parts that share a shape but differ in size. Use a 10 mm diameter bolt as the query and compare two candidates.

- A 100 mm diameter bolt with the same shape.
- A 10 mm diameter bolt with a slightly different head shape.

Which candidate should rank higher? Should dimensions affect ranking or serve as a search filter?

## Decisions pending confirmation

| Topic | Current proposal | Decision to make |
| --- | --- | --- |
| Shape scoring (R3) | Apply the same rules to every part. | Choose STL features, normalization, weights and tie handling. |
| Users and demand | Focus on mechanical designers who reuse existing parts. | Check how many CAD models users can export as STL and how often they search for similar parts. |
| Registration (R1, R2) | Provide a dedicated Register tab with a required part name and a Register button. | Confirm the use of a single name field. |
| Duplicate part names (R1, R3, R10, R12) | Show the original filename in the details panel and deletion confirmation. | Decide whether to allow duplicate names and how to distinguish parts if both names and filenames match. |
| Backend shutdown (NFR5) | Allow accepted registrations to finish during normal shutdown. | Set the maximum wait before stopping the backend. |

## After MVP

### Filtering low-similarity results (R3, R11)

Decide whether to add a minimum similarity threshold after evaluating search accuracy.

### Index adoption (R11, NFR6)

Compare indexed search with full scoring on the same queries. Decide which collection sizes justify indexing, how many candidates to retrieve and how much overlap with the reference top 10 is acceptable.

### Additional formats (R5)

Decide whether to convert STEP files to meshes in the app and whether to support PLY meshes and point clouds.

### Search accuracy (NFR1)

Select test queries and expected matches. Set the rank cutoff and the minimum percentage of queries that must return an expected match within that cutoff.

### Search response time (NFR2)

Measure elapsed time from starting a search to displaying results in the viewer. Specify the local hardware, dataset size, query file sizes, and acceptable response time.
