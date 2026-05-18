// =============================================================== //
// Anonymous bucket: 0x006fxxxx  (5 functions)
// =============================================================== //
//
// Table of contents:
//   FUN_006f3370             @ 006f3370  body=3551, c=3/1
//   FUN_006f415c             @ 006f415c  body=11, c=15/0
//   FUN_006f4168             @ 006f4168  body=65, c=0/3
//   FUN_006f42e0             @ 006f42e0  body=2984, c=1/0
//   FUN_006f8e78             @ 006f8e78  body=102, c=1/1
//
// =============================================================== //

// --- FUN_006f3370  @006f3370  body=3551  c=3/1 ---
//   callees: FreeLibrary
//   callers: FUN_006ed1f0, FUN_006f4168, SteamwrapFree


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_006f3370(void)

{
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_10;
  undefined1 *puStack_c;
  undefined1 *puStack_8;
  
  puStack_8 = &stack0xfffffffc;
  puStack_c = &LAB_006f414f;
  uStack_10 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_10;
  if (DAT_008fa4f0 != (HMODULE)0x0) {
    FreeLibrary(DAT_008fa4f0);
  }
  *in_FS_OFFSET = uStack_10;
  DAT_008fa4f0 = (HMODULE)0x0;
  DAT_00904954 = 0;
  DAT_00904958 = 0;
  DAT_0090495c = 0;
  DAT_00904960 = 0;
  DAT_00904964 = 0;
  DAT_00904968 = 0;
  DAT_0090496c = 0;
  DAT_00904970 = 0;
  _DAT_00904974 = 0;
  _DAT_00904978 = 0;
  _DAT_0090497c = 0;
  _DAT_00904980 = 0;
  _DAT_00904984 = 0;
  _DAT_00904988 = 0;
  _DAT_0090498c = 0;
  _DAT_00904990 = 0;
  _DAT_00904994 = 0;
  _DAT_00904998 = 0;
  _DAT_0090499c = 0;
  _DAT_009049a0 = 0;
  _DAT_009049a4 = 0;
  _DAT_009049a8 = 0;
  _DAT_009049ac = 0;
  _DAT_009049b0 = 0;
  _DAT_009049b4 = 0;
  _DAT_009049b8 = 0;
  _DAT_009049bc = 0;
  _DAT_009049c0 = 0;
  _DAT_009049c4 = 0;
  _DAT_009049c8 = 0;
  _DAT_009049cc = 0;
  _DAT_009049d0 = 0;
  _DAT_009049d4 = 0;
  _DAT_009049d8 = 0;
  _DAT_009049dc = 0;
  _DAT_009049e0 = 0;
  _DAT_009049e4 = 0;
  _DAT_009049e8 = 0;
  _DAT_009049ec = 0;
  _DAT_009049f0 = 0;
  _DAT_009049f4 = 0;
  _DAT_009049f8 = 0;
  _DAT_009049fc = 0;
  _DAT_00904a00 = 0;
  _DAT_00904a04 = 0;
  _DAT_00904a08 = 0;
  _DAT_00904a0c = 0;
  _DAT_00904a10 = 0;
  _DAT_00904a14 = 0;
  DAT_00904a18 = 0;
  DAT_00904a1c = 0;
  DAT_00904a20 = 0;
  DAT_00904a24 = 0;
  DAT_00904a28 = 0;
  DAT_00904a2c = 0;
  DAT_00904a30 = 0;
  _DAT_00904a34 = 0;
  DAT_00904a38 = 0;
  DAT_00904a3c = 0;
  DAT_00904a40 = 0;
  DAT_00904a44 = 0;
  DAT_00904a48 = 0;
  DAT_00904a4c = 0;
  DAT_00904a50 = 0;
  DAT_00904a54 = 0;
  DAT_00904a58 = 0;
  DAT_00904a5c = 0;
  DAT_00904a60 = 0;
  DAT_00904a64 = 0;
  DAT_00904a68 = 0;
  DAT_00904a6c = 0;
  DAT_00904a70 = 0;
  DAT_00904a74 = 0;
  DAT_00904a78 = 0;
  DAT_00904a7c = 0;
  DAT_00904a80 = 0;
  DAT_00904a84 = 0;
  DAT_00904a88 = 0;
  DAT_00904a8c = 0;
  DAT_00904a90 = 0;
  DAT_00904a94 = 0;
  DAT_00904a98 = 0;
  DAT_00904a9c = 0;
  DAT_00904aa0 = 0;
  DAT_00904aa4 = 0;
  DAT_00904aa8 = 0;
  DAT_00904aac = 0;
  DAT_00904ab0 = 0;
  DAT_00904ab4 = 0;
  DAT_00904ab8 = 0;
  DAT_00904abc = 0;
  DAT_00904ac0 = 0;
  DAT_00904ac4 = 0;
  DAT_00904ac8 = 0;
  DAT_00904acc = 0;
  DAT_00904ad0 = 0;
  _DAT_00904ad4 = 0;
  _DAT_00904ad8 = 0;
  _DAT_00904adc = 0;
  _DAT_00904ae0 = 0;
  _DAT_00904ae4 = 0;
  _DAT_00904ae8 = 0;
  _DAT_00904aec = 0;
  _DAT_00904af0 = 0;
  _DAT_00904af4 = 0;
  _DAT_00904af8 = 0;
  _DAT_00904afc = 0;
  _DAT_00904b00 = 0;
  _DAT_00904b04 = 0;
  _DAT_00904b08 = 0;
  _DAT_00904b0c = 0;
  _DAT_00904b10 = 0;
  _DAT_00904b14 = 0;
  _DAT_00904b18 = 0;
  _DAT_00904b1c = 0;
  _DAT_00904b20 = 0;
  _DAT_00904b24 = 0;
  _DAT_00904b28 = 0;
  _DAT_00904b2c = 0;
  _DAT_00904b30 = 0;
  _DAT_00904b34 = 0;
  _DAT_00904b38 = 0;
  _DAT_00904b3c = 0;
  _DAT_00904b40 = 0;
  _DAT_00904b44 = 0;
  _DAT_00904b48 = 0;
  _DAT_00904b4c = 0;
  _DAT_00904b50 = 0;
  _DAT_00904b54 = 0;
  _DAT_00904b58 = 0;
  DAT_00904b5c = 0;
  DAT_00904b60 = 0;
  DAT_00904b64 = 0;
  DAT_00904b68 = 0;
  DAT_00904b6c = 0;
  DAT_00904b70 = 0;
  DAT_00904b74 = 0;
  DAT_00904b78 = 0;
  DAT_00904b7c = 0;
  DAT_00904b80 = 0;
  DAT_00904b84 = 0;
  DAT_00904b88 = 0;
  DAT_00904b8c = 0;
  DAT_00904b90 = 0;
  DAT_00904b94 = 0;
  DAT_00904b98 = 0;
  DAT_00904b9c = 0;
  DAT_00904ba0 = 0;
  DAT_00904ba4 = 0;
  DAT_00904ba8 = 0;
  DAT_00904bac = 0;
  DAT_00904bb0 = 0;
  DAT_00904bb4 = 0;
  DAT_00904bb8 = 0;
  DAT_00904bbc = 0;
  DAT_00904bc0 = 0;
  DAT_00904bc4 = 0;
  DAT_00904bc8 = 0;
  DAT_00904bcc = 0;
  DAT_00904bd0 = 0;
  DAT_00904bd4 = 0;
  DAT_00904bd8 = 0;
  DAT_00904bdc = 0;
  DAT_00904be0 = 0;
  DAT_00904be4 = 0;
  DAT_00904be8 = 0;
  _DAT_00904bec = 0;
  DAT_00904bf0 = 0;
  DAT_00904bf4 = 0;
  DAT_00904bf8 = 0;
  DAT_00904bfc = 0;
  DAT_00904c00 = 0;
  DAT_00904c04 = 0;
  _DAT_00904c08 = 0;
  _DAT_00904c0c = 0;
  _DAT_00904c10 = 0;
  _DAT_00904c14 = 0;
  _DAT_00904c18 = 0;
  _DAT_00904c1c = 0;
  _DAT_00904c20 = 0;
  _DAT_00904c24 = 0;
  _DAT_00904c28 = 0;
  _DAT_00904c2c = 0;
  _DAT_00904c30 = 0;
  _DAT_00904c34 = 0;
  _DAT_00904c38 = 0;
  _DAT_00904c3c = 0;
  _DAT_00904c40 = 0;
  _DAT_00904c44 = 0;
  _DAT_00904c48 = 0;
  _DAT_00904c4c = 0;
  _DAT_00904c50 = 0;
  DAT_00904c54 = 0;
  _DAT_00904c58 = 0;
  DAT_00904c5c = 0;
  DAT_00904c60 = 0;
  DAT_00904c64 = 0;
  DAT_00904c68 = 0;
  DAT_00904c6c = 0;
  DAT_00904c70 = 0;
  DAT_00904c74 = 0;
  DAT_00904c78 = 0;
  DAT_00904c7c = 0;
  DAT_00904c80 = 0;
  _DAT_00904c84 = 0;
  DAT_00904c88 = 0;
  DAT_00904c8c = 0;
  DAT_00904c90 = 0;
  DAT_00904c94 = 0;
  _DAT_00904c98 = 0;
  _DAT_00904c9c = 0;
  _DAT_00904ca0 = 0;
  _DAT_00904ca4 = 0;
  _DAT_00904ca8 = 0;
  _DAT_00904cac = 0;
  _DAT_00904cb0 = 0;
  _DAT_00904cb4 = 0;
  _DAT_00904cb8 = 0;
  _DAT_00904cbc = 0;
  _DAT_00904cc0 = 0;
  _DAT_00904cc4 = 0;
  _DAT_00904cc8 = 0;
  _DAT_00904ccc = 0;
  _DAT_00904cd0 = 0;
  _DAT_00904cd4 = 0;
  _DAT_00904cd8 = 0;
  _DAT_00904cdc = 0;
  _DAT_00904ce0 = 0;
  _DAT_00904ce4 = 0;
  _DAT_00904ce8 = 0;
  _DAT_00904cec = 0;
  _DAT_00904cf0 = 0;
  _DAT_00904cf4 = 0;
  _DAT_00904cf8 = 0;
  _DAT_00904cfc = 0;
  _DAT_00904d00 = 0;
  _DAT_00904d04 = 0;
  _DAT_00904d08 = 0;
  _DAT_00904d0c = 0;
  _DAT_00904d10 = 0;
  _DAT_00904d14 = 0;
  _DAT_00904d18 = 0;
  _DAT_00904d1c = 0;
  _DAT_00904d20 = 0;
  _DAT_00904d24 = 0;
  _DAT_00904d28 = 0;
  _DAT_00904d2c = 0;
  _DAT_00904d30 = 0;
  _DAT_00904d34 = 0;
  _DAT_00904d38 = 0;
  _DAT_00904d3c = 0;
  _DAT_00904d40 = 0;
  _DAT_00904d44 = 0;
  _DAT_00904d48 = 0;
  _DAT_00904d4c = 0;
  _DAT_00904d50 = 0;
  _DAT_00904d54 = 0;
  _DAT_00904d58 = 0;
  _DAT_00904d5c = 0;
  _DAT_00904d60 = 0;
  _DAT_00904d64 = 0;
  _DAT_00904d68 = 0;
  _DAT_00904d6c = 0;
  _DAT_00904d70 = 0;
  _DAT_00904d74 = 0;
  _DAT_00904d78 = 0;
  _DAT_00904d7c = 0;
  _DAT_00904d80 = 0;
  _DAT_00904d84 = 0;
  _DAT_00904d88 = 0;
  _DAT_00904d8c = 0;
  _DAT_00904d90 = 0;
  _DAT_00904d94 = 0;
  _DAT_00904d98 = 0;
  _DAT_00904d9c = 0;
  _DAT_00904da0 = 0;
  _DAT_00904da4 = 0;
  _DAT_00904da8 = 0;
  _DAT_00904dac = 0;
  _DAT_00904db0 = 0;
  _DAT_00904db4 = 0;
  _DAT_00904db8 = 0;
  _DAT_00904dbc = 0;
  _DAT_00904dc0 = 0;
  _DAT_00904dc4 = 0;
  _DAT_00904dc8 = 0;
  _DAT_00904dcc = 0;
  _DAT_00904dd0 = 0;
  _DAT_00904dd4 = 0;
  _DAT_00904dd8 = 0;
  _DAT_00904ddc = 0;
  _DAT_00904de0 = 0;
  _DAT_00904de4 = 0;
  _DAT_00904de8 = 0;
  _DAT_00904dec = 0;
  _DAT_00904df0 = 0;
  _DAT_00904df4 = 0;
  _DAT_00904df8 = 0;
  _DAT_00904dfc = 0;
  _DAT_00904e00 = 0;
  _DAT_00904e04 = 0;
  _DAT_00904e08 = 0;
  _DAT_00904e0c = 0;
  _DAT_00904e10 = 0;
  _DAT_00904e14 = 0;
  _DAT_00904e18 = 0;
  _DAT_00904e1c = 0;
  _DAT_00904e20 = 0;
  _DAT_00904e24 = 0;
  _DAT_00904e28 = 0;
  _DAT_00904e2c = 0;
  _DAT_00904e30 = 0;
  _DAT_00904e34 = 0;
  _DAT_00904e38 = 0;
  _DAT_00904e3c = 0;
  _DAT_00904e40 = 0;
  _DAT_00904e44 = 0;
  _DAT_00904e48 = 0;
  _DAT_00904e4c = 0;
  _DAT_00904e50 = 0;
  _DAT_00904e54 = 0;
  _DAT_00904e58 = 0;
  _DAT_00904e5c = 0;
  _DAT_00904e60 = 0;
  _DAT_00904e64 = 0;
  _DAT_00904e68 = 0;
  _DAT_00904e6c = 0;
  _DAT_00904e70 = 0;
  _DAT_00904e74 = 0;
  _DAT_00904e78 = 0;
  _DAT_00904e7c = 0;
  _DAT_00904e80 = 0;
  _DAT_00904e84 = 0;
  _DAT_00904e88 = 0;
  _DAT_00904e8c = 0;
  _DAT_00904e90 = 0;
  _DAT_00904e94 = 0;
  _DAT_00904e98 = 0;
  _DAT_00904e9c = 0;
  _DAT_00904ea0 = 0;
  _DAT_00904ea4 = 0;
  _DAT_00904ea8 = 0;
  _DAT_00904eac = 0;
  _DAT_00904eb0 = 0;
  _DAT_00904eb4 = 0;
  _DAT_00904eb8 = 0;
  _DAT_00904ebc = 0;
  _DAT_00904ec0 = 0;
  _DAT_00904ec4 = 0;
  _DAT_00904ec8 = 0;
  _DAT_00904ecc = 0;
  _DAT_00904ed0 = 0;
  _DAT_00904ed4 = 0;
  _DAT_00904ed8 = 0;
  _DAT_00904edc = 0;
  _DAT_00904ee0 = 0;
  _DAT_00904ee4 = 0;
  _DAT_00904ee8 = 0;
  _DAT_00904eec = 0;
  _DAT_00904ef0 = 0;
  _DAT_00904ef4 = 0;
  _DAT_00904ef8 = 0;
  _DAT_00904efc = 0;
  _DAT_00904f00 = 0;
  _DAT_00904f04 = 0;
  _DAT_00904f08 = 0;
  _DAT_00904f0c = 0;
  _DAT_00904f10 = 0;
  _DAT_00904f14 = 0;
  _DAT_00904f18 = 0;
  _DAT_00904f1c = 0;
  _DAT_00904f20 = 0;
  _DAT_00904f24 = 0;
  _DAT_00904f28 = 0;
  _DAT_00904f2c = 0;
  _DAT_00904f30 = 0;
  _DAT_00904f34 = 0;
  _DAT_00904f38 = 0;
  _DAT_00904f3c = 0;
  _DAT_00904f40 = 0;
  _DAT_00904f44 = 0;
  _DAT_00904f48 = 0;
  _DAT_00904f4c = 0;
  _DAT_00904f50 = 0;
  _DAT_00904f54 = 0;
  _DAT_00904f58 = 0;
  _DAT_00904f5c = 0;
  _DAT_00904f60 = 0;
  _DAT_00904f64 = 0;
  _DAT_00904f68 = 0;
  _DAT_00904f6c = 0;
  _DAT_00904f70 = 0;
  _DAT_00904f74 = 0;
  _DAT_00904f78 = 0;
  _DAT_00904f7c = 0;
  _DAT_00904f80 = 0;
  _DAT_00904f84 = 0;
  _DAT_00904f88 = 0;
  _DAT_00904f8c = 0;
  _DAT_00904f90 = 0;
  _DAT_00904f94 = 0;
  _DAT_00904f98 = 0;
  _DAT_00904f9c = 0;
  _DAT_00904fa0 = 0;
  _DAT_00904fa4 = 0;
  DAT_00904fa8 = 0;
  DAT_00904fac = 0;
  DAT_00904fb0 = 0;
  DAT_00904fb4 = 0;
  DAT_00904fb8 = 0;
  DAT_00904fbc = 0;
  DAT_00904fc0 = 0;
  DAT_00904fc4 = 0;
  DAT_00904fc8 = 0;
  DAT_00904fcc = 0;
  DAT_00904fd0 = 0;
  DAT_00904fd4 = 0;
  _DAT_00904fd8 = 0;
  _DAT_00904fdc = 0;
  _DAT_00904fe0 = 0;
  _DAT_00904fe4 = 0;
  _DAT_00904fe8 = 0;
  _DAT_00904fec = 0;
  _DAT_00904ff0 = 0;
  _DAT_00904ff4 = 0;
  _DAT_00904ff8 = 0;
  _DAT_00904ffc = 0;
  _DAT_00905000 = 0;
  _DAT_00905004 = 0;
  _DAT_00905008 = 0;
  _DAT_0090500c = 0;
  _DAT_00905010 = 0;
  _DAT_00905014 = 0;
  _DAT_00905018 = 0;
  _DAT_0090501c = 0;
  _DAT_00905020 = 0;
  _DAT_00905024 = 0;
  _DAT_00905028 = 0;
  _DAT_0090502c = 0;
  _DAT_00905030 = 0;
  _DAT_00905034 = 0;
  _DAT_00905038 = 0;
  _DAT_0090503c = 0;
  _DAT_00905040 = 0;
  _DAT_00905044 = 0;
  _DAT_00905048 = 0;
  _DAT_0090504c = 0;
  _DAT_00905050 = 0;
  _DAT_00905054 = 0;
  _DAT_00905058 = 0;
  _DAT_0090505c = 0;
  _DAT_00905060 = 0;
  _DAT_00905064 = 0;
  _DAT_00905068 = 0;
  _DAT_0090506c = 0;
  _DAT_00905070 = 0;
  _DAT_00905074 = 0;
  _DAT_00905078 = 0;
  _DAT_0090507c = 0;
  _DAT_00905080 = 0;
  _DAT_00905084 = 0;
  _DAT_00905088 = 0;
  _DAT_0090508c = 0;
  _DAT_00905090 = 0;
  _DAT_00905094 = 0;
  _DAT_00905098 = 0;
  _DAT_0090509c = 0;
  _DAT_009050a0 = 0;
  _DAT_009050a4 = 0;
  _DAT_009050a8 = 0;
  _DAT_009050ac = 0;
  _DAT_009050b0 = 0;
  DAT_009050b4 = 0;
  DAT_009050b8 = 0;
  DAT_009050bc = 0;
  DAT_009050c0 = 0;
  DAT_009050c4 = 0;
  DAT_009050c8 = 0;
  DAT_009050cc = 0;
  DAT_009050d0 = 0;
  DAT_009050d4 = 0;
  DAT_009050d8 = 0;
  DAT_009050dc = 0;
  DAT_009050e0 = 0;
  DAT_009050e4 = 0;
  DAT_009050e8 = 0;
  DAT_009050ec = 0;
  DAT_009050f0 = 0;
  DAT_009050f4 = 0;
  DAT_009050f8 = 0;
  DAT_009050fc = 0;
  DAT_00905100 = 0;
  DAT_00905104 = 0;
  DAT_00905108 = 0;
  DAT_0090510c = 0;
  DAT_00905110 = 0;
  DAT_00905114 = 0;
  DAT_00905118 = 0;
  DAT_0090511c = 0;
  return;
}


