# Stock Delphi common controls

Four Delphi 7 procedures supply 965 installed bytes. Their declarations and detailed MAP come from [ComCtrls.pas](../../recovered/pascal-vcl-130/ComCtrls.pas). The [verifier](verify.py) compiles the source, bounds both complete CFGs, checks entry and interval ownership, resolves each operand and replays the complete native body.

| Native VA | Procedure | Bytes | Ownership and dependencies |
| --- | --- | ---: | --- |
| `00451180` | `TTabStrings.Put` | 224 | Borrows the tab control and input string. The accepted `TTabStrings.Insert` identifies the adjacent RTL table, the error-string cell and the resource loader. The PE resource is checked in all available languages. |
| `00454260` | `TListColumn.Create` | 166 | The collection owns the inserted column. The constructor graph includes allocation, inherited construction and Delphi post-construction cleanup. |
| `004567F4` | `UpdateColumnOrder` | 316 | Nested inside `TCustomListView.HeaderWndProc`. Both callers push EBP at the same site, and the source maps the call to the guard on `FUpdatingColumnOrder`. The adjacent TypeInfo describes a dynamic array of signed 32-bit Integer in ComCtrls. The verifier checks both relocations and the pointed-to Integer type before binding the array descriptor. |
| `0045BA40` | `TToolBar.UpdateButtons` | 259 | Updates the existing native toolbar and keeps its buttons. The dependency on `TWinControl.HandleNeeded` is identified by a complete masked body from its accepted proof. Calls into Win32 retain their named import identities. |

The state and VMTs owned by the controls, resource cells, type descriptors and the Windows common-controls runtime remain external dependencies. Each of the four Pascal bodies contributes its own interval. No bytes are credited for its donors or metadata.

To reproduce the baseline, run `verify.py` under the four VA reservations. For an edit, change the corresponding procedure in the installed unit, keep the Delphi calling convention and slot constraints, and follow the [mixed build guide](../../recovered/README.md). Exercise setting tab text, creating a list column, dragging the header and refreshing a toolbar. Source-edit and in-game tests are pending.
