# -*- coding: utf-8 -*-
# Name anonymous functions (FUN_xxxxxxxx) that we've identified by hand from
# decompilation patterns. Idempotent: re-running just re-applies.
#
# Each entry is (address, name, optional_comment). Address is RVA from
# Ghidra; name is what we want to see in decompilations.
#
# Add an entry here when:
#   - the function is anonymous (FUN_xxxxxxxx in the database)
#   - its role is clear from decompilation patterns or from RTL conventions
#   - it appears in >= 2 already-decompiled functions
#
# Each addition makes every future decompilation cleaner via type/name
# propagation by Ghidra.
#
# @category Cossacks
# @runtime Jython

from ghidra.program.model.symbol import SourceType

# (address_hex, new_name, plate_comment)
NAMES = [
    # === DMScript runtime root ===
    ("0x00705944", "GetDMScriptRoot",
     "Singleton getter for the DMScript runtime root TdwsUnit object. "
     "Body: lazy-init via factory FUN_005192f8(class_ref, 1, 'DMScript', 0). "
     "Returns DAT_00905134 (the singleton instance). "
     "All DWS-native callbacks that touch global engine state start by "
     "calling this getter. The chain (root + 0x4c) -> sub-manager -> field "
     "is how scripts reach map-gen state, AI-region state, etc."),

    # Players sub-manager getter (manager+0x4c, then +0x60)
    ("0x00705dbc", "GetPlayersCollection",
     "Returns the players-collection field from a sub-manager. Called as "
     "((sub_mgr = root.subAt0x4c); if (sub_mgr) return sub_mgr[0x60]; "
     "else return 0). Body size 14 bytes. Used in 100+ Get*Player* DWS "
     "callbacks."),

    # === Handle validation (returns handle if it's of expected class, 0 otherwise) ===
    # Each of these is `(handle is TClass) ? handle : 0` — type-checked handle resolution.
    ("0x00706090", "ValidateGameObjectHandle",
     "(handle is TGameObject) ? handle : 0. Type-checked handle "
     "resolution. 687+ callers — used by every Get*ByHandle GameObject "
     "function as the first guard. Internally calls _System_IsClass "
     "with PTR_FUN_007c31ac (TGameObject vtable)."),
    ("0x00706000", "ValidateStateMachineHandle",
     "(handle is TStateMachine) ? handle : 0. Same pattern as "
     "ValidateGameObjectHandle but for SM (DAT_008624a8 vtable). 50+ "
     "callers from all StateMachine* DWS functions."),
    ("0x0070631c", "ValidateAIRegionHandle",
     "(handle is TAIRegion) ? handle : 0. Same pattern. ~30 callers from "
     "AIRegion*ByHandle functions."),

    # === Current execution context (DMScriptRoot.+0x50) ===
    ("0x00705d38", "GetCurrentExecutionTarget",
     "Returns the 'current execution target' object stored in "
     "DMScriptRoot.+0x50.+0x10. This is the implicit object context for "
     "GameObjectMy*, GroupGetMy*, PlayerGetMy* DWS functions — set by "
     "the engine before invoking a SM-state handler. ~270 callers."),
    ("0x00705d48", "IsCurrentExecutionTargetGameObject",
     "Bool guard: returns true if GetCurrentExecutionTarget() returns a "
     "valid TGameObject pointer (uses _System_IsClass). Used at the top "
     "of every GameObjectMy* function as 'do we have a valid context'."),

    # === GUI root via submanager chain ===
    ("0x00710248", "GetGUIRoot",
     "GUI subsystem root. Chain: submanager.+0x58.+0x34.+0xcc. 270+ "
     "callers — every GUI* DWS function. Note: takes the submanager "
     "(root.+0x4c) as parameter, not the root itself."),
    ("0x00710270", "GetCameraInfoManager",
     "CameraInfo presets collection. Chain accessor on submanager. "
     "Used by all CameraInfo*/AddCameraInfo/DeleteCameraInfo DWS funcs."),
    ("0x00710280", "GetCameraManager",
     "Live Camera state manager. Chain accessor on submanager. Used by "
     "all GetCamera*/SetCamera* DWS functions (camera/_misc bucket)."),

    # === Specialised collection getters ===
    ("0x00705df4", "GetCameraTrackManager",
     "Camera tracks collection. Used by AddCameraTrack and all "
     "*CameraTrack* DWS functions."),
    ("0x00705de0", "GetAIRegionManager",
     "AIRegion collection. Returns AI manager submanager. Used by "
     "AIRegionDo*Objects (without handle param) and CreateAIRegion."),
    ("0x00705e08", "GetVisualEffectManager",
     "Visual effects / clouds manager. Used by MakeRandomClouds and "
     "similar visual DWS functions."),
    ("0x007061c8", "GetCollectionItemByIndex",
     "Generic collection accessor: takes (root, index), returns item or "
     "0. 270+ callers across many subsystems where indexed access is "
     "needed (GUI elements, group items, etc.)."),

    # === Behaviour internals ===
    ("0x004cc3e4", "GetGameObjectBehaviours",
     "Returns the behaviour-list field from a TGameObject. Used by "
     "every Behaviour* DWS function as the first step after handle "
     "validation."),
    ("0x004cc40c", "GameObjectHasBehaviours",
     "Bool check: does this TGameObject have any behaviours attached? "
     "Used as guard before Behaviour iteration."),
    ("0x004cc8bc", "BehaviourListItemAt",
     "Returns Nth behaviour from a behaviour-list. Index access."),

    # === Delphi RTL string helpers ===
    # These are System unit functions — string lifecycle (LStrClr, LStrAsg, LStrCmp)
    # and class identity (IsClass).
    ("0x00405400", "_System_LStrClr",
     "Delphi RTL System._LStrClr: clear AnsiString pointed to by param_1, "
     "decrement refcount at (str - 8), free if hit zero. THE MOST CALLED "
     "function in the binary (1708 callers). Body 35 bytes. Returns "
     "param_1 for chaining."),
    ("0x00405454", "_System_LStrAsg",
     "Delphi RTL System._LStrAsg: assign AnsiString src to *dest with "
     "refcount management. If src refcount is positive, increment; if "
     "negative (const-string), do copy-on-write via FUN_004054c4 + "
     "FUN_00403104. Decrement old *dest refcount, free if zero. 1364 "
     "callers."),
    ("0x0040470c", "_System_IsClass",
     "Delphi RTL System.@IsClass: 'Obj is TClass' check. Returns "
     "non-zero if Obj's vtable matches TClass (or its descendant). "
     "Used everywhere — handle validation, dynamic dispatch, type "
     "guards. ~700 callers."),
    ("0x00404574", "_TObject_Free",
     "Delphi RTL TObject.Free analog: virtual destructor call via "
     "vtable[-4] (the Destroy slot). Body: if (obj) (**vtable[-4])(obj, 1). "
     "530+ callers — every TObject lifetime termination."),
    ("0x00404944", "_System_FinalizeRecord",
     "Delphi RTL record-finalize helper: calls vtable[-0x1c] = "
     "vmtFinalize on the object. Used in countless cleanup paths. "
     "700+ callers."),
    ("0x00405424", "_System_LStrArrayClr",
     "Loop variant of _System_LStrClr — clears an array of AnsiStrings "
     "with refcount decrement. Takes (array_ptr, count). 600+ callers."),
    ("0x0040be30", "_System_LStrEqu",
     "AnsiString equality check. Returns 1 if equal, 0 otherwise. "
     "Compares length-prefix at (-4) first, then byte-compare via "
     "FUN_0040bddc. ~280 callers."),
    ("0x00404544", "_System_FinallyHandler",
     "SEH 'finally' wrapper for Delphi try-finally. Calls "
     "_System_InitializeRecord and FUN_004048ec for unwind. ~330 callers."),

    # === Phase 3 ===
    ("0x00424d50", "_TList_GetItem",
     "Delphi TList.Items[index] — bounds-checked array access. "
     "Layout: param_1[0]=vtable, [1]=items_ptr, [2]=count. ~250 callers."),

    ("0x007060d8", "ResolveTaggedHandle",
     "Resolves a packed handle (high 16 = collection, low 16 = item) "
     "via the +0x60 submanager field. Both halves must have high bit "
     "set (0x8000) to be a valid tag-handle. ~390 callers from tagged "
     "Get*/Set* DWS functions and RecordCustomBeginTagObject."),

    ("0x00706180", "ValidatePlayerHandle",
     "(handle is TPlayer) ? handle : 0. Same pattern as "
     "ValidateGameObjectHandle/StateMachineHandle, but for class with "
     "vtable at DAT_007899cc. ~80 callers from Player* functions."),

    ("0x007101f0", "GetUIRootManager",
     "Returns *(submanager + 0x58) + 0x34. This is the base GUI/UI "
     "submanager from which GUI root, Sound manager, etc. are reached. "
     "~70 callers."),

    ("0x00710238", "GetSoundManager",
     "Returns *(submanager+0x58+0x34) + 0xb0 — Sound submanager, "
     "derived from UIRootManager. Used by Snd* and audio DWS functions."),

    ("0x005192f8", "_TObject_Construct",
     "Generic Delphi TObject constructor wrapper with try-finally SEH. "
     "Takes (vtable_ref, flag, name, init_arg). Used as factory for "
     "TdwsUnit, GameManager objects, and various engine singletons. "
     "~530 callers."),

    ("0x00733590", "_RecordManager_BeginTagWrite",
     "Polymorphic tag-write entry point for RecordManager. Dispatches "
     "by object class (TGameObject vs alternative TClass at "
     "PTR_FUN_007af634), opens binary write buffer at +0x118. Used by "
     "RecordCustomBeginTagObject/StateMachine/GUI/Map and "
     "RecordSynchBegin* — core sync/replay write entry."),

    # === Behaviour internals ===
    ("0x004c4254", "BehaviourClassByName",
     "Look up TBehaviourClass by name in global registry DAT_00902e70. "
     "Iterates registry, compares string keys, returns class ref or 0."),
    ("0x004c4ba0", "BehaviourListFindByClass",
     "Find first behaviour of given class in object's behaviour list "
     "((obj+8)+8 collection). Returns behaviour or 0."),
    ("0x004c4b00", "BehaviourListClear",
     "Iterate behaviour list, call parent's vtable[+0xc] for each, "
     "_TObject_Free each behaviour, set count to 0."),
    ("0x004c4a80", "BehaviourListAdd",
     "Add behaviour to object's list. If not already present (via "
     "FUN_004c4b58), calls behaviour's vtable[+0x1c] = AddToList "
     "method. Else appends index via FUN_004c49a8."),
    ("0x004c4b58", "BehaviourListIndexOf",
     "Find index of behaviour in list, or -1 if absent."),
    ("0x004c49a8", "BehaviourListAppendIndex",
     "Append (list_ptr, index_or_existing) to behaviour list."),

    # === Phase 4: stream write primitives (EconomyPackage layer) ===
    # Stream object layout:
    #   +0x08  data buffer ptr
    #   +0x0c  current position/size
    #   +0x14  bitfield accumulator byte
    #   +0x15  bitfield mask byte
    ("0x005b4620", "_Stream_WriteBytes",
     "Core stream-write primitive. Takes (stream, data_ptr, length). "
     "Resizes via FUN_005b4334 if needed, copies bytes to "
     "stream.buffer+stream.pos. All higher-level Write* primitives "
     "delegate here."),
    ("0x005b4760", "_Stream_WriteByteVal",
     "Write 1 byte from value parameter (wraps to local then "
     "_Stream_WriteBytes). Used by RecordCustomWriteBoolean."),
    ("0x005b4838", "_Stream_WriteByteDirect",
     "Write 1 byte directly. Used by RecordCustomWriteByte and as the "
     "bitfield-flush target."),
    ("0x005b4774", "_Stream_WriteUint32",
     "Write 4 bytes (Integer). Used by RecordCustomWriteInteger."),
    ("0x005b4788", "_Stream_WriteInt24",
     "Write 3 bytes (Int24 nonstandard length). Used by "
     "RecordCustomWriteInt24."),
    ("0x005b468c", "_Stream_WriteFloat",
     "Write 4 bytes (Float). Used by RecordCustomWriteFloat."),
    ("0x005b4568", "_Stream_BeginBitfieldWrite",
     "Reset bitfield accumulator (+0x14) and mask (+0x15) to 0. Begins "
     "a bit-packing run."),
    ("0x005b4574", "_Stream_EndBitfieldWrite",
     "Flush bitfield accumulator: if mask != 0 (have pending bits), "
     "writes the accumulator byte via _Stream_WriteByteDirect."),
    ("0x005b4874", "_Stream_WriteBit",
     "Set/clear bit in accumulator based on param_2. Auto-flushes when "
     "mask wraps (8 bits filled)."),

    # === Phase 4: PathDataThread inner accessors ===
    # All take (outer_thread_obj), read inner at outer+0x58.
    # Inner thread layout:
    #   +0x0e   is_suspended (bool/byte)
    #   +0x58   priority field
    ("0x007d761c", "_PathThread_GetCount",
     "Read thread count via FUN_0084e098(inner). Returns 0 if inner null."),
    ("0x007d74f4", "_PathThread_Suspend",
     "Call FUN_0042e280 on inner if it's not already suspended (inner+0xe == 0)."),
    ("0x007d750c", "_PathThread_Resume",
     "Call FUN_0042e2ec on inner if it IS suspended (inner+0xe != 0)."),
    ("0x007d75a8", "_PathThread_IsSuspended",
     "Returns the byte at inner+0xe — the suspended flag."),
    ("0x007d7598", "_PathThread_Terminate",
     "Call FUN_0084e1d0(inner) — terminate the thread cleanly."),
    ("0x007d75b8", "_PathThread_Clean",
     "Call FUN_0084e1f8(inner) — clear pending tasks."),

    # === Phase 5: PackedFloat stream impl ===
    ("0x005b46e0", "_Stream_WritePackedFloat",
     "Write 2-byte packed float. Body: normalize value to [0,1] via "
     "(value-min)/(max-min), clamp, convert to uint16 via FUN_004a6a5c, "
     "write 2 bytes. Confirmed format: PackedFloat = uint16 in "
     "[min,max] range — i.e. ~16 bits of precision over given range."),
    ("0x005b40f4", "_Stream_ReadPackedFloat",
     "Read 2-byte packed float. Symmetric to _Stream_WritePackedFloat. "
     "Reads uint16, converts back to float via inverse normalization."),

    # === Phase 5: TGameObject methods (vtable / instance) ===
    ("0x007c32ec", "_TGameObject_GetSyncContext",
     "Get sync SM-handle for TGameObject via chain "
     "go.+0xc8(sync_wrapper).+0x28(inner).+0x10(sm_handle). Returns 0 "
     "if context invalid (via _TGameObject_IsSyncContextValid). 200+ "
     "callers — central to SM-state queries on objects."),
    ("0x007c330c", "_TGameObject_IsSyncContextValid",
     "Check that go.+0xc8.+0x28 is non-null and its +0x8 flag is set. "
     "Returns bool. Used before _TGameObject_GetSyncContext."),
    ("0x007c7d48", "_TGameObject_GetCustomName",
     "TGameObject.CustomName accessor — returns custom-name AnsiString. "
     "Called from GetGameObjectCustomNameByHandle."),
    ("0x007c7db8", "_TGameObject_GetBaseName",
     "TGameObject.BaseName accessor — race-prefixed base unit name. "
     "Called from GetGameObjectBaseNameByHandle."),
    ("0x007c342c", "_TGameObject_GetStateName",
     "TGameObject.StateName accessor — current SM-state name. Called "
     "from GetGameObjectStateNameByHandle."),

    # === Phase 5: Collection / Player resolver internals ===
    ("0x0078edf8", "_PlayerCollection_IndexOfGameObject",
     "Player's collection: find GameObject's index in player's owned "
     "list. Used by GetGameObjectIndexByHandle."),
    ("0x007b03c0", "_GroupStruct_GetHandle",
     "Extract group handle from group-struct pointer (TGroup at "
     "TGameObject.+0xac). Used by GetGameObjectGrHandleByHandle."),

    # === Phase 5: SM state-by-name ===
    ("0x00863c3c", "_StateMachine_GetStateByName",
     "Lookup SM-state by name string. First short-circuits via current "
     "state index (sm.+0x24), then iterates if no match. Used in "
     "RecordCustomBegin* and StateMachineSwitchTo/Execute. State record "
     "layout: +0x08 = name (PChar)."),
    ("0x00863aa0", "_StateMachine_GetStateByIndex",
     "Get state record by index. Returns ptr to state record."),

    # === Phase 5: More RTL string helpers ===
    ("0x004058b0", "_System_LStrAddRef",
     "Atomic refcount increment for AnsiString (only if refcount >= 0, "
     "i.e. heap-allocated, not const). ~260 callers."),
    ("0x00407ae0", "_LoadStringResourceA",
     "Wraps WinAPI LoadStringA — load string from resource by ID into "
     "buffer. Used in locale-loading paths."),
    ("0x00407b38", "_GetLocaleInfoLanguageA",
     "Wraps WinAPI GetLocaleInfoA with LOCALE_SISO639LANGNAME (0x1004) — "
     "returns 2-letter language code."),
    ("0x00404954", "_TObject_AfterConstruction",
     "Calls vtable[-0x18] if param>=1 — Delphi 'AfterConstruction' "
     "hook (analogous to C++ post-ctor)."),

    # === Phase 8: Player + Vars collection helpers ===
    ("0x0078f90c", "_PlayersCollection_FindByName",
     "Find TPlayer in players-collection by name string. Called by "
     "GetPlayerControlMode, GetPlayerStatic, GetPlayerCountOfGameObjects "
     "etc. when caller uses player-name form."),
    ("0x0078fff4", "_PlayersCollection_Count",
     "Returns total number of players. Body: 5 bytes — trivial accessor."),
    ("0x0086409c", "_StateMachine_GetVariableInt",
     "Read int variable from a StateMachine's vars-collection (sm.+0x18). "
     "Takes (sm: TStateMachine*, key: PChar). Earlier name "
     "_VarsCollection_GetInt was misleading: param is a SM, not the "
     "vars-collection directly. Evidence: GetPlayerIntValueByHandle "
     "passes player.+0x24 (which is TStateMachine* per "
     "RecordCustomBeginTagObject Player branch) to this fn."),
    ("0x00705d90", "IsCurrentExecutionTargetPlayer",
     "Bool guard: true if GetCurrentExecutionTarget(root) is a "
     "TPlayer (uses _System_IsClass). Mirror of "
     "IsCurrentExecutionTargetGameObject for player context."),
    ("0x00846dc4", "_LocaleString_LookupByIndex",
     "Returns localized string by index (or default if 0). Used in "
     "GetPlayerControlMode to map mode-byte to readable string."),

    # === Delphi RTL helpers (64-bit math on 32-bit ISA) ===
    ("0x00406718", "_System_Mul64",
     "Delphi RTL 64-bit multiplication helper (System unit). "
     "Returns 64-bit product in EDX:EAX."),
    ("0x004067b8", "_System_Add64",
     "Delphi RTL 64-bit addition helper. Returns 64-bit sum in EDX:EAX "
     "with carry propagation."),
    ("0x008484ac", "_System_PackInt64",
     "Delphi RTL helper for packing two 32-bit halves into an Int64 in "
     "EDX:EAX (low + high -> Int64)."),
    ("0x008484d0", "_System_UnpackInt64",
     "Delphi RTL helper for unpacking an Int64 in EDX:EAX into two 32-bit "
     "halves stored via var-pointer arguments."),

    # === Phase 9: Group / Behaviour / AIRegion accessors (from getter analysis) ===
    ("0x006d87ec", "_ResolveBehaviourHandle",
     "Resolve a behaviour handle to its TBehaviour pointer (or 0). "
     "All Get/SetBehaviour* DWS functions call this first. Same pattern "
     "as ValidateGameObjectHandle but for TBehaviour."),
    ("0x007b1f4c", "_Group_GetCount",
     "Count of GameObjects in a TGroup. Used by "
     "GetGroupCountGameObjectsByHandle."),
    ("0x007bfc9c", "_Group_GetRadius",
     "Compute TGroup's bounding radius (likely max distance from "
     "center to any member). Used by GroupGetRadiusByHandle."),
    ("0x004cc5c8", "_Behaviour_GetBaseObject",
     "Return the TGameObject that owns this behaviour. Used by "
     "GetBehaviourBaseObject."),
    ("0x004c45e8", "_Behaviour_GetIndex",
     "Return the behaviour's index in its parent's behaviour-list. "
     "Used by GetBehaviourIndex."),
    ("0x00863b54", "_StateMachine_GetStateCount",
     "Return total state count in a TStateMachine. Used by "
     "_StateMachine_GetStateByName as the loop bound."),

    # === Phase 10: Topology / pathfinding internals (closes "units path into water" question) ===
    # The pathfinding engine in C3 is a two-level zone-graph (TTopology) plus a
    # low-level bypass map. Walkability is checked by a parametric predicate
    # (_World_IsCellWalkable) whose comparison mode and value are set on the
    # query struct, NOT passed per-call. Stale/wrong filter -> wrong walkability.
    ("0x0084a7d8", "_World_IsCellWalkable",
     "Walkability predicate. Signature (world: TWorldGrid*, x, y: int) -> "
     "bool. Returns 1 if cell at (x,y) is walkable for the query class "
     "encoded in world.+0x14 (cmp_val) + world.+0x28 (cmp_mode: 0/1 = "
     "always walkable, 2 = blocked if cell_class<=cmp, 3 = <, 4 = !=, "
     "5 = > only, 6 = >=, 7 = =). cell+0x1c = tile_class; if ==1 always "
     "walkable. cell+0x8/+0xc = occupier list; checked the same way."),
    ("0x007de2c0", "_Topology_UpdateRect",
     "Inner of TopologyUpdate(minx,miny,maxx,maxy). Re-runs the build "
     "phases on the dirty rectangle: re-classify tiles, rebuild zone "
     "graph for affected zones, recompute weights and bypass map. "
     "Critical for keeping pathfind correct after wall/palisade placement."),
    ("0x007dcbc0", "_Topology_Build",
     "Inner of TopologyBuild. Full rebuild: clears the entire bypass "
     "map, runs all 7 build phases (classify->graph->connections->"
     "weights->validate->bypass map->finalize). Expensive; called at map "
     "load and from script via TopologyBuild()."),
    ("0x007dfe14", "_Topology_FindPathAroundCollision",
     "Inner of TopologyGetPathAroundCollision(xS,yS,xE,yE). Walks a 3x3 "
     "neighbourhood of the start/end tiles to find walkable seed; then "
     "runs a flood-search (FUN_007df9d0) until reaching the end. If end "
     "unreachable directly, splits along a midpoint and recurses. The "
     "3x3 fallback is what makes units 'creep' into water tiles when "
     "all dry neighbours are occupied by other units/buildings."),
    ("0x007df9d0", "_Topology_FloodSearch",
     "Greedy BFS-like flood from (start_x, start_y) toward (end_x, "
     "end_y) marking the bypass map cells. For each step, scans the "
     "3x3 neighbourhood, picks the cell that maximises Chebyshev "
     "distance toward the goal AND passes _World_IsCellWalkable + line "
     "test FUN_007df160. Returns the next cell to step into."),
    ("0x007dcdf0", "_Topology_ClassifyTilesIntoZones",
     "Build phase 1: place zones on a regular grid (zone_size in "
     "topology.+0xc), then for each tile NOT yet assigned and NOT "
     "blocked (_Topology_IsCellBlocked), flood-fill the 8 neighbours "
     "into the current zone via _Topology_QueueCellForFlood. Each "
     "connected walkable region becomes ONE zone."),
    ("0x007dd27c", "_Topology_BuildZoneGraph",
     "Build phase 2: compute zone-to-zone adjacency lists. For each "
     "boundary cell between two zones, add neighbour links."),
    ("0x007dd574", "_Topology_ComputeConnections",
     "Build phase 3: compute zone connection records (the actual "
     "paths between adjacent zones along their shared boundary)."),
    ("0x007ddd78", "_Topology_ComputeZoneWeights",
     "Build phase 4: compute weight/cost for each zone (based on size, "
     "internal obstacles, etc.) for use in A* over the zone graph."),
    ("0x007dde58", "_Topology_FinalizeZones",
     "Build phase 5: validate / optimise zone structures. Takes a "
     "boolean (1 = full validation, 0 = incremental from "
     "TopologyUpdate)."),
    ("0x007dc66c", "_Topology_ComputeBypassMap",
     "Build phase 6: compute the low-level bypass map (topology.+0x50) "
     "from the zone graph. The bypass map is a 2D array of (zone_index, "
     "path_index) entries used for fine-grained navigation within a "
     "zone or between adjacent zones."),
    ("0x007dc710", "_Topology_PostBuildFinalize",
     "Build phase 7: final pass after bypass map is computed. Likely "
     "reconnects floating zones or marks complete-ness flag."),
    ("0x007dafb8", "_Topology_GetCellZoneIndex",
     "Returns the zone index of cell (x, y), or -1 if cell has no "
     "zone (blocked / outside)."),
    ("0x007daff8", "_Topology_SetCellZoneIndex",
     "Sets the zone index for cell (x, y) in topology's tile->zone "
     "lookup. Used during build/update phases."),
    ("0x007db07c", "_Topology_SetCellPathIndex",
     "Sets the bypass map path-index for cell (x, y) (second half of "
     "the bypass map entry)."),
    ("0x007db0c0", "_Topology_GetWorld",
     "Returns topology.+0x14, the TWorldGrid* that the walkability "
     "predicate operates on."),
    ("0x007dc60c", "_Topology_AddPathGameObject",
     "Add a TGameObject to topology's dynamic-obstacles list "
     "(topology.+0x38). Type-checked via _System_IsClass with "
     "PTR_FUN_007c31ac (TGameObject vtable). Called from script via "
     "TopologyAddPathGameObjectByHandle when a unit becomes a path "
     "obstacle for other units."),
    ("0x007cdacc", "_TGameObject_GetCollisionRadius",
     "Polymorphic collision-radius accessor. If go.+0xa0 byte flag is "
     "0, returns scalar radius via FUN_004ca7dc. Else, computes bbox "
     "radius from go.+0x98 vector via FUN_0081f8a4. Called by "
     "GetGameObjectCollisionRadiusByHandle and "
     "GetGameObjectMyCollisionRadius."),

    # === Phase 11: Cadencer + per-unit progress (closes "quantum tunneling" question) ===
    ("0x0050b090", "_TCadencer_Progress",
     "TCadencer.Progress: the per-frame tick advancer. Reads OS timer, "
     "computes elapsed = now - last; clamps to max_step (+0x60) to "
     "prevent spiral-of-death; if fixed-substep mode (+0x70 > 0), "
     "subdivides elapsed into N steps of fixed dt and re-enters listener "
     "loop N times. Listeners at +0x30 (TList); each vtable[+0x30](self, "
     "dt_struct) called per substep. Note: per-unit Progress is NOT in "
     "the cadencer listener list — scripts call "
     "GameObjectDoProgressByHandle explicitly with cadencer's current dt."),
    ("0x0050b6a8", "_TCadencer_QueryFreshTime",
     "Refresh current timestamp from FUN_0050b644 (probably "
     "QueryPerformanceCounter wrapper); store at +0x50 = (now - "
     "start_time) * time_multiplier (+0x38)."),
    ("0x0050b6d4", "_TCadencer_GetCurrentDelta",
     "Copy 4 ints from cadencer.+0xc0..+0xcc into out_struct. Layout: "
     "out[0/1] = current dt (double), out[2/3] = accumulated_time "
     "(double). Used by GameObjectDoProgressByHandle and similar to "
     "pass cadencer's dt to per-unit Progress without re-querying."),
    ("0x007c4ea4", "_TGameObject_DoFastFrmAnimProgressChildren",
     "Progress animation on go.+0xa4 (primary anim ctx) + all children "
     "(via FUN_004c9d70/FUN_004c9d90). Called from "
     "GameObjectDoFastFrmAnimProgressChildrenByHandle. Delegates to "
     "FUN_00568ff8 — the actual anim-step function."),

    # === Phase 12: Threading model (closes "CPU core load" question) ===
    # Binary has exactly 1 CreateThread call (via _System_BeginThread). All
    # threads go through Delphi's TThread.Create. 7 distinct TThread
    # descendant constructors -> 7 named thread classes in the binary.
    ("0x004053b4", "_System_BeginThread",
     "Delphi RTL System.BeginThread: malloc'ate {user_proc, user_param}, "
     "call CreateThread with universal _System_ThreadWrapper as entry. "
     "Sets DAT_008fd04d = 1 (Delphi IsMultiThread flag). Sole caller of "
     "the CreateThread WinAPI import in the binary."),
    ("0x0040537c", "_System_ThreadWrapper",
     "Delphi RTL universal CreateThread entry point. Reads "
     "{user_proc, user_param} from the heap struct allocated by "
     "_System_BeginThread, invokes user_proc(user_param). For TThread "
     "descendants, user_proc is _TThread_ThreadProc and user_param is "
     "the TThread instance."),
    ("0x0042de98", "_TThread_Create",
     "Delphi RTL TThread.Create(self, suspended_flag). 170-byte body. "
     "Calls _System_BeginThread with _TThread_ThreadProc + self pointer. "
     "7 callers in cossacks.exe — each is a distinct TThread descendant "
     "constructor."),
    ("0x0042df68", "_TThread_Destroy",
     "Delphi RTL TThread.Destroy. Terminates the thread, resumes it if "
     "suspended (so it can hit the termination check), closes the "
     "thread handle, frees the optional Synchronize-context (+0x38)."),
    ("0x0042ddf0", "_TThread_ThreadProc",
     "Universal Delphi thread procedure registered with CreateThread "
     "for every TThread instance. Invokes instance.Execute via "
     "vtable[+4]; on return, marks +0x10 = 1 (terminated) and frees "
     "self if FreeOnTerminate is set."),

    # 7 thread classes (Delphi TThread descendants).
    ("0x005bb228", "_TPathDataWorkerThread_Create",
     "TPathDataWorkerThread constructor (class @ LAB_005b4c94). Worker "
     "thread for async pathfinding. Owns a TQueue at self.+0x40, sleeps "
     "10ms when idle (self.+0x48 = 10), low priority (1=LOWEST), "
     "FreeOnTerminate=0 (managed by pool). Pool spawns N — see "
     "_TPathDataThreadPool_Create."),
    ("0x005b4fdc", "_TPathDataThreadPool_Create",
     "Constructor for the pool owning all _TPathDataWorkerThread "
     "instances. Sets up: 2x TQueues (+0x14, +0x18), 2x processors "
     "(+0x0c, +0x10), TopologyEx manager (+0x74). Single caller: "
     "FUN_00736a88 (PathfindingManager init from script startup)."),
    ("0x007058d0", "_TDWSScriptEvalThread_Create",
     "Constructor for the DWS script-evaluator thread (class @ "
     "LAB_007058a0). DWS-native EvaluateCodeThread invokes this. Used "
     "when scripts want to run heavy DWS expression in background. "
     "FreeOnTerminate=1."),
    ("0x00771524", "_TGUIWorkerThread_Create",
     "Constructor for a GUI-area worker thread (class @ "
     "PTR_FUN_0076b6f0). Stored at owner.+0x3a8 (lazy-init). High "
     "priority (4=HIGHEST). One per owner."),
    ("0x007910c0", "_TPlayerWorkerThread_Create",
     "Constructor for a per-player worker thread (class @ "
     "PTR_FUN_00789b38). Stored at owner.+0xa8 (lazy-init). High "
     "priority (4=HIGHEST). Likely backs per-player AI / network "
     "processing."),
    ("0x005acc04", "_TConnectionWorkerThread_Create",
     "Constructor for a network connection worker (class @ "
     "PTR_FUN_005aa4b4). Created when owner.+0x58 == 1 (server-side). "
     "Stored at owner.+0x6c. One per connection."),
    ("0x005b2240", "_THeartbeatThread_Create",
     "Constructor for a periodic timer/heartbeat thread. Configured by "
     "FUN_005b2d80 with +0x6c = 1000 (poll interval ms), +0x70 = "
     "callback. Used for server keep-alive / connection liveness."),
    ("0x005acc64", "_TServerWorkerThread_Create",
     "Constructor for a server worker thread base. Sets up a critical "
     "section (+0x4c), priority HIGHEST. Has its own work queue. "
     "FreeOnTerminate=1."),

    # === Phase 13: Top-N anonymous by callers (RTL + collection patterns) ===
    # Each of these appears in 100-770 call sites. Naming yields the biggest
    # visual-cleanup-per-effort ratio of this session.
    ("0x004048ec", "_TObject_AfterConstructionFrame",
     "Delphi RTL constructor-prologue SEH frame. If param_2 (init-instance "
     "flag) >= 0, calls vtable[-0xc] = AfterConstruction. 770+ callers (every "
     "TObject-descendant constructor)."),
    ("0x004056c0", "_System_LStrLen",
     "Delphi RTL System.Length(AnsiString): returns *(s-4), 0 if nil. 382+ callers."),
    ("0x00425ddc", "_Collection_Count",
     "Generic count getter for a TList-like collection-owner: returns "
     "*(int*)(*(obj+8)+8). Pattern: obj has items-collection at +8, count at "
     "+8 of that. 379+ callers — CountOf*/CountGroup* delegate here."),
    ("0x0089df30", "_Collection_GetItem",
     "Generic Items[i] for the same collection: returns (*(obj+8))[idx]. "
     "333+ callers — *ByIndex DWS functions delegate here."),
    ("0x0089dd90", "_Collection_Add",
     "Generic Add: grows capacity if needed (via FUN_0089e0c8), appends value, "
     "increments count, returns old count (insertion index). Collection layout: "
     "+8 items, +0xc count, +0x10 capacity, +0x14 grow_amount."),
    ("0x0089dd0c", "_Collection_Create",
     "Generic constructor for the same collection: +0x18 = 1, +0x14 "
     "grow_amount = 16, FUN_0089d73c inits storage."),
    ("0x00404d54", "_System_AssertNotNull",
     "Delphi RTL: if param == 0, raises exception 0xd8 (object reference is "
     "nil); else dispatches via DAT_008fd014. 185+ callers."),
    ("0x004058c0", "_PChar_NullToEmpty",
     "Returns param if non-null, else &DAT_004058c5 (static empty string). "
     "Used by API wrappers (LoadLibrary, GetProcAddress, OpenURL) to avoid "
     "passing NULL to WinAPI expecting PChar."),
    ("0x00405498", "_System_IntfCopy",
     "Delphi RTL interface-assignment with refcount: LOCK-prefixed atomic "
     "refcount inc on src, atomic swap into dest, LOCK-dec + Free old dest "
     "if zero. 173+ callers — every interface field assignment."),
    ("0x004a2504", "_Vector_Subtract3",
     "3D vector subtraction: dst[i] = a[i] - b[i] for i=0..2. 174+ callers."),
    ("0x004a6a5c", "_System_RoundFloatToInt",
     "Returns (int)ROUND(float) — Delphi RTL ROUND intrinsic (banker's). "
     "159+ callers."),
    ("0x004a2144", "_Vector_Init3Reversed",
     "Initialise 3D vector from 3 floats passed in REVERSE order on stack "
     "(Delphi convention): dst[0]=p6, dst[1]=p5, dst[2]=p4. 154+ callers."),
    ("0x00406b7c", "_Collection_HighIndex",
     "Returns Count-1 for a collection (Delphi High(Items)). Wraps "
     "FUN_00406b74 and subtracts 1. 151+ callers."),
    ("0x008959b0", "_ParserCollection_Count",
     "Like _Collection_Count but for the Parser-class collection: items at "
     "obj.+0xc, count at +0xc of that. Used by all ParserGet*Count/index."),
    ("0x00895d5c", "_ParserCollection_GetItem",
     "Like _Collection_GetItem but for the Parser collection: items at "
     "obj.+0xc. Used by ParserGet*ByIndex."),
    ("0x004c9d70", "_TGameObject_GetChildByIndex",
     "Returns child GameObject at index i: if go.+0x60 (children-list) is "
     "non-null, delegates to _Collection_GetItem. 114+ callers — TGameObject "
     "hierarchy traversal."),
    ("0x004c9d90", "_TGameObject_GetChildCount",
     "Returns child count of TGameObject: if go.+0x60 is non-null, returns "
     "its count (+0xc); else 0. 114+ callers."),

    # === Phase 13b: more top-N anonymous (second pass through top-50) ===
    ("0x00405b48", "_System_WStrClr",
     "Delphi RTL WideString clear: if *param != NULL, SysFreeString it and "
     "set *param = NULL. WideString refcount management via COM BSTR. "
     "130+ callers."),
    ("0x008990a4", "_Collection_GetItemBounded",
     "Bounds-checked Items[i] for a _Collection-like object: if 0 <= idx < "
     "count, returns items[idx]; else returns 0. 125+ callers."),
    ("0x0040570c", "_System_LStrConcat",
     "Delphi RTL AnsiString concatenation with refcount management. Handles "
     "alias-aware merge of param_2 + param_3 into *param_1 (4 cases: src1=nil, "
     "src2=nil, src1==dst, src2==dst, all-distinct). 121+ callers."),
    ("0x004a368c", "_Vector_Scale3",
     "3D vector scale: dst[i] = src[i] * scalar. 124+ callers."),
    ("0x004a2338", "_Vector_Add3",
     "3D vector addition: dst[i] = a[i] + b[i]. 119+ callers."),
    ("0x00405920", "_System_LStrSubStr",
     "Delphi RTL AnsiString System.Copy(s, start, len). Boundary-checked "
     "substring copy with refcount. 101+ callers (DWS SubStr delegates here)."),
    ("0x00403104", "_System_MoveMem",
     "Delphi RTL System.Move (memcpy with direction detection): copies "
     "param_3 bytes from param_1 to param_2. Handles overlapping src/dst by "
     "iterating backward when needed. Confirmed: DWS MoveMem wraps this."),
    ("0x00402e7c", "_System_AllocMem",
     "Delphi RTL System.GetMem allocator: calls PTR_FUN_008f2044 (FastMM "
     "allocator hook); raises OutOfMemory via FUN_00403064(1) on NULL. "
     "Confirmed: DWS GetMem wraps this. 91+ callers."),
    ("0x004039ec", "_System_FillMem",
     "Delphi RTL System.FillChar: writes byte param_3 to param_2 bytes "
     "starting at param_1. Uses 4-byte dword writes then byte-tail. "
     "Confirmed: DWS FillMem wraps this. 94+ callers."),
    ("0x00402eac", "_System_FreeMem",
     "Delphi RTL System.FreeMem: calls PTR_FUN_008f2048 (FastMM free hook); "
     "raises InvalidPointer via FUN_00403064(2) on non-zero result. "
     "Confirmed: DWS FreeMem wraps this. 92+ callers."),
    ("0x004a2188", "_Vector_Init3Reversed_Alt",
     "Identical body to _Vector_Init3Reversed (0x004a2144) — duplicate "
     "function not merged by linker. dst[0]=p6, dst[1]=p5, dst[2]=p4. "
     "95+ callers prefer this address."),
    ("0x004a21e8", "_Vector_Init4Reversed",
     "Initialise 4D vector dst from 4 floats passed in REVERSE order: "
     "dst[0]=p7, dst[1]=p6, dst[2]=p5, dst[3]=p4. Used for RGBA colours, "
     "4-component uniforms. 91+ callers."),

    # === Phase 13c: extending the collection/string/vector helpers cluster ===
    ("0x0089909c", "_CollectionB_Count",
     "Count for a sibling collection class with items-container at obj.+4 "
     "(vs +8 in _Collection_Count). Returns *(*(obj+4)+0xc). Used by Parser "
     "and similar wrappers."),
    ("0x0089e0c8", "_Collection_SetCapacity",
     "Resize the items buffer of a _Collection: realloc to N*4 bytes, "
     "update +0x10 capacity, truncate +0xc count if it exceeded N. Called "
     "from _Collection_Add when count == capacity to grow."),
    ("0x0089df38", "_Collection_IndexOf",
     "Linear search through a _Collection's items: iterate (*(obj+8)) "
     "comparing each to param_2. Returns 0-based index or -1. 90+ callers."),
    ("0x004054c4", "_System_LStrAlloc",
     "Delphi RTL internal AnsiString allocator: allocates header+data, "
     "sets refcount=1, length=param_1, writes terminating NUL, returns ptr "
     "past the 8-byte header (where the AnsiString user-visible data starts)."),
    ("0x0040bddc", "_System_LStrCmpI",
     "Case-INSENSITIVE AnsiString compare: iterates min(len1,len2) bytes "
     "case-folding ASCII a-z to A-Z (subtract 0x20). Returns 0 if equal, "
     "non-zero diff if not. Used internally by _System_LStrEqu and a few "
     "domain callers (e.g., resource name lookup)."),
    ("0x004a21a0", "_Vector_Copy3",
     "3D vector copy: dst[i] = src[i] for i=0..2. 43+ callers."),
    ("0x00890d28", "_TTransform_CopyPositionTo",
     "Copy position vector from a TTransform (+0x1c..+0x24) to an output "
     "3-vector via _Vector_Copy3. 95+ callers — every place a transform's "
     "world position needs to be extracted."),
    ("0x0089d73c", "_Collection_BaseInit",
     "Base-class init helper for _Collection (and siblings). Sets up SEH "
     "finally frame, calls _TObject_AfterConstructionFrame if needed. "
     "Wraps the parent-class constructor for the _Collection hierarchy."),

    # === Delphi RTL System.Random (the classical 32-bit LCG) ===
    # IMPORTANT: this mutates DAT_008f2008 (System.RandSeed),
    # NOT DAT_009048d4 (which is the SetRandomKey/RandomExt 64-bit seed).
    # So `Random()` and `RandomExt()` are on independent streams — see
    # findings/rng_implementation.md for the corrected picture.
    ("0x00403a28", "_System_Random",
     "Delphi RTL System._Random: 32-bit LCG that mutates the global "
     "RandSeed (DAT_008f2008) via 'seed := seed * 0x8088405 + 1'. "
     "Returns the new seed in EAX, which `Random()` interprets as float. "
     "This is INDEPENDENT of the 64-bit RandomKey seed used by SetRandomKey "
     "and RandomExt (DAT_009048d4/d8)."),

    # === Phase 14: replay storage investigation (Session topic 5) ===
    ("0x007145d4", "_Replay_AtomicSaveToFile",
     "Atomic save of the entire in-RAM replay buffer to a file. Only "
     "caller: UserProfileSaveReplay. Suspends UI + PathDataThread pool "
     "before dump (to avoid mid-write races), creates a file-writer "
     "object via FUN_004c32fc, delegates the actual buffer copy to "
     "FUN_00714660, frees writer, resumes UI+threads."),

    # === Phase 14b: desync investigation helpers (referenced from systems/desync_sources.md) ===
    # No new naming — existing names cover what's needed. Document references
    # in finding doc only.

    # === Phase 15: Terrain / water rendering (water_edge plugin investigation) ===
    # Found while answering "can we put the engine's water on a custom GL quad
    # beyond the map edge". Key conclusion: engine water is a PLANAR REFLECTION
    # surface (render-to-texture + projective texgen), not a tiling texture.
    # See findings/systems/water_rendering.md.
    ("0x004c06c0", "EnsureTextureUploaded",
     "Lazy GL texture upload for a TGLTexture-like object. If handle "
     "(param_1[2], i.e. +8) is 0 and a GL context exists, calls the "
     "vtable creator (*param_1+4) to allocate the GL texture id, stores "
     "it at +8, caches the context at +4, and registers the texture in "
     "the active context's live-texture list (FUN_00424ba4). 38 callers — "
     "the engine's universal 'make sure this texture exists on the GPU' "
     "helper, called right before a raw glBindTexture(). GL id lives at "
     "texObj+8."),
    ("0x0081e438", "RenderTerrainAndWaterPass",
     "Top-level terrain+water render pass (called via vtable; 25 callees). "
     "When water reflection is enabled: sets up the reflection texture "
     "(SetupWaterReflectionTexture), renders the terrain mesh "
     "(RenderTerrainMesh) into it, copies the framebuffer into the "
     "reflection target (glBindTexture+glCopyTexSubImage2D, +0xa4), then "
     "the water surface itself is drawn through the deferred queue "
     "FUN_0088f318 using the water mesh at +0xb0. Reflection plane uses "
     "glTexGen projective texturing — there is NO static water bitmap."),
    ("0x0081c04c", "SetupWaterReflectionTexture",
     "Allocates + configures the planar-reflection texture object for the "
     "water surface (stored at renderMgr+0xa4; second optional target at "
     "+0xa8). Binds via EnsureTextureUploaded, sizes it with glTexImage2D, "
     "sets wrap/filter, and installs glTexGeni eye-linear texgen so the "
     "reflected scene projects onto the water plane. Gated by dirty flag "
     "+0x18c. Called from RenderTerrainAndWaterPass."),
    ("0x0081d88c", "RenderTerrainMesh",
     "Main terrain mesh renderer (2895 bytes, 34 callees). Only caller: "
     "RenderTerrainAndWaterPass, invoked after shadow/reflection setup as "
     "the primary scene-geometry draw. Walks the terrain tile grid and "
     "emits the textured landscape geometry."),
    ("0x00553610", "DrawSceneObjectModel",
     "Per-object scene model draw dispatch. Branches on object type at "
     "+0x3b (type 3 => glPushMatrix + special transform path), sets up "
     "the model transform (FUN_00553344/FUN_00553484), and replays the "
     "object's display list via glCallList (or vtable draw +0x4c/+0x90). "
     "Caller: FUN_0055385c. NOTE: this is the GENERIC object renderer, "
     "NOT water — an earlier water_edge marker mistakenly hooked it."),
    ("0x00811f68", "GetWaterFieldHeightAtCell",
     "Computes the water-surface height at a topology cell by walking the "
     "water-field list (submanager+0x5c -> +0x24) and taking the max "
     "field offsetY that covers the cell. Caller: RayCastWater. Height "
     "query only — does not render."),
]


