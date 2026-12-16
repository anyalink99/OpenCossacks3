# -*- coding: utf-8 -*-
# Define and apply known struct layouts to Ghidra's type system.
#
# Strategy: only define structs we actually understand at the field level.
# Tiny partial structs are fine — Ghidra will treat fields beyond our
# declared size as if they were undefined (which they are, to us).
#
# Re-runnable. Adds DataTypes to /Cossacks category in DataTypeManager.
#
# @category Cossacks
# @runtime Jython

from ghidra.program.model.data import (
    CategoryPath,
    StructureDataType,
    IntegerDataType,
)
from ghidra.program.model.symbol import SourceType


def get_or_create_struct(dtm, category, name, size_bytes):
    """Get existing struct or create a new one of given size."""
    cat = dtm.createCategory(CategoryPath(category))
    existing = cat.getDataType(name)
    if existing is not None:
        # If size matches, reuse; else delete and recreate
        if existing.getLength() == size_bytes:
            return existing
        dtm.remove(existing, None)
    s = StructureDataType(CategoryPath(category), name, size_bytes)
    cat.addDataType(s, None)
    return cat.getDataType(name)


def add_field(struct, offset, dt, name):
    """Place a field at the given offset, replacing any existing one."""
    try:
        struct.replaceAtOffset(offset, dt, dt.getLength(), name, "")
    except:
        # If replaceAtOffset is not available (older API), use insertAtOffset
        try:
            struct.insertAtOffset(offset, dt, dt.getLength(), name, "")
        except:
            # Last resort: clearAtOffset then insertAtOffset
            try:
                struct.clearAtOffset(offset)
            except:
                pass
            struct.insertAtOffset(offset, dt, dt.getLength(), name, "")


