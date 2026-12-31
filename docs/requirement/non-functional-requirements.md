# GraphSearch Non-functional Requirements (Draft)

[Functional requirements](functional-requirements.md) · [Non-functional requirements](non-functional-requirements.md) · [Open questions](open-questions.md) · [Decision log](decision-log.md)

## MVP

### NFR3 — Local operation

With the application installed and the machine disconnected from the network, the user must be able to register a CAD-derived STL file, search for similar parts, and compare a result with the query model on that machine.

### NFR4 — Registration integrity and recovery

Only fully saved parts appear in search results. After a restart, users can search and compare previously registered parts. Retrying the same operation ID creates at most one part, even if the original response was lost.

### NFR5 — Backend shutdown

On a normal stop request, the backend stops accepting new registrations and waits up to a configured limit for accepted registrations to finish. After a timeout or forced shutdown, the backend checks unfinished operations on restart. It excludes incomplete parts from search and reports interrupted registrations so users can retry.

## After MVP

### NFR1 — Search accuracy

On the agreed test dataset, measure the percentage of queries that return an expected match within the top *k* results. The percentage must meet or exceed the agreed target.

### NFR2 — Search response time

On the specified local machine and dataset, the viewer must display results within the agreed time limit after the user starts a search.

The [open questions](open-questions.md) track the targets and test conditions for NFR1, NFR2 and NFR5.
