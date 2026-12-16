// addr:     0048ccf0
// name:     FUN_0048ccf0
// signature: (none)
// body_size: 49
// callers:   FUN_00443dbc, FUN_00448730, FUN_00451824, FUN_00451f98, FUN_00453d18, FUN_00458ef8, FUN_0045a4f8, FUN_0045a590, FUN_0045a5e8, FUN_0045a684, FUN_0045a6e8, FUN_0045aec4, FUN_0045b038, FUN_0045b1e4, FUN_0045b3d8, FUN_0045b468, FUN_0045b654, FUN_0045bb44, FUN_0045be04, FUN_0045bfa0, FUN_0045c044, FUN_0045c0e8, FUN_0045c514, FUN_0045c550, FUN_0045c6a8, FUN_0045c770, FUN_0045e8fc, FUN_0045ed8c, FUN_0045ee04, FUN_0045ef60, FUN_0045f95c, FUN_0046931c, FUN_0046bb84, FUN_0046d0d8, FUN_004779e4, FUN_00477a98, FUN_00479920, FUN_0047ba80, FUN_0047d008, FUN_0047d1a0, FUN_0047d44c, FUN_0047d894, FUN_0047dcb4, FUN_00488c60, FUN_0048a094, FUN_0048ace4, FUN_0048af48, FUN_0048b0c8, FUN_0048b6d4, FUN_0048b740, FUN_0048ba54, FUN_0048baa8, FUN_0048bab8, FUN_0048bb10, FUN_0048bbe4, FUN_0048bc60, FUN_0048bc84, FUN_0048bca8, FUN_0048bcd4, FUN_0048bcf8, FUN_0048bd1c, FUN_0048bd40, FUN_0048c018, FUN_0048c1e4, FUN_0048d5e4, FUN_0048d868, FUN_0048d880, FUN_0048ebec, FUN_0048eec8, FUN_0048ef9c, FUN_0048f2dc, FUN_0048f8c4, FUN_0048f91c, FUN_0048fa58, FUN_0048fb58, FUN_0048fca4, FUN_0048fd38, FUN_0048fe9c, FUN_0048ffa4, FUN_00490130, FUN_00490360, FUN_004904b4, FUN_00490d44, FUN_004913ac, FUN_0049145c, FUN_00491880, FUN_00491afc, FUN_00491be0, FUN_00491c80, FUN_00492168, FUN_00492444, FUN_00492464, FUN_00492494, FUN_00492558, FUN_00493490, FUN_008e2bd8
// callees:   (none)
// ----------------------------------------------------------------------


undefined4 FUN_0048ccf0(int param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  undefined4 local_14;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  local_c = param_4;
  local_8 = 0;
  if (param_1 != 0) {
    local_14 = param_2;
    local_10 = param_3;
    (**(code **)(param_1 + 0x38))(*(undefined4 *)(param_1 + 0x3c),&local_14);
  }
  return local_8;
}

