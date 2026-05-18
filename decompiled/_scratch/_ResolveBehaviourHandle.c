// addr:     006d87ec
// name:     _ResolveBehaviourHandle
// signature: anonymous-named: Resolve a behaviour handle to its TBehaviour pointer (or 0). All Get/SetBehaviour* DWS functions call this first. Same pattern as ValidateGameObjectHandle but for TBehaviour.
// body_size: 58
// callers:   BehaviourDestroy, GetBehaviourAffineVectorProperty, GetBehaviourBaseObject, GetBehaviourBoolProperty, GetBehaviourClassName, GetBehaviourFloatProperty, GetBehaviourIndex, GetBehaviourIntProperty, GetBehaviourKey, GetBehaviourPropertiesToParser, GetBehaviourPropertiesToParserByHandle, GetBehaviourStringProperty, GetBehaviourVectorProperty, SetBehaviourAffineVectorProperty, SetBehaviourBoolProperty, SetBehaviourFloatProperty, SetBehaviourIndex, SetBehaviourIntProperty, SetBehaviourKey, SetBehaviourPropertiesFromParser, SetBehaviourPropertiesFromParserByHandle, SetBehaviourStringProperty, SetBehaviourVectorProperty
// callees:   _System_IsClass
// ----------------------------------------------------------------------


/* anonymous-named: Resolve a behaviour handle to its TBehaviour pointer (or 0). All
   Get/SetBehaviour* DWS functions call this first. Same pattern as ValidateGameObjectHandle but for
   TBehaviour. */

undefined * _ResolveBehaviourHandle(undefined *param_1)

{
  bool bVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_006d881f;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  bVar1 = _System_IsClass(param_1,(undefined *)&PTR_FUN_004c66f8);
  if (!bVar1) {
    param_1 = (undefined *)0x0;
  }
  *in_FS_OFFSET = uStack_1c;
  return param_1;
}

