// addr:     005b46e0
// name:     FUN_005b46e0
// signature: (none)
// body_size: 116
// callers:   FUN_007324dc, FUN_00732a2c, FUN_00732bdc, FUN_00732ef8, FUN_00733230, FUN_007333ac, FUN_00733828, RecordCustomWritePackedFloat
// callees:   FUN_004a6a5c, _Stream_WriteBytes
// ----------------------------------------------------------------------


void FUN_005b46e0(undefined4 param_1,undefined4 param_2,undefined4 param_3,float param_4,
                 float param_5,float param_6)

{
  undefined2 local_a;
  float local_8;
  
  local_8 = (param_6 - param_5) / (param_4 - param_5);
  if (local_8 <= 1.0) {
    if (local_8 < 0.0) {
      local_8 = 0.0;
    }
  }
  else {
    local_8 = 1.0;
  }
  local_a = FUN_004a6a5c();
  _Stream_WriteBytes(param_1,&local_a,2);
  return;
}