// --- FUN_006f415c  @006f415c  body=11  c=15/0 ---
//   callers: FUN_00704534, FUN_00704a24, SteamwrapClearCallbacks, SteamwrapGetCallbacksAddr, SteamwrapGetCallbacksPtr, SteamwrapGetProgressCallbacks, SteamwrapInit, SteamwrapInitSafe, ... +7 more


bool FUN_006f415c(void)

{
  return DAT_008fa4f0 != 0;
}


// --- FUN_006f4168  @006f4168  body=65  c=0/3 ---
//   callees: FUN_004033ec, FUN_006f3370, _System_LStrClr


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_006f4168(void)

{
  undefined2 extraout_var;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_10;
  undefined1 *puStack_c;
  undefined1 *puStack_8;
  
  puStack_8 = &stack0xfffffffc;
  puStack_c = &LAB_006f41a9;
  uStack_10 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_10;
  _DAT_00905120 = _DAT_00905120 + 1;
  if (_DAT_00905120 == 0) {
    FUN_006f3370();
    FUN_004033ec(CONCAT22(extraout_var,DAT_00905124));
    _System_LStrClr(&PTR_s_steamwrap_dll_008fa4ec);
  }
  *in_FS_OFFSET = uStack_10;
  return;
}


// --- FUN_006f42e0  @006f42e0  body=2984  c=1/0 ---
//   callers: FUN_00706880


