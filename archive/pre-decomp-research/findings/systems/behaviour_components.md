# Behaviour Component System

> **Historical / Speculative Notes Disclaimer:** This document contains early working notes and rough hypotheses gathered from raw Ghidra decompiler pseudocode *before* full Pascal source recovery was completed. Many assumptions, struct offsets, and interpretations here are approximate or speculative and have not been retroactively reconciled with the recovered source. For authoritative engine behavior, refer directly to [`src/`](../../../../src/).

Status: first pass based on `decompiled/behaviour.c` (38 functions).
Date: 2026-05-18.

## Summary

`Behaviour` is an **ECS-like component** attached to a `GameObject` by class
name (optionally with a unique key). Every `GameObject` holds a **list of
Behaviours**, through which behavioral traits are added: physics
(inertia/force/torque), typed property bags, and custom mod behaviours.

This is the **primary extension mechanism** for adding functionality to a
unit or building without inheritance. Core logic lives in `TGameObject`.
All "add-ons" (whether the unit has physics, how it reacts to collisions,
what custom fields it carries) are Behaviours.

## API by Group

### Lifecycle

- `BehaviourCreate(gohnd, classname, uniq, usecurrentparser): Integer` —
  create and attach. `uniq=true` means "do not create if one of this class
  already exists." `usecurrentparser` initializes fields from the current
  parser context (roughly "read values from the `.nat` file").
- `BehaviourCreateWithKey(gohnd, classname, key, ...): Integer` —
  same + explicit key for later lookup
- `BehaviourDestroy(handle)` — remove
- `BehaviourClear(gohnd)` — remove all behaviours on the object
- `BehaviourClearRequested(gohnd)` — remove only those flagged for deletion
  (deferred destroy via flag)

### Identification and Lookup

- `GetBehaviourCount(gohnd): Integer` — number of behaviours on the object
- `GetBehaviourByIndex(gohnd, ind): Integer` — handle by index
- `GetBehaviourByClassName(gohnd, classname): Integer` — by class name
- `GetBehaviourByKey(gohnd, classname, key): Integer` — by class name and key
- `GetBehaviourUniqueItem(gohnd, classname): Integer` — first/unique item by class
- `GetBehaviourIndex(bhnd) / SetBehaviourIndex` — position in list (re-orderable)
- `GetBehaviourClassName(bhnd) / GetBehaviourKey / SetBehaviourKey` — metadata
- `GetBehaviourBaseObject(bhnd): Integer` — handle of owning `GameObject`
- `IsBehaviour(handle): Boolean` — type check

### Properties (Typed Property Bag)

Each Behaviour can carry **named fields** of different types. Get/Set API:

| Type | Get / Set Functions |
|---|---|
| Integer | `GetBehaviourIntProperty / SetBehaviourIntProperty` |
| Float | `GetBehaviourFloatProperty / Set` |
| Boolean | `GetBehaviourBoolProperty / Set` |
| String | `GetBehaviourStringProperty / Set` |
| Vector (3D) | `GetBehaviourVectorProperty / Set` |
| AffineVector (4D) | `GetBehaviourAffineVectorProperty / Set` |

This is a **runtime property bag** — fields are stored as name→value pairs,
and scripts read/write them by string key. Convenient for mods and cases
where the set of fields is not known ahead of time.

### Persistence

- `GetBehaviourPropertiesToParser(bhnd)` — serialize to parser tree
- `GetBehaviourPropertiesToParserByHandle(bhnd, parser_hnd)`
- `SetBehaviourPropertiesFromParser(bhnd)` — load from parser tree
- `SetBehaviourPropertiesFromParserByHandle(bhnd, parser_hnd)`

Through these functions, behaviours are loaded from / saved to nation
`.nat` files (where each unit is described as a list of property values).

### Inertia / Physics

| Function | Meaning |
|---|---|
| `BehaviourInertiaApplyForce(bhnd, fx, fy, fz)` | Apply force (3-axis impulse) |
| `BehaviourInertiaApplyTorque(bhnd, tx, ty, tz)` | Apply torque |
| `BehaviourInertiaApplyTranslationAcceleration(bhnd, ax, ay, az)` | Apply translational acceleration |
| `BehaviourInertiaMirrorTranslation(bhnd)` | Reflect movement vector (rebound) |
| `BehaviourInertiaSurfaceBounce(bhnd, ...)` | Bounce off a surface |

This is a **full physics Behaviour for dynamic objects**: cannonballs,
shrapnel, debris, destruction effects. Not for units (units do not use
inertia; they step directly along pathfinding routes).

## Architecture

```
TGameObject
  └─ Behaviour list (via FUN_004cc3e4(go), accesses some field of TGameObject)
       +0xc        count
       items via FUN_004cc8bc(list, index)
            TBehaviour
              ├─ +0  vtable pointer (PTR_FUN_004c66f8 = TBehaviourBase, others = derived)
              ├─ +6  pointer to ??? (set to FUN_007175f0 in Create)
              ├─ +7  pointer to DMScriptRoot.+0x4c (submanager)
              └─ ... typed property bag (parsed via vtable methods)
```

`FUN_00706090` is **`GetGameObjectByHandle`** (687 callers — #2 in
`anonymous_candidates`). Worth naming in `NameKnownAnonymous.py`.

`FUN_004cc3e4` is `_GetGameObjectBehaviours` (getter for the behaviour list
on a GO). `FUN_004cc40c` is `_GameObjectHasBehaviours` (boolean check).

## Architectural Conclusions

1. **Behaviours = composable, mod-friendly extension.** To add a new trait
   to a unit, there is no need to modify its base class — create a new
   Behaviour and add `BehaviourCreateWithKey(...)` in the `.nat` file.

2. **Property bags** — types live on the parameter/accessor (`Int`/`Float`/`Bool`/...).
   This is runtime-checked typing, not compile-time. If a script reads an
   `Int` from a field holding a `String`, behavior is undefined (likely an
   error or `0`).

3. **`BehaviourClearRequested`** — **deferred destroy** pattern.
   A behaviour is marked for deletion rather than freed immediately, then
   removed at the next "safe" point (likely after the tick). This prevents
   destroying a behaviour while other code is still iterating/processing it.

4. **Inertia API is limited**: only discrete operations (`Apply*`, `Mirror`,
   `Bounce`). No full collision solver is exposed to DWS — it runs in native
   engine code. The script API provides only triggers.

5. **`usecurrentparser` flag in `Create`** — heuristic meaning **"if we are
   currently parsing a `.nat` file, read properties from parser state."**
   Explains how `.nat` files declaratively instantiate behaviours when
   loading a nation.

## Open Questions

1. **Decompile `FUN_004c4254(classname)`** — lookup behaviour class by name.
   Through it we can extract the list of **all registered behaviour classes**
   in the executable.
2. **Full list of Behaviour classes** is known from RTTI
   (`internals/engine/rtti_class_map.md` — 22 `TXBehaviour*` classes).
   Cross-check against what is exposed to DWS.
3. **Exact field offsets of `TBehaviour`** — needed if we type the struct.
   Currently only `+6` and `+7` are visible.
4. **How is deferred destroy implemented?** Where is the "to-be-destroyed"
   flag stored? Likely at some `+?` offset in the behaviour struct.

## Cross-References

- Public `internals/engine/rtti_class_map.md` — `TXBehaviour*` (22 classes) — full class list.
- `findings/meta/struct_layouts.md` — `+0x4c → ?` field on behaviours
  (stored at `TBehaviour.+7`).
- `findings/systems/state_machine.md` — a Behaviour may own an SM accessed
  via property `state_machine_handle` (hypothesis).
