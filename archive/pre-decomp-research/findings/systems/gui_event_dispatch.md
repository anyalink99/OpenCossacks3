# GUI / Event Dispatch System

> **Historical / Speculative Notes Disclaimer:** This document contains early working notes and rough hypotheses gathered from raw Ghidra decompiler pseudocode *before* full Pascal source recovery was completed. Many assumptions, struct offsets, and interpretations here are approximate or speculative and have not been retroactively reconciled with the recovered source. For authoritative engine behavior, refer directly to [`src/`](../../../../src/).

Status: first pass based on `decompiled/gui/event.c` (70 functions).
Date: 2026-05-18.

## Summary

"GUIEvent" is the **general callback mechanism** of Cossacks 3, not limited to GUI alone. Dispatched through it are: GUI events (click, mouse-down/up, keyboard), camera input (rotate, distance), map lifecycle (load/save), unit selection, network state change, and command execution.

Each event has a **registered state** in the SM (state machine name) that executes when the event fires. All `SetGUIEventStateOn*(state: String)` functions set this name; all `GetGUIEventStateOn*` functions read it.

## Architecture

```
DMScriptRoot
  └─ +0x4c  main sub-manager
       └─ ?  GUIRoot (via FUN_00710248(submanager))
            ├─ +0x390  byte  current event type (index into PTR_PTR_008fbae0 string table)
            ├─ +0x398  int   sender handle (handle of the GUI element that fired the event)
            └─ ... handler state fields for each event type
```

`FUN_00710248(submanager)` is **`GetGUIRoot`** (270 callers, observed in `anonymous_candidates`). All GUI functions (not just events) go through it.

## Event List (37 Types)

Each has a Get/Set state-name pair — totaling 74 functions (plus ~6 helpers for the current event).

### GUI Lifecycle
- `OnCreateGUI(state)` — element creation
- `OnDestroyGUI(state)` — deletion
- `OnUpdateGUI(state)` — tick update
- `OnResizeGUI(state)` — resize

### Mouse
- `OnMouseDown / OnMouseUp / OnMouseMove`
- `OnMouseEnterGUI / OnMouseLeaveGUI` — hover enter/leave element
- `OnMouseWheel` — scrolling
- `OnPressGUI / OnUnPressGUI / OnClickGUI` — press / release / click
- `OnHintGUI` — show tooltip
- `OnProgressGUI` — drag progress (?)
- `OnPressMiniMap` — minimap click (separated out)

### Keyboard
- `OnKeyDown` — key press

### Selection (In-Game Unit Selection)
- `OnBeginSelection` — start selection box
- `OnEndSelection` — finish selection
- `OnProcessSelection` — process selected units

### Camera Input
- `OnCameraRotate` — user camera rotation
- `OnCameraDistance` — zoom change

These are **script hooks on the camera** — scripts can intercept and, for example, cancel rotation or adjust the angle. Useful for animated cutscenes.

### Map Lifecycle
- `OnBeforeLoadMap / OnAfterLoadMap / OnAfterFullLoadMap` — map loading phases
- `OnBeforeSaveMap / OnAfterSaveMap` — saving

"AfterFullLoadMap" (vs "AfterLoadMap") indicates two-phase loading: map data first, followed by full object initialization. This is a hook between those stages.

### Commands
- `OnBeforeCmdExecute` — before executing a script command
- `OnCmdExecute` — at execution time

A script command is apparently a command from DMScript to the engine (e.g., `MoveUnit`, `BuildBuilding`). The hook allows validating or cancelling it.

### Misc
- `OnChange` — value change of some element
- `OnGUIHookEvent` — generic event hook
- `OnLanChange` — LAN connection state change

## Event Data Accessors

While a handler SM state is executing, the event exposes context accessible via:

- `GUIEventSender: Integer` — handle of the GUI element that triggered the event (or 0)
- `GUIEventInfo: String` — textual info about the event (e.g., event-type name or payload)
- `GetGUIEventMouseWheelDelta: Integer` — for `OnMouseWheel`, the current scroll delta

## Event Propagation

- `GUIEventAccepted(index)` — mark event as handled
- `GUIEventToParent(index): Boolean` — propagate event to parent
- `GUIEventToInherited(index): Boolean` — pass to inherited handler (inheritance pattern in the GUI tree)

This is a **classic event-bubbling pattern** like on the Web: the event bubbles up the GUI element tree, and each element can either handle it (`Accepted`) or propagate it further.

## Architectural Conclusions

1. **The event system is unified for all input**: user input (mouse/keyboard/wheel), camera input, GUI lifecycle, gameplay (selection), map lifecycle, and network — everything passes through one system. Scripts register an SM state as a handler.

2. **Interception via hooks** — almost every player action (including camera and selection) can be intercepted and modified from script. This offers huge flexibility for mods.

3. **`OnBeforeCmdExecute`** — critical point for **anti-cheat and validation in multiplayer**. If a script can cancel a command before execution, a server-authoritative model has an entry point for checks here.

4. **`PTR_PTR_008fbae0`** — global **event-type name table**. Using the byte index at `+0x390` of GUI root, it retrieves the string name of the current event. The table size equals the number of supported event types (at least 37 from our list).

5. **`OnLanChange`** — the only network event exposed to DWS. Scripts do not receive low-level packets (`RecordSynch`) directly — only the resulting changed state.

## Open Questions

1. **What is the offset of GUI root inside the submanager?** `FUN_00710248(*(root + 0x4c))` returns GUI root. Decompiling `FUN_00710248` will yield the concrete offset.
2. **`PTR_PTR_008fbae0`** — inspect the strings in this table to get the complete list of event types (there may be more than 37).
3. **`FUN_00770ed4` / `FUN_00770f4c` / `FUN_00770ff0`** — GUI root methods for event bubbling. Decompiling them will show exactly how propagation is implemented.
4. **`OnGUIHookEvent`** — generic hook. What is a "hook event"? Possibly an extension point for registering arbitrary custom events from mods.

## Cross-References

- `findings/systems/state_machine.md` — handlers are SM states executed when an event fires.
- `findings/meta/struct_layouts.md` — chain `+0x4c -> +?` (GUI root) is undocumented; requires decompiling `FUN_00710248`.
- Public `internals/engine/server_sync_architecture.md` — `OnBeforeCmdExecute` may serve as a validation point for commands prior to network transmission.