undefined4 FUN_006f42e0(int *param_1)

{
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamAPPLoad(libname: string): boolean",SteamAPPLoad);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure SteamAPPUnload",SteamAPPUnload);
  (**(code **)(*param_1 + 0x30))(param_1," function IsSteamAPPLoaded: boolean",IsSteamAPPLoaded);
  (**(code **)(*param_1 + 0x30))(param_1," function SteamAPPInit: integer",SteamAPPInit);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SteamAPPTriggerAchievements(const list: string; const delimiter, quote: char): integer"
             ,SteamAPPTriggerAchievements);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SteamAPPClearAchievements(const list: string; const delimiter, quote: char): integer"
             ,SteamAPPClearAchievements);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapInit(libname: string): boolean",SteamwrapInit);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapInitSafe(libname: string; var error: integer): boolean",
             SteamwrapInitSafe);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure SteamwrapFree",SteamwrapFree);
  (**(code **)(*param_1 + 0x30))(param_1," function SteamwrapIsLoaded: boolean",SteamwrapIsLoaded);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapIsSteamRunning: boolean",SteamwrapIsSteamRunning);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapInitCallbacksManager: boolean",
             SteamwrapInitCallbacksManager);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapRestartAppIfNecessary(ownappid: integer): boolean",
             SteamwrapRestartAppIfNecessary);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SteamwrapWriteMiniDump(structuredexceptioncode: integer; var exceptioninfo: pointer; buildid: integer)"
             ,SteamwrapWriteMiniDump);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SteamwrapSetMiniDumpComment(const msg: string)",
             SteamwrapSetMiniDumpComment);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SteamwrapWarningMessageHookToLog(val: boolean)",
             SteamwrapWarningMessageHookToLog);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SteamwrapSubscribeCallbacks(enabled: boolean)",
             SteamwrapSubscribeCallbacks);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SteamwrapProgressCallbacks",SteamwrapProgressCallbacks);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SteamwrapSetupCallbacks(index: integer; const addr: pointer)",
             SteamwrapSetupCallbacks);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SteamwrapSetCallbacksAddr(index, addr: integer)",
             SteamwrapSetCallbacksAddr);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SteamwrapSetCallbacksFunc(index: integer; const func: string): boolean",
             SteamwrapSetCallbacksFunc);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapGetCallbacksAddr(index: integer): integer",
             SteamwrapGetCallbacksAddr);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapGetCallbacksPtr(index: integer): pointer",
             SteamwrapGetCallbacksPtr);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SteamwrapClearCallbacks",SteamwrapClearCallbacks);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapGetProgressCallbacks: string",SteamwrapGetProgressCallbacks
            );
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SteamwrapSetProgressCallbacks(const val: string)",
             SteamwrapSetProgressCallbacks);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapGetSecondsSinceAppActive: integer",
             SteamwrapGetSecondsSinceAppActive);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapGetSecondsSinceComputerActive: integer",
             SteamwrapGetSecondsSinceComputerActive);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapGetConnectedUniverse: string",SteamwrapGetConnectedUniverse
            );
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapGetServerRealTime: integer",SteamwrapGetServerRealTime);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapGetIPCountry: string",SteamwrapGetIPCountry);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SteamwrapGetImageSize(image: integer; var width, height: integer): boolean",
             SteamwrapGetImageSize);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SteamwrapGetImageRGBA(image: integer; var dest: pointer; destbuffersize: integer): boolean"
             ,SteamwrapGetImageRGBA);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapGetCurrentBatteryPower: integer",
             SteamwrapGetCurrentBatteryPower);
  (**(code **)(*param_1 + 0x30))(param_1," function SteamwrapGetAppID: integer",SteamwrapGetAppID);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SteamwrapSetOverlayNotificationPosition(notificationposition: integer)",
             SteamwrapSetOverlayNotificationPosition);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SteamwrapIsAPICallCompleted(const steamapicall: pointer; var failed: boolean): boolean"
             ,SteamwrapIsAPICallCompleted);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SteamwrapGetAPICallFailureReason(const steamapicall: pointer): integer",
             SteamwrapGetAPICallFailureReason);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SteamwrapGetAPICallResult(const steamapicall: pointer; var callback: pointer; ccallback, callbackexpected: integer; var failed: boolean): boolean"
             ,SteamwrapGetAPICallResult);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapGetIPCCallCount: integer",SteamwrapGetIPCCallCount);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SteamwrapSetWarningMessageHook(fn: pointer)",
             SteamwrapSetWarningMessageHook);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapIsOverlayEnabled: boolean",SteamwrapIsOverlayEnabled);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapOverlayNeedsPresent: boolean",SteamwrapOverlayNeedsPresent)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SteamwrapShowGamepadTextInput(inputmode, lineinputmode: integer; description: string; charmax: integer; existingtext: string): boolean"
             ,SteamwrapShowGamepadTextInput);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapGetEnteredGamepadTextLength: integer",
             SteamwrapGetEnteredGamepadTextLength);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SteamwrapGetEnteredGamepadTextInput(text: string; ctext: integer): boolean",
             SteamwrapGetEnteredGamepadTextInput);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapGetSteamUILanguage: string",SteamwrapGetSteamUILanguage);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapIsSteamRunningInVR: boolean",SteamwrapIsSteamRunningInVR);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapGetSteamUser: integer",SteamwrapGetSteamUser);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapIsLoggedOn: boolean",SteamwrapIsLoggedOn);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SteamwrapGetSteamIDAcc(var accountid, accountinstance, accounttype, universe: integer)"
             ,SteamwrapGetSteamIDAcc);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SteamwrapGetSteamID(var steamid: pointer)",SteamwrapGetSteamID);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapGetAccountIDFromSteamID(const steamid: pointer): integer",
             SteamwrapGetAccountIDFromSteamID);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SteamwrapGetAccountInstanceFromSteamID(const steamid: pointer): integer",
             SteamwrapGetAccountInstanceFromSteamID);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapGetAccountTypeFromSteamID(const steamid: pointer): integer"
             ,SteamwrapGetAccountTypeFromSteamID);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapGetUniverseFromSteamID(const steamid: pointer): integer",
             SteamwrapGetUniverseFromSteamID);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SteamwrapInitiateGameConnection(var authblob: pointer; maxauthblob: integer; const steamidgameserver: pointer; ipserver, portserver: integer; secure: boolean): integer"
             ,SteamwrapInitiateGameConnection);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SteamwrapTerminateGameConnection(ipserver, portserver: integer)",
             SteamwrapTerminateGameConnection);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SteamwrapTrackAppUsageEvent(const gameid: pointer; appusageevent: integer; extrainfo: string)"
             ,SteamwrapTrackAppUsageEvent);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SteamwrapGetUserDataFolder(var buffer: string; cbuffer: integer): boolean",
             SteamwrapGetUserDataFolder);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SteamwrapStartVoiceRecording",SteamwrapStartVoiceRecording);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SteamwrapStopVoiceRecording",SteamwrapStopVoiceRecording);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SteamwrapGetAvailableVoice(var compressed, cuncompressed: integer; uncompressedvoicedesiredsamplerate: integer): integer"
             ,SteamwrapGetAvailableVoice);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SteamwrapGetVoice(wantcomp: boolean; var dstbuf: pointer; cdstbufsiz: integer; var bwrt: integer; wantuncomp: boolean; var uncompdstbuf: pointer; cuncompdstbufsiz: integer; var nuncompbwrt: integer; uncompvcedessmprat: integer): integer"
             ,SteamwrapGetVoice);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SteamwrapDecompressVoice(const compressed: pointer; ccompressed: integer; var destbuffer: pointer; destbuffersize: integer; var byteswritten: integer; desiredsamplerate: integer): integer"
             ,SteamwrapDecompressVoice);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapGetVoiceOptimalSampleRate: integer",
             SteamwrapGetVoiceOptimalSampleRate);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SteamwrapGetAuthSessionTicket(var ticket: pointer; maxticket: integer; var cticket: integer): integer"
             ,SteamwrapGetAuthSessionTicket);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SteamwrapBeginAuthSession(const authticket: pointer; cauthticket: integer; const steamid: pointer): integer"
             ,SteamwrapBeginAuthSession);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SteamwrapEndAuthSession(const steamid: pointer)",
             SteamwrapEndAuthSession);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SteamwrapCancelAuthTicket(authticket: integer)",
             SteamwrapCancelAuthTicket);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SteamwrapUserHasLicenseForApp(const steamid: pointer; appid: integer): integer"
             ,SteamwrapUserHasLicenseForApp);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapIsBehindNAT: boolean",SteamwrapIsBehindNAT);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SteamwrapAdvertiseGame(steamidgameserver: pointer; ipserver: integer; portserver: integer)"
             ,SteamwrapAdvertiseGame);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SteamwrapRequestEncryptedAppTicket(var datatoinclude: pointer; cdatatoinclude: integer; var steamapicall: pointer)"
             ,SteamwrapRequestEncryptedAppTicket);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SteamwrapGetEncryptedAppTicket(var ticket: pointer; maxticket: integer; var cticket: integer): boolean"
             ,SteamwrapGetEncryptedAppTicket);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapGetGameBadgeLevel(series: integer; foil: boolean): integer"
             ,SteamwrapGetGameBadgeLevel);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapGetPlayerSteamLevel: integer",SteamwrapGetPlayerSteamLevel)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapRequestCurrentStats: boolean",SteamwrapRequestCurrentStats)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapGetStatInt32(name: string; var data: integer): boolean",
             SteamwrapGetStatInt32);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapGetStatFloat(name: string; var data: float): boolean",
             SteamwrapGetStatFloat);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapSetStatInt32(name: string; data: integer): boolean",
             SteamwrapSetStatInt32);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapSetStatFloat(name: string; data: float): boolean",
             SteamwrapSetStatFloat);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SteamwrapUpdateAvgRateStat(name: string; countthissession, sessionlength: float): boolean"
             ,SteamwrapUpdateAvgRateStat);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SteamwrapGetAchievement(name: string; var achieved: boolean): boolean",
             SteamwrapGetAchievement);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapSetAchievement(name: string): boolean",
             SteamwrapSetAchievement);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapClearAchievement(name: string): boolean",
             SteamwrapClearAchievement);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SteamwrapGetAchievementAndUnlockTime(name: string; var achieved: boolean; var unlocktime: integer): boolean"
             ,SteamwrapGetAchievementAndUnlockTime);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapStoreStats: boolean",SteamwrapStoreStats);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapGetAchievementIcon(name: string): integer",
             SteamwrapGetAchievementIcon);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapGetAchievementDisplayAttribute(name, key: string): string",
             SteamwrapGetAchievementDisplayAttribute);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SteamwrapIndicateAchievementProgress(name: string; curprogress, maxprogress: integer): boolean"
             ,SteamwrapIndicateAchievementProgress);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapGetNumAchievements: integer",SteamwrapGetNumAchievements);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapGetAchievementName(achievement: integer): string",
             SteamwrapGetAchievementName);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SteamwrapRequestUserStats(const steamiduser: pointer; var steamapicall: pointer)"
             ,SteamwrapRequestUserStats);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SteamwrapGetUserStatInt32(const steamiduser: pointer; name: string; var data: integer): boolean"
             ,SteamwrapGetUserStatInt32);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SteamwrapGetUserStatFloat(const steamiduser: pointer; name: string; var data: float): boolean"
             ,SteamwrapGetUserStatFloat);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SteamwrapGetUserAchievement(const steamiduser: pointer; name: string; var achieved: boolean): boolean"
             ,SteamwrapGetUserAchievement);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SteamwrapGetUserAchievementAndUnlockTime(const steamiduser: pointer; name: string; var achieved: boolean; var unlocktime: integer): boolean"
             ,SteamwrapGetUserAchievementAndUnlockTime);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapResetAllStats(achievementstoo: boolean): boolean",
             SteamwrapResetAllStats);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SteamwrapFindOrCreateLeaderboard(leaderboardname: string; leaderboardsortmethod: integer; leaderboarddisplaytype: integer; var steamapicall: pointer)"
             ,SteamwrapFindOrCreateLeaderboard);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SteamwrapFindLeaderboard(leaderboardname: string; var steamapicall: pointer)"
             ,SteamwrapFindLeaderboard);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SteamwrapGetLeaderboardName(const steamleaderboard: pointer): string",
             SteamwrapGetLeaderboardName);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SteamwrapGetLeaderboardEntryCount(const steamleaderboard: pointer): integer"
             ,SteamwrapGetLeaderboardEntryCount);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SteamwrapGetLeaderboardSortMethod(const steamleaderboard: pointer): integer"
             ,SteamwrapGetLeaderboardSortMethod);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SteamwrapGetLeaderboardDisplayType(const steamleaderboard: pointer): integer"
             ,SteamwrapGetLeaderboardDisplayType);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SteamwrapDownloadLeaderboardEntries(const steamleaderboard: pointer; leaderboarddatarequest, rangestart, rangeend: integer; var steamapicall: pointer)"
             ,SteamwrapDownloadLeaderboardEntries);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SteamwrapDownloadLeaderboardEntriesForUsers(const steamleaderboard: pointer; var users: pointer; cusers: integer; var steamapicall: pointer)"
             ,SteamwrapDownloadLeaderboardEntriesForUsers);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SteamwrapGetDownloadedLeaderboardEntry(const steamleaderboardentries: pointer; index: integer; var leaderboardentry: pointer; var details: integer; detailsmax: integer): boolean"
             ,SteamwrapGetDownloadedLeaderboardEntry);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SteamwrapUploadLeaderboardScore(const steamleaderboard: pointer; leaderboarduploadscoremethod: integer; score: integer; var scoredetails: integer; scoredetailscount: integer; var steamapicall: pointer)"
             ,SteamwrapUploadLeaderboardScore);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SteamwrapAttachLeaderboardUGC(const steamleaderboard: pointer; const ugc: pointer; var steamapicall: pointer)"
             ,SteamwrapAttachLeaderboardUGC);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SteamwrapGetNumberOfCurrentPlayers(var steamapicall: pointer)",
             SteamwrapGetNumberOfCurrentPlayers);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SteamwrapRequestGlobalAchievementPercentages(var steamapicall: pointer)",
             SteamwrapRequestGlobalAchievementPercentages);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SteamwrapGetMostAchievedAchievementInfo(var name: string; namebuflen: integer; var percent: float; var achieved: boolean): integer"
             ,SteamwrapGetMostAchievedAchievementInfo);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SteamwrapGetAchievementAchievedPercent(name: string; var percent: float): boolean"
             ,SteamwrapGetAchievementAchievedPercent);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SteamwrapRequestGlobalStats(historydays: integer; var steamapicall: pointer)"
             ,SteamwrapRequestGlobalStats);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SteamwrapGetGlobalStatInt64(statname: string; var data: pointer): boolean",
             SteamwrapGetGlobalStatInt64);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SteamwrapGetGlobalStatDouble(statname: string; var data: pointer): boolean",
             SteamwrapGetGlobalStatDouble);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SteamwrapGetGlobalStatHistoryInt64(statname: string; var data: pointer; cdata: integer): integer"
             ,SteamwrapGetGlobalStatHistoryInt64);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SteamwrapGetGlobalStatHistoryDouble(statname: string; var data: pointer; cdata: integer): integer"
             ,SteamwrapGetGlobalStatHistoryDouble);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapFriendsGetPersonaName: string",
             SteamwrapFriendsGetPersonaName);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapFriendsSetPersonaName(var name: string): integer",
             SteamwrapFriendsSetPersonaName);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapFriendsGetPersonaState: integer",
             SteamwrapFriendsGetPersonaState);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapFriendsGetFriendCount(friendflags: integer): integer",
             SteamwrapFriendsGetFriendCount);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SteamwrapFriendsGetFriendByIndex(friendindex, friendflags: integer; var steamid: pointer)"
             ,SteamwrapFriendsGetFriendByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SteamwrapFriendsGetFriendRelationship(const friendid: pointer): integer",
             SteamwrapFriendsGetFriendRelationship);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SteamwrapFriendsGetFriendPersonaState(const friendid: pointer): integer",
             SteamwrapFriendsGetFriendPersonaState);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SteamwrapFriendsGetFriendPersonaName(const friendid: pointer): string",
             SteamwrapFriendsGetFriendPersonaName);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SteamwrapFriendsGetFriendGamePlayed(const friendid: pointer; var friendgameinfo: pointer): boolean"
             ,SteamwrapFriendsGetFriendGamePlayed);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SteamwrapFriendsGetFriendPersonaNameHistory(const friendid: pointer; personanamenum: integer): string"
             ,SteamwrapFriendsGetFriendPersonaNameHistory);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapFriendsGetPlayerNickname(const playerid: pointer): string",
             SteamwrapFriendsGetPlayerNickname);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SteamwrapFriendsHasFriend(const friendid: pointer; friendflags: integer): boolean"
             ,SteamwrapFriendsHasFriend);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapIsSubscribed: boolean",SteamwrapIsSubscribed);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapIsLowViolence: boolean",SteamwrapIsLowViolence);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapIsCybercafe: boolean",SteamwrapIsCybercafe);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapIsVACBanned: boolean",SteamwrapIsVACBanned);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapGetCurrentGameLanguage: string",
             SteamwrapGetCurrentGameLanguage);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapGetAvailableGameLanguages: string",
             SteamwrapGetAvailableGameLanguages);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapIsSubscribedApp(appid: integer): boolean",
             SteamwrapIsSubscribedApp);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapIsDlcInstalled(appid: integer): boolean",
             SteamwrapIsDlcInstalled);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapGetEarliestPurchaseUnixTime(appid: integer): integer",
             SteamwrapGetEarliestPurchaseUnixTime);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapIsSubscribedFromFreeWeekend: boolean",
             SteamwrapIsSubscribedFromFreeWeekend);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapGetDLCCount: integer",SteamwrapGetDLCCount);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SteamwrapGetDLCDataByIndex(idlc: integer; var appid: integer; var isavailable: boolean; var name: string; namepbuffersize: integer): boolean"
             ,SteamwrapGetDLCDataByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SteamwrapInstallDLC(appid: integer)",SteamwrapInstallDLC);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SteamwrapUninstallDLC(appid: integer)",SteamwrapUninstallDLC);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SteamwrapRequestAppProofOfPurchaseKey(appid: integer)",
             SteamwrapRequestAppProofOfPurchaseKey);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SteamwrapGetCurrentBetaName(var name: string; namepbuffersize: integer): boolean"
             ,SteamwrapGetCurrentBetaName);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapMarkContentCorrupt(ismissingfilesonly: boolean): boolean",
             SteamwrapMarkContentCorrupt);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SteamwrapGetInstalledDepots(appid: integer; var depots: integer; maxdepots: integer): integer"
             ,SteamwrapGetInstalledDepots);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SteamwrapGetAppInstallDir(appid: integer; var folder: string; folderpbuffersize: integer): integer"
             ,SteamwrapGetAppInstallDir);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapIsAppInstalled(appid: integer): boolean",
             SteamwrapIsAppInstalled);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SteamwrapGetAppOwner(var steamid: pointer)",SteamwrapGetAppOwner);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapGetLaunchQueryParam(var key: string): string",
             SteamwrapGetLaunchQueryParam);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapAppListGetNumInstalledApps: integer",
             SteamwrapAppListGetNumInstalledApps);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SteamwrapAppListGetInstalledApps(var appid: integer; unmaxappids: integer): integer"
             ,SteamwrapAppListGetInstalledApps);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SteamwrapAppListGetAppName(nappid: integer; var name: string; namemax: integer): integer"
             ,SteamwrapAppListGetAppName);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SteamwrapAppListGetAppInstallDir(nappid: integer; var directory: string; namemax: integer): integer"
             ,SteamwrapAppListGetAppInstallDir);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamwrapAppListGetAppBuildId(nappid: integer): integer",
             SteamwrapAppListGetAppBuildId);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamIsWorkshopPrepared: boolean",SteamIsWorkshopPrepared);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamIsWorkshopDownloading: boolean",SteamIsWorkshopDownloading);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamIsWorkshopUploading: boolean",SteamIsWorkshopUploading);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamPrepareWorkshop(const loading, autoupdate: boolean): boolean",
             SteamPrepareWorkshop);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamLoadWorkshopItems: integer",SteamLoadWorkshopItems);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SteamWorkshopCallback(const smhnd: integer; const onrequestugcdetails, oncreateitem, onsubmititemupdate, ongetitemupdateprogress, onworkshopautoupdate: string)"
             ,SteamWorkshopCallback);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamSyncWorkshopItems(const parser: integer): integer",
             SteamSyncWorkshopItems);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamGetWorkshopAutoupdate: boolean",SteamGetWorkshopAutoupdate);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SteamSetWorkshopAutoupdate(const val: boolean)",
             SteamSetWorkshopAutoupdate);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamGetWorkshopNumsloaded: integer",SteamGetWorkshopNumsloaded);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamGetWorkshopNumsubscribed: integer",
             SteamGetWorkshopNumsubscribed);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamGetWorkshopCreate: integer",SteamGetWorkshopCreate);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamGetWorkshopUpload: integer",SteamGetWorkshopUpload);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamGetWorkshopHandle: integer",SteamGetWorkshopHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamGetWorkshopUpdStatus: integer",SteamGetWorkshopUpdStatus);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamGetWorkshopUpdBytesDone: integer",SteamGetWorkshopUpdBytesDone)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1," function SteamGetWorkshopUpdBytesTotal: integer",
             SteamGetWorkshopUpdBytesTotal);
  return 1;
}


// --- FUN_006f8e78  @006f8e78  body=102  c=1/1 ---
//   callees: _System_LStrAsg
//   callers: SteamwrapGetConnectedUniverse


void FUN_006f8e78(uint param_1,char **param_2)

{
  switch(param_1 & 0x7f) {
  case 0:
    _System_LStrAsg(param_2,"UniverseInvalid");
    return;
  case 1:
    _System_LStrAsg(param_2,"UniversePublic");
    return;
  case 2:
    _System_LStrAsg(param_2,"UniverseBeta");
    return;
  case 3:
    _System_LStrAsg(param_2,"UniverseInternal");
    return;
  case 4:
    _System_LStrAsg(param_2,"UniverseDev");
    return;
  case 5:
    _System_LStrAsg(param_2,"UniverseM");
  }
  return;
}