def main():
    program = currentProgram
    dtm = program.getDataTypeManager()

    # === MapGenState: struct holding the map-generator 64-bit seed ===
    # Size: at least 32 bytes (we know +0x18 + 4 = 0x1c + 4 = 0x20 used).
    # Extend a bit for safety.
    mapgen = get_or_create_struct(dtm, "/Cossacks", "MapGenState", 0x40)
    add_field(mapgen, 0x18, IntegerDataType(), "seed_lo")
    add_field(mapgen, 0x1c, IntegerDataType(), "seed_hi")
    print("Defined MapGenState (size 0x40):")
    print("  +0x18  int   seed_lo")
    print("  +0x1c  int   seed_hi")

    # === GlobalMapGenState: similar but seed at +0x108 ===
    gmapgen = get_or_create_struct(dtm, "/Cossacks", "GlobalMapGenState", 0x120)
    add_field(gmapgen, 0x108, IntegerDataType(), "seed_lo")
    add_field(gmapgen, 0x10c, IntegerDataType(), "seed_hi")
    print()
    print("Defined GlobalMapGenState (size 0x120):")
    print("  +0x108 int   seed_lo")
    print("  +0x10c int   seed_hi")

    # === TStateMachine: per-entity FSM object ===
    # Fields confirmed from state/machine.c reads:
    #   +0x08 — current state ptr (next deref +0x08 = state name PChar)
    #   +0x10 — taghandle (execution context, set/cleared by ExecuteState)
    #   +0x18 — variables collection ptr (passed to Variable Get/Set funcs)
    # Size: at least 0x20; padded to 0x40 for safety.
    from ghidra.program.model.data import PointerDataType, CharDataType, ByteDataType, FloatDataType, BooleanDataType
    tsm = get_or_create_struct(dtm, "/Cossacks", "TStateMachine", 0x40)
    add_field(tsm, 0x08, PointerDataType(), "current_state")
    add_field(tsm, 0x10, IntegerDataType(), "taghandle")
    add_field(tsm, 0x18, PointerDataType(), "variables")
    add_field(tsm, 0x20, PointerDataType(CharDataType()), "owner_name")
    add_field(tsm, 0x24, IntegerDataType(), "current_state_index")
    print()
    print("Defined TStateMachine (size 0x40):")
    print("  +0x08 ptr   current_state")
    print("  +0x10 int   taghandle")
    print("  +0x18 ptr   variables")
    print("  +0x20 PChar owner_name (for IndexOfState error logs)")
    print("  +0x24 int   current_state_index (cached for lookup short-circuit)")

    # === TList: Delphi TList container ===
    tlist = get_or_create_struct(dtm, "/Cossacks", "TList", 0x10)
    add_field(tlist, 0x04, PointerDataType(PointerDataType()), "items")
    add_field(tlist, 0x08, IntegerDataType(), "count")
    add_field(tlist, 0x0c, IntegerDataType(), "capacity")
    print()
    print("Defined TList (size 0x10):")
    print("  +0x04 ptr*  items")
    print("  +0x08 int   count")
    print("  +0x0c int   capacity")

    # === TCollection_Internal — custom TList-like container ===
    # Custom container internal to cossacks.exe (not Delphi's TList). Layout
    # inferred from _Collection_Create/_Add/_GetItem/_SetCapacity/_IndexOf.
    # Used by dozens of wrapper classes (Parser, Sound, etc.).
    # Differences from Delphi TList: items at +0x08 (not +0x04), count at +0x0c
    # (not +0x08), capacity at +0x10, grow_amount at +0x14.
    tcoll = get_or_create_struct(dtm, "/Cossacks", "TCollection_Internal", 0x20)
    add_field(tcoll, 0x08, PointerDataType(PointerDataType()), "items")
    add_field(tcoll, 0x0c, IntegerDataType(), "count")
    add_field(tcoll, 0x10, IntegerDataType(), "capacity")
    add_field(tcoll, 0x14, IntegerDataType(), "grow_amount")
    add_field(tcoll, 0x18, ByteDataType(), "init_flag")
    print()
    print("Defined TCollection_Internal (size 0x20):")
    print("  +0x08 ptr*  items  (allocated buffer of length capacity*4)")
    print("  +0x0c int   count")
    print("  +0x10 int   capacity")
    print("  +0x14 int   grow_amount  (default 16, used by _SetCapacity)")
    print("  +0x18 byte  init_flag")

    # === TTransform: position/rotation/scale sub-struct ===
    # Used by TGameObject.+0x44 → TTransform
    # Position fields confirmed from GetGameObjectPositionX/Y/Z.
    from ghidra.program.model.data import FloatDataType
    ttrans = get_or_create_struct(dtm, "/Cossacks", "TTransform", 0x40)
    add_field(ttrans, 0x1c, FloatDataType(), "position_x")
    add_field(ttrans, 0x20, FloatDataType(), "position_y")
    add_field(ttrans, 0x24, FloatDataType(), "position_z")
    print()
    print("Defined TTransform (size 0x40):")
    print("  +0x1c float position_x")
    print("  +0x20 float position_y")
    print("  +0x24 float position_z")

    # === TGameObject: partial struct ===
    # Fields confirmed from Get*ByHandle decompilations:
    #   +0x44   ptr  → TTransform
    #   +0x64   byte   visible
    #   +0xa8   int    player_handle (or owning player handle)
    #   +0xac   ptr  → group_struct (TGroup-related)
    #   +0xc8   ptr  → sync_wrapper (+0x28 → inner → +0x10 = SM handle)
    #   +0x150  byte   picked (selected by user)
    #   +0x174  int    unique_id
    #   +0x188  int    states_tag
    tgo = get_or_create_struct(dtm, "/Cossacks", "TGameObject", 0x200)
    ttrans_dt = dtm.getDataType("/Cossacks/TTransform")
    add_field(tgo, 0x44, PointerDataType(ttrans_dt) if ttrans_dt else PointerDataType(), "transform")
    add_field(tgo, 0x60, PointerDataType(), "children_list")
    add_field(tgo, 0x64, BooleanDataType() if False else IntegerDataType(), "visible_byte")
    add_field(tgo, 0xa8, IntegerDataType(), "player_handle")
    add_field(tgo, 0xac, PointerDataType(), "group_struct")
    add_field(tgo, 0x98, PointerDataType(), "collision_data")
    add_field(tgo, 0xa0, ByteDataType(), "collision_radius_uses_vector")
    add_field(tgo, 0xb4, IntegerDataType(), "state_collision_object_handle")
    add_field(tgo, 0xc8, PointerDataType(), "sync_wrapper")
    add_field(tgo, 0x148, IntegerDataType(), "leftover_delta_lo")
    add_field(tgo, 0x14c, IntegerDataType(), "leftover_delta_hi")
    add_field(tgo, 0x150, IntegerDataType(), "picked_byte")
    add_field(tgo, 0x174, IntegerDataType(), "unique_id")
    add_field(tgo, 0x188, IntegerDataType(), "states_tag")
    add_field(tgo, 0x19c, ByteDataType(), "collision_inertia")
    print()
    print("Defined TGameObject (size 0x200):")
    print("  +0x44  TTransform*  transform")
    print("  +0x64  byte         visible")
    print("  +0xa8  int          player_handle")
    print("  +0xac  ptr          group_struct")
    print("  +0xc8  ptr          sync_wrapper")
    print("  +0x150 byte         picked")
    print("  +0x174 int          unique_id")
    print("  +0x188 int          states_tag")

    # === TStream (used by RecordManager primitives) ===
    from ghidra.program.model.data import ByteDataType, CharDataType
    tstream = get_or_create_struct(dtm, "/Cossacks", "TStream", 0x20)
    add_field(tstream, 0x08, PointerDataType(), "buffer")
    add_field(tstream, 0x0c, IntegerDataType(), "position")
    add_field(tstream, 0x14, ByteDataType(), "bit_accumulator")
    add_field(tstream, 0x15, ByteDataType(), "bit_mask")
    print()
    print("Defined TStream (size 0x20):")
    print("  +0x08 ptr  buffer")
    print("  +0x0c int  position")
    print("  +0x14 byte bit_accumulator")
    print("  +0x15 byte bit_mask")

    # === TPlayer: partial struct ===
    # From Get*Player*ByHandle decompilations + GetCurrentPlayerName:
    #   +0x08  ptr  → race info (+0x10 = race name PChar)
    #   +0x0c  PChar  player name
    #   +0x1c  byte   control_mode (index into locale string table)
    #   +0x24  ptr  → variables collection (TVarsCollection)
    tplayer = get_or_create_struct(dtm, "/Cossacks", "TPlayer", 0x100)
    tsm_dt = dtm.getDataType("/Cossacks/TStateMachine")
    add_field(tplayer, 0x08, PointerDataType(), "race_info")
    add_field(tplayer, 0x0c, PointerDataType(CharDataType()), "name")
    add_field(tplayer, 0x1c, ByteDataType(), "control_mode")
    add_field(tplayer, 0x24, PointerDataType(tsm_dt) if tsm_dt else PointerDataType(), "state_machine")
    add_field(tplayer, 0x7c, ByteDataType(), "static_flag")
    print()
    print("Defined TPlayer (size 0x100):")
    print("  +0x08 ptr               race_info (+0x10 = race name)")
    print("  +0x0c PChar             name")
    print("  +0x1c byte              control_mode")
    print("  +0x24 TStateMachine*    state_machine  (was: 'variables' — see RecordCustomBeginTagObject)")
    print("  +0x7c byte              static_flag")

    # === TGroup (squad): partial ===
    # All fields confirmed from Group*ByHandle / GetGroup*ByHandle.
    # Resolved via ResolveTaggedHandle (tagged-handle subsystem).
    tgroup = get_or_create_struct(dtm, "/Cossacks", "TGroup", 0x180)
    add_field(tgroup, 0x0c, PointerDataType(CharDataType()), "name")
    add_field(tgroup, 0x18, PointerDataType(tsm_dt) if tsm_dt else PointerDataType(), "state_machine")
    add_field(tgroup, 0x64, FloatDataType(), "position_x")
    add_field(tgroup, 0x68, FloatDataType(), "position_y")
    add_field(tgroup, 0x6c, FloatDataType(), "position_z")
    add_field(tgroup, 0x9c, FloatDataType(), "angle")
    add_field(tgroup, 0x164, IntegerDataType(), "flagman_handle")
    print()
    print("Defined TGroup (size 0x180):")
    print("  +0x0c  PChar             name")
    print("  +0x18  TStateMachine*    state_machine")
    print("  +0x64  float             position_x")
    print("  +0x68  float             position_y")
    print("  +0x6c  float             position_z")
    print("  +0x9c  float             angle")
    print("  +0x164 int               flagman_handle")

    # === TBehaviour: partial ===
    # Resolved via _ResolveBehaviourHandle (FUN_006d87ec).
    # Properties via virtual class methods (vtable[+0x54/+0x58]).
    tbeh = get_or_create_struct(dtm, "/Cossacks", "TBehaviour", 0x40)
    add_field(tbeh, 0x00, PointerDataType(), "class_ref")
    add_field(tbeh, 0x08, PointerDataType(CharDataType()), "key")
    print()
    print("Defined TBehaviour (size 0x40):")
    print("  +0x00  ptr    class_ref (vtbl: +0x54=GetIntProperty, +0x58=GetFloatProperty)")
    print("  +0x08  PChar  key")

    # === TCadencer: partial ===
    # Per-frame tick controller. Lives at DMScriptRoot.+0x4c.+0x70.
    # Confirmed from _TCadencer_Progress, _TCadencer_GetCurrentDelta,
    # _TCadencer_QueryFreshTime decompilations.
    tcad = get_or_create_struct(dtm, "/Cossacks", "TCadencer", 0x180)
    add_field(tcad, 0x1c, ByteDataType(), "skip_listener_flag_byte")
    add_field(tcad, 0x30, PointerDataType(), "listeners_list")
    add_field(tcad, 0x34, PointerDataType(), "error_handler")
    add_field(tcad, 0x38, IntegerDataType(), "time_multiplier_lo")
    add_field(tcad, 0x3c, IntegerDataType(), "time_multiplier_hi")
    add_field(tcad, 0x40, ByteDataType(), "enabled_flag")
    add_field(tcad, 0x44, IntegerDataType(), "sleep_length_ms")
    add_field(tcad, 0x48, ByteDataType(), "mode_byte")
    add_field(tcad, 0x50, IntegerDataType(), "current_time_lo")
    add_field(tcad, 0x54, IntegerDataType(), "current_time_hi")
    add_field(tcad, 0x60, IntegerDataType(), "max_step_lo")
    add_field(tcad, 0x70, IntegerDataType(), "fixed_substep_lo")
    add_field(tcad, 0x90, IntegerDataType(), "reentry_depth")
    add_field(tcad, 0x98, ByteDataType(), "fixed_step_mode_flag")
    add_field(tcad, 0xa0, IntegerDataType(), "tick_counter_lo")
    add_field(tcad, 0xa4, IntegerDataType(), "tick_counter_hi")
    add_field(tcad, 0xa8, IntegerDataType(), "last_step_time_lo")
    add_field(tcad, 0xc0, IntegerDataType(), "current_dt_lo")
    add_field(tcad, 0xc4, IntegerDataType(), "current_dt_hi")
    add_field(tcad, 0xc8, IntegerDataType(), "accumulated_time_lo")
    add_field(tcad, 0xcc, IntegerDataType(), "accumulated_time_hi")
    add_field(tcad, 0xd0, IntegerDataType(), "fixed_n_substeps")
    print()
    print("Defined TCadencer (size 0x180):")
    print("  +0x30  ptr   listeners_list (TList; vtable[+0x30] called per substep)")
    print("  +0x38  dbl   time_multiplier")
    print("  +0x44  int   sleep_length_ms (between frames)")
    print("  +0x48  byte  mode_byte (1 = fixed-step on +0x70)")
    print("  +0x60  dbl   max_step (clamp on dt; anti-spiral)")
    print("  +0x70  dbl   fixed_substep (when mode_byte=1)")
    print("  +0x90  int   reentry_depth (re-entry guard)")
    print("  +0xa0  i64   tick_counter")
    print("  +0xc0  dbl   current_dt (THE deltaTime passed to per-unit Progress)")
    print("  +0xc8  dbl   accumulated_time (game seconds since start)")
    print("  +0xd0  int   fixed_n_substeps (if >0, dt = (1/N) * default_step)")

    # === TTopology: partial ===
    # Pathfinding zone-graph + bypass map. Resolved via
    # *(*(*(root + 0x4c) + 0x5c) + 4) + 0x60.
    # Confirmed from: _Topology_Build, _Topology_UpdateRect,
    # _Topology_FindPathAroundCollision, _Topology_GetCellZoneIndex.
    ttopo = get_or_create_struct(dtm, "/Cossacks", "TTopology", 0x80)
    add_field(ttopo, 0x04, IntegerDataType(), "width_in_zones")
    add_field(ttopo, 0x08, IntegerDataType(), "height_in_zones")
    add_field(ttopo, 0x0c, IntegerDataType(), "zone_size_tiles")
    add_field(ttopo, 0x10, IntegerDataType(), "max_zone_size")
    add_field(ttopo, 0x14, PointerDataType(), "world")
    add_field(ttopo, 0x18, IntegerDataType(), "query_context")
    add_field(ttopo, 0x1c, IntegerDataType(), "saved_context")
    add_field(ttopo, 0x2c, IntegerDataType(), "buffer_size")
    add_field(ttopo, 0x30, IntegerDataType(), "connection_radius")
    add_field(ttopo, 0x34, IntegerDataType(), "path_iteration_counter")
    add_field(ttopo, 0x38, PointerDataType(), "dynamic_obstacles_list")
    add_field(ttopo, 0x4c, PointerDataType(), "zones_list")
    add_field(ttopo, 0x50, PointerDataType(), "bypass_map_rows")
    print()
    print("Defined TTopology (size 0x80):")
    print("  +0x04 int      width_in_zones")
    print("  +0x08 int      height_in_zones")
    print("  +0x0c int      zone_size_tiles")
    print("  +0x10 int      max_zone_size")
    print("  +0x14 ptr      world (TWorldGrid; carries walkability cmp_mode at +0x28, cmp_val at +0x14)")
    print("  +0x2c int      buffer_size")
    print("  +0x30 int      connection_radius")
    print("  +0x34 int      path_iteration_counter (bumped per pathfind)")
    print("  +0x38 ptr      dynamic_obstacles_list (TList; TopologyAddPathGameObject appends here)")
    print("  +0x4c ptr      zones_list (TList of TZone)")
    print("  +0x50 ptr      bypass_map_rows (2D array; [i][j] -> (zone_idx, path_idx) pair)")

    # === TAIRegion: partial ===
    # Resolved via ValidateAIRegionHandle.
    taireg = get_or_create_struct(dtm, "/Cossacks", "TAIRegion", 0x80)
    add_field(taireg, 0x0c, PointerDataType(CharDataType()), "name")
    add_field(taireg, 0x10, ByteDataType(), "enabled")
    add_field(taireg, 0x14, FloatDataType(), "extends_minx")
    add_field(taireg, 0x18, FloatDataType(), "extends_miny")
    add_field(taireg, 0x1c, FloatDataType(), "extends_maxx")
    add_field(taireg, 0x20, FloatDataType(), "extends_maxy")
    add_field(taireg, 0x48, IntegerDataType(), "interval")
    add_field(taireg, 0x6d, ByteDataType(), "scanmode")
    print()
    print("Defined TAIRegion (size 0x80):")
    print("  +0x0c  PChar  name")
    print("  +0x10  byte   enabled")
    print("  +0x14  float  extends_minx")
    print("  +0x18  float  extends_miny")
    print("  +0x1c  float  extends_maxx")
    print("  +0x20  float  extends_maxy")
    print("  +0x48  int    interval")
    print("  +0x6d  byte   scanmode")

    # === TGameSubManager: primary submanager ===
    # Lives at *(DMScriptRoot + 0x4c). Hottest object in the exe —
    # almost all gameplay code accesses subsystems through it.
    # Full chain map: findings/global_state.md §2.
    trecmgr_ph = get_or_create_struct(dtm, "/Cossacks", "TRecordManager", 0x140)
    add_field(trecmgr_ph, 0x118, PointerDataType(), "write_stream")
    add_field(trecmgr_ph, 0x128, PointerDataType(), "read_stream")
    print()
    print("Defined TRecordManager (size 0x140):")
    print("  +0x118 ptr  write_stream (current network/replay write buffer)")
    print("  +0x128 ptr  read_stream  (current read buffer)")

    tcad_dt = dtm.getDataType("/Cossacks/TCadencer")
    trecmgr_dt = dtm.getDataType("/Cossacks/TRecordManager")
    mapgen_dt = dtm.getDataType("/Cossacks/MapGenState")
    gmapgen_dt = dtm.getDataType("/Cossacks/GlobalMapGenState")
    tsubmgr = get_or_create_struct(dtm, "/Cossacks", "TGameSubManager", 0x200)
    add_field(tsubmgr, 0x58, PointerDataType(), "ui_subsubmgr")
    add_field(tsubmgr, 0x5c, PointerDataType(), "path_pool_holder")
    add_field(tsubmgr, 0x60, PointerDataType(), "players_collection")
    add_field(tsubmgr, 0x6c, PointerDataType(trecmgr_dt) if trecmgr_dt else PointerDataType(), "record_manager")
    add_field(tsubmgr, 0x70, PointerDataType(tcad_dt) if tcad_dt else PointerDataType(), "cadencer")
    add_field(tsubmgr, 0xea, ByteDataType(), "load_needed_flag")
    add_field(tsubmgr, 0xec, PointerDataType(CharDataType()), "load_filename")
    add_field(tsubmgr, 0xf1, ByteDataType(), "generate_needed_flag")
    add_field(tsubmgr, 0x100, IntegerDataType(), "maprequest_width")
    add_field(tsubmgr, 0x104, IntegerDataType(), "maprequest_height")
    add_field(tsubmgr, 0x110, IntegerDataType(), "maprequest_seed_lo")
    add_field(tsubmgr, 0x114, IntegerDataType(), "maprequest_seed_hi")
    add_field(tsubmgr, 0x1a8, PointerDataType(mapgen_dt) if mapgen_dt else PointerDataType(), "mapgen_state")
    add_field(tsubmgr, 0x1b0, PointerDataType(gmapgen_dt) if gmapgen_dt else PointerDataType(), "global_mapgen_state")
    print()
    print("Defined TGameSubManager (size 0x200):")
    print("  +0x58  ptr             ui_subsubmgr (→ +0x34 UIRoot → +0xb0 Sound, +0xcc GUI)")
    print("  +0x5c  ptr             path_pool_holder (→ +4 = PathDataThreadPool → +0x60 TTopology)")
    print("  +0x60  ptr             players_collection")
    print("  +0x6c  TRecordManager* record_manager")
    print("  +0x70  TCadencer*      cadencer")
    print("  +0xea..+0x150          inline MapRequest fields (load_needed, filename, w/h, seed, ...)")
    print("  +0x1a8 MapGenState*    mapgen_state")
    print("  +0x1b0 GlobalMapGenState* global_mapgen_state")

    # === DMScriptRoot: extended struct ===
    # Singleton TdwsUnit 'DMScript'. Root of all global chains.
    # Lazy-initialized via GetDMScriptRoot (0x705944). Stored in DAT_00905134.
    tsubmgr_dt = dtm.getDataType("/Cossacks/TGameSubManager")
    dmsroot = get_or_create_struct(dtm, "/Cossacks", "DMScriptRoot", 0x200)
    add_field(dmsroot, 0x4c, PointerDataType(tsubmgr_dt) if tsubmgr_dt else PointerDataType(), "submanager")
    add_field(dmsroot, 0x50, PointerDataType(), "exec_context")
    add_field(dmsroot, 0xe8, PointerDataType(), "submanager2")
    print()
    print("Defined DMScriptRoot (size 0x200):")
    print("  +0x4c  TGameSubManager*  submanager (main — see TGameSubManager above)")
    print("  +0x50  ptr               exec_context (+0x10 = current target)")
    print("  +0xe8  ptr               submanager2 (secondary; visual effects branch)")

    # === Vtable structs ===
    # Define vtable layouts as structs of function pointers. After this,
    # `(**(code **)(*go + 0x30))()` should decompile to `go->vtable->Progress()`
    # provided we apply the vtable type to TGameObject.+0x0 (the vtable ptr).
    #
    # Slots we know are populated; gaps are intentional (Delphi VMT has many
    # standard slots we haven't yet enumerated). Sizes chosen to cover known
    # max-offset slot + headroom.
    tgo_vmt = get_or_create_struct(dtm, "/Cossacks", "TGameObject_VTable", 0x100)
    add_field(tgo_vmt, 0x04, PointerDataType(), "Destroy")
    add_field(tgo_vmt, 0x30, PointerDataType(), "Progress")
    add_field(tgo_vmt, 0xa4, PointerDataType(), "AfterPositionChanged")
    add_field(tgo_vmt, 0xa8, PointerDataType(), "BeforePositionChanged")
    print()
    print("Defined TGameObject_VTable (size 0x100):")
    print("  +0x04 fnptr  Destroy           (Delphi standard)")
    print("  +0x30 fnptr  Progress          (called per-tick with dt_struct)")
    print("  +0xa4 fnptr  AfterPositionChanged  (hook called by SetPosition)")
    print("  +0xa8 fnptr  BeforePositionChanged (hook called by SetPosition)")

    tbeh_vmt = get_or_create_struct(dtm, "/Cossacks", "TBehaviour_VTable", 0x80)
    add_field(tbeh_vmt, 0x54, PointerDataType(), "GetIntProperty")
    add_field(tbeh_vmt, 0x58, PointerDataType(), "GetFloatProperty")
    print()
    print("Defined TBehaviour_VTable (size 0x80):")
    print("  +0x54 fnptr  GetIntProperty(self, name: PChar): Integer")
    print("  +0x58 fnptr  GetFloatProperty(self, name: PChar): Float")

    tthread_vmt = get_or_create_struct(dtm, "/Cossacks", "TThread_VTable", 0x40)
    add_field(tthread_vmt, 0x04, PointerDataType(), "Execute")
    print()
    print("Defined TThread_VTable (size 0x40):")
    print("  +0x04 fnptr  Execute  (universal Delphi TThread Execute entry)")

    # Vtable shells for classes whose virtual slots we know about but haven't
    # enumerated in full. At minimum Destroy at +0x04 (Delphi standard).
    # Populate further as findings/vtables.md picks up new slots.
    tsm_vmt = get_or_create_struct(dtm, "/Cossacks", "TStateMachine_VTable", 0x100)
    add_field(tsm_vmt, 0x04, PointerDataType(), "Destroy")
    print()
    print("Defined TStateMachine_VTable (size 0x100, skeleton):")
    print("  +0x04 fnptr  Destroy  (Delphi standard; add more slots as discovered)")

    tplayer_vmt = get_or_create_struct(dtm, "/Cossacks", "TPlayer_VTable", 0x100)
    add_field(tplayer_vmt, 0x04, PointerDataType(), "Destroy")
    print()
    print("Defined TPlayer_VTable (size 0x100, skeleton):")
    print("  +0x04 fnptr  Destroy  (Delphi standard; add more slots as discovered)")

    tair_vmt = get_or_create_struct(dtm, "/Cossacks", "TAIRegion_VTable", 0x100)
    add_field(tair_vmt, 0x04, PointerDataType(), "Destroy")
    print()
    print("Defined TAIRegion_VTable (size 0x100, skeleton):")
    print("  +0x04 fnptr  Destroy  (Delphi standard; add more slots as discovered)")

    # Apply vtable type to TGameObject.+0x0 (the vtable pointer field).
    # This makes calls like (*go->vtable->Progress)() decompile naturally.
    tgo_vmt_dt = dtm.getDataType("/Cossacks/TGameObject_VTable")
    add_field(tgo, 0x00, PointerDataType(tgo_vmt_dt) if tgo_vmt_dt else PointerDataType(), "vtable")
    print()
    print("Wired TGameObject.+0x0 = TGameObject_VTable* (vtable ptr)")

    print()
    print("Note: these are PARTIAL structs (only fields we've identified).")
    print("Other offsets in these structures are not typed — that's intentional.")
    print()
    print("Structs are now in DataTypeManager under /Cossacks/. To use them:")
    print("  - In Ghidra: select a pointer in decompilation, retype to 'MapGenState *'.")
    print("  - In script: load via dtm.getDataType('/Cossacks/MapGenState').")
    print("This script does NOT auto-apply them to call sites — that's a separate")
    print("pass when we understand which sites produce these pointers.")


main()
