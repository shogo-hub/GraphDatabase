# GraphSearch Functional Requirements (Draft)

[Functional requirements](functional-requirements.md) · [Non-functional requirements](non-functional-requirements.md) · [Open questions](open-questions.md) · [Decision log](decision-log.md)

## Purpose

Mechanical designers can use a 3D model to find previously registered parts, compare their shapes, and decide whether to reuse them.

## MVP

### Scope

- Use CAD-derived STL files for both registration and search. Evaluate search using the overall shape of individual parts.
- Treat each file as one searchable item. If a file contains several parts, compare their combined shape as a single item.

The following requirements are proposed for the MVP. The [open questions](open-questions.md) include how to rank parts of different sizes.

### Part registration

| ID | User action | Acceptance criteria |
| --- | --- | --- |
| R1 | Select an STL file on the Register tab. | The user can preview the shape and enter a part name. The proposed MVP form has one text field for the part name. |
| R2 | Click Register. | A part name is required. If the name is blank, the viewer prompts the user to enter it and creates no record. Successful registration adds the part to the searchable collection. Previewing alone leaves the count unchanged. |

### Registered parts and deletion

| ID | User action | Acceptance criteria |
| --- | --- | --- |
| R12 | Open the Register tab and select a part from the list. | The tab lists registered parts without requiring a search. Selecting a part opens a panel on the right with its name, original STL filename and 3D preview. |
| R10 | Click “Delete registration” at the bottom of the details panel. | The confirmation dialog shows the part name and original filename and warns that the part will disappear from search results. Cancel leaves the collection unchanged. Confirm removes only the selected part from the list and subsequent searches, including after a restart. |

### Registration status and recovery

| ID | User action | Acceptance criteria |
| --- | --- | --- |
| R7 | Submit a part for registration. | The viewer shows progress and disables repeat submission. It confirms registration only after the STL, name and search data are saved. A confirmed failure displays the reason and a retry option. |
| R8 | Close and reopen the viewer during registration. | Closing the viewer leaves the backend running. The viewer can recover the operation ID and display the latest status, including any failure and how to retry. If the outcome is unknown, the viewer reports that it could not confirm registration and checks the status before retrying. |
| R9 | Select an unreadable or unsupported file. | The viewer explains the problem and allows a replacement file. The registered part count stays the same. |

### Similarity search and comparison

| ID | User action | Acceptance criteria |
| --- | --- | --- |
| R3 | Select an STL file on the Search tab and run a search. | The system extracts query features and scores every registered part using the same shape rules. The viewer shows up to 10 part names, closest first. The search leaves the registered count unchanged. |
| R4 | Select a search result. | The browser displays the query model and the selected part side by side for comparison. |

### API endpoint configuration

| ID | User action | Acceptance criteria |
| --- | --- | --- |
| R6 | Set the API address before starting the viewer. | The operator can change the address without modifying the viewer's source code. On startup, the viewer uses the configured address for registration, search and deletion. |

### Example acceptance test

1. Start with an empty database. Preview an STL file and verify that the registered part count is zero.
2. Try to register with a blank name and verify that the count stays at zero. Enter “Part A”, register it, and verify that the count is one.
3. On the Search tab, select a different STL file with the same shape and run a search.
4. Verify that part A appears exactly once and that both models can be viewed side by side.
5. Verify that the registered part count is still one.
6. On the Register tab, select Part A and verify its name, original filename and 3D preview in the right panel.
7. Click “Delete registration” and verify the confirmation details. Cancel and verify that Part A remains listed.
8. Repeat the action and confirm. Verify that the count returns to zero and that a search after restarting the application returns no parts.

## After MVP

One proposed extension is to split a file containing multiple parts into individual searchable parts automatically.

### Indexed search

| ID | User action | Acceptance criteria |
| --- | --- | --- |
| R11 | Search with indexing enabled. | The system retrieves candidates from the index, applies the same shape rules as R3 and returns up to 10 parts, closest first. New registrations are eligible for search and deleted parts are excluded. |

### CAD conversion

| ID | User action | Acceptance criteria |
| --- | --- | --- |
| R5 | Search using converted data for a registered part. | The system links the original file and the converted mesh to the same part. The part appears only once in the results. |