def main():
    program = currentProgram
    fm = program.getFunctionManager()
    listing = program.getListing()
    af = program.getAddressFactory().getDefaultAddressSpace()

    named = 0
    not_found = 0
    already_named = 0
    failed = []

    for addr_hex, new_name, comment in NAMES:
        try:
            addr = af.getAddress(long(addr_hex, 16))
        except:
            addr = af.getAddress(int(addr_hex, 16))
        func = fm.getFunctionAt(addr)
        if func is None:
            not_found += 1
            print("  NOT FOUND: {} (expected {})".format(addr_hex, new_name))
            continue
        cur = func.getName()
        if cur == new_name:
            already_named += 1
            continue
        try:
            func.setName(new_name, SourceType.USER_DEFINED)
            if comment:
                from ghidra.program.model.listing import CodeUnit as CU
                cu = listing.getCodeUnitAt(addr)
                if cu is not None:
                    # Replace any prior anonymous-named comment with the fresh one
                    listing.setComment(addr, CU.PLATE_COMMENT,
                                       "anonymous-named: " + comment)
            named += 1
            print("  Renamed {} ({} -> {})".format(addr_hex, cur, new_name))
        except Exception as e:
            failed.append((addr_hex, new_name, str(e)))

    print("=" * 60)
    print("Renamed:        {}".format(named))
    print("Already named:  {}".format(already_named))
    print("Not found:      {}".format(not_found))
    print("Failed:         {}".format(len(failed)))
    if failed:
        print()
        for a, n, e in failed:
            print("  FAIL {} -> {} :: {}".format(a, n, e))


main()
