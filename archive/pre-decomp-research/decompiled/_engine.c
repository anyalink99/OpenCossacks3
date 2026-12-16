// =============================================================== //
// Bucket: _engine
// Functions: 2
// =============================================================== //
//
// Table of contents:
//   GetDMScriptRoot                                              @ 00705944  body=39, c=4159/1
//   GetPlayersCollection                                         @ 00705dbc  body=14, c=144/0
//
// =============================================================== //

// --- GetDMScriptRoot  @00705944  body=39  c=4159/1 ---
//   callees: _TObject_Construct
//   callers: AIRegionDoClearObjects, AIRegionDoClearObjectsByHandle, AIRegionDoScanObjects, AIRegionDoScanObjectsByHandle, ... +4155 more


/* anonymous-named: Singleton getter for the DMScript runtime root TdwsUnit object. Body: lazy-init
   via factory FUN_005192f8(class_ref, 1, 'DMScript', 0). Returns DAT_00905134 (the singleton
   instance). All DWS-native callbacks that touch global engine state start by calling this getter.
   The chain (root + 0x4c) -> sub-manager -> field is how scripts reach map-gen state, AI-region
   state, etc. */

DMScriptRoot * GetDMScriptRoot(void)

{
  if (DAT_00905134 == (DMScriptRoot *)0x0) {
    DAT_00905134 = (DMScriptRoot *)_TObject_Construct(&PTR_LAB_007055c8,1,"DMScript",0);
  }
  return DAT_00905134;
}


// --- GetPlayersCollection  @00705dbc  body=14  c=144/0 ---
//   callers: BeginPlayingCurrentScenario, CountGroup, CountGroupByHandle, CreateGroup, ... +140 more


/* anonymous-named: Returns the players-collection field from a sub-manager. Called as ((sub_mgr =
   root.subAt0x4c); if (sub_mgr) return sub_mgr[0x60]; else return 0). Body size 14 bytes. Used in
   100+ Get*Player* DWS callbacks. */

undefined * GetPlayersCollection(TGameSubManager *submanager)

{
  if (*(int *)&submanager->field_0x4c != 0) {
    return *(undefined **)(*(int *)&submanager->field_0x4c + 0x60);
  }
  return (undefined *)0x0;
}


