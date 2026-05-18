// addr:     00405b48
// name:     FUN_00405b48
// signature: (none)
// body_size: 21
// callers:   FUN_00405bb0, FUN_00406270, FUN_004079ec, FUN_00407a90, FUN_0040c188, FUN_0040ded4, FUN_0040e310, FUN_0040e330, FUN_00419fd4, FUN_0041a22c, FUN_0041a674, FUN_0041b118, FUN_0041b714, FUN_0041bc20, FUN_0041c308, FUN_0041c8a0, FUN_0041ce84, FUN_0041cebc, FUN_0041cef4, FUN_0041d7c4, FUN_0041d88c, FUN_0041e2c0, FUN_00421274, FUN_004212cc, FUN_00421390, FUN_0042a5c0, FUN_0042ad70, FUN_0042b628, FUN_0042ce58, FUN_0042d538, FUN_00467ba0, FUN_0053e138, FUN_0053e4ac, FUN_0053eedc, FUN_0053f068, FUN_0053f3dc, FUN_0053f620, FUN_0053f788, FUN_0053f830, FUN_00540b9c, FUN_00541270, FUN_005deb28, FUN_005dec00, FUN_005dedb4, FUN_005f4e54, FUN_005f5728, FUN_005f5968, FUN_005f5b08, FUN_005f5ca8, FUN_005f5db4, FUN_005f5f04, FUN_006066c8, FUN_00846afc, FUN_0084852c, FUN_00897250, FUN_0089d580, FUN_008d1f24, FUN_008d20bc, FUN_008d22f4, FUN_008d386c, FUN_008d39c0, FUN_008d3ac0, FUN_008d3c88, FUN_008d492c, FUN_008d49b4, FUN_008d4c70, FUN_008d4d60, FUN_008d4de8, FUN_008d5214, FUN_008d5a30, FUN_008d72ec, FUN_008d7438, FUN_008d75bc, FUN_008d7648, FUN_008dca58, FUN_008dcb9c, FUN_008dccb0, FUN_008dd0d0, FUN_008dd378, FUN_008dd5dc, FUN_008dd960, FUN_008dda98, FUN_008ddba0, FUN_008ddc60, FUN_008ddce4, FUN_008de62c, FUN_008de844, FUN_008df08c, FUN_008df208, FUN_008df2c8, FUN_008df6c4, FUN_008df8b4, FUN_008e0504, FUN_008e0d30, FUN_008e0dc4, FUN_008e0fd4, FUN_008e1188, FUN_008e1528, FUN_008e1600, FUN_008e1770, FUN_008e1ff0, FUN_008e2a68, FUN_008e2bd8, FUN_008e2dc4, FUN_008e3274, FUN_008e33dc, FUN_008e38f0, FUN_008e3a88, FUN_008e3ca4, FUN_008e41b0, FUN_008e4518, FUN_008e4d40, FUN_008e503c, FUN_008e53bc, FUN_008e550c, FUN_008e5684, FUN_008e79a8, FUN_008e998c, FUN_008ed914, GetGUIListBoxItemWideValue, GetGUIWrappedWideTextByFont, GetGUIWrappedWideTextFormatByFont, ParserGetWideValueByIndex, ParserGetWideValueByIndexByHandle, ParserGetWideValueByKey, ParserGetWideValueByKeyByHandle, WideStringLoadWideLocaleTableItem, WideStringLoadWideLocaleTableListItemByID, WideStringLoadWideLocaleTableListItemByIndex, WideStringReplace
// callees:   SysFreeString
// ----------------------------------------------------------------------


undefined4 * FUN_00405b48(undefined4 *param_1)

{
  BSTR bstrString;
  
  bstrString = (BSTR)*param_1;
  if (bstrString != (BSTR)0x0) {
    *param_1 = 0;
    SysFreeString(bstrString);
  }
  return param_1;
}

