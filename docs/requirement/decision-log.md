# GraphSearch Requirements Decision Log

[Functional requirements](functional-requirements.md) · [Non-functional requirements](non-functional-requirements.md) · [Open questions](open-questions.md) · [Decision log](decision-log.md)

Use the functional and non-functional requirements for current scope and acceptance criteria. This log records decisions about scope and timing. Implementation status is tracked separately.

| Requirement | Decision | Still open |
| --- | --- | --- |
| R3, NFR4 | Store shape features in the local database and score all registered parts with C++ rules in the MVP. | [Shape scoring](open-questions.md#decisions-pending-confirmation) |
| R11, NFR6 | Evaluate FAISS as a rebuildable search index after the MVP. | [Index adoption](open-questions.md#index-adoption-r11-nfr6) |
| R12, R10 | List registered parts on the Register tab. Show the selected part in a right-hand panel and require confirmation before deletion. | [Duplicate part names](open-questions.md#decisions-pending-confirmation) |
| NFR1 | Set measurable search accuracy targets after the MVP. | [Test dataset and acceptance threshold](open-questions.md#search-accuracy-nfr1) |
| R8, NFR4, NFR5 | Run the viewer and backend independently. Allow accepted registrations to finish on normal shutdown and recover interrupted operations on restart. | [Shutdown wait limit](open-questions.md#decisions-pending-confirmation) |
| R1, R3 | Limit MVP registration and search to CAD-derived STL files. | [Additional formats](open-questions.md#additional-formats-r5) |
| R3 | Defer the decision on how size affects ranking. | [Ranking and filtering by size](open-questions.md#ranking-parts-of-different-sizes-r3) |
| NFR2 | Set the search response time target after the MVP. | [Time limit and test conditions](open-questions.md#search-response-time-nfr2) |
