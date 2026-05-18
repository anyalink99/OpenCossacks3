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
