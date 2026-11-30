library GameTemplateBodies258;
uses
  GB004014C4_VRV1,
  GB004015AC_VRV1,
  GB00401668_VRV1,
  GB00401990_VRV1,
  GB00401AF4_VRV1,
  GB00401CCC_VRV1,
  GB00401F38_VRV1,
  GB00402004_VRV1,
  GB004020BC_VRV1,
  GB004023A8_VRV1,
  GB00402528_VRV1,
  GB00402AB0_VRV1,
  GB00402E7C_VRV1,
  GB00403310_VRV1,
  GB004044D8_VRV1,
  GB004045D8_VRV1,
  GB004055F8_VRV1,
  GB00405CA0_VRV1,
  GB00405DF0_VRV1,
  GB00406000_VRV1,
  GB00406BA4_VRV1,
  GB0040743C_VRV1,
  GB00407704_VRV1,
  GB00411CD8_VRV1,
  GB00412A40_VRV1,
  GB0047A798_VRV1,
  GB00484D5C_VRV1,
  GB00401550_VRV2,
  GB004015E0_VRV2,
  GB004018D0_VRV2,
  GB00401A4C_VRV2,
  GB00401C38_VRV2,
  GB00401EA4_VRV2,
  GB00401F7C_VRV2,
  GB0040207C_VRV2,
  GB00402178_VRV2,
  GB004023E0_VRV2,
  GB004028AC_VRV2,
  GB004032A8_VRV2,
  GB00405628_VRV2,
  GB00405C70_VRV2,
  GB00405D90_VRV2,
  GB004060EC_VRV2,
  GB00406D7C_VRV2,
  GB00407598_VRV2,
  GB0040BC78_VRV2,
  GB00411A14_VRV2,
  GB0047339C_VRV2,
  GB0047D610_VRV2,
  GB00419C98_VRV2,
  GB00412944_VRV2,
  GB004044C4_VRV2,
  GB00404500_VRV2,
  GB00404580_VRV2,
  GB004046C8_VRV2;
var Keep: array[0..55] of Pointer;
begin
  Keep[0] := @GB004014C4_VRV1.GetBlockDesc;
  Keep[1] := @GB004015AC_VRV1.DeleteBlock;
  Keep[2] := @GB00401668_VRV1.RemoveBlock;
  Keep[3] := @GB00401990_VRV1.Decommit;
  Keep[4] := @GB00401AF4_VRV1.GetCommittedAt;
  Keep[5] := @GB00401CCC_VRV1.InitAllocator;
  Keep[6] := @GB00401F38_VRV1.FindCommitted;
  Keep[7] := @GB00402004_VRV1.FillerSizeBeforeGap;
  Keep[8] := @GB004020BC_VRV1.DecommitFree;
  Keep[9] := @GB004023A8_VRV1.SearchSmallBlocks;
  Keep[10] := @GB00402528_VRV1.SysGetMem;
  Keep[11] := @GB00402AB0_VRV1.SysReallocMem;
  Keep[12] := @GB00402E7C_VRV1._GetMem;
  Keep[13] := @GB00403310_VRV1.ParamStr;
  Keep[14] := @GB004044D8_VRV1.TObject.ClassNameIs;
  Keep[15] := @GB004045D8_VRV1.TObject.CleanupInstance;
  Keep[16] := @GB004055F8_VRV1._LStrFromPChar;
  Keep[17] := @GB00405CA0_VRV1._WStrFromPWChar;
  Keep[18] := @GB00405DF0_VRV1._WStrCat3;
  Keep[19] := @GB00406000_VRV1._WStrInsert;
  Keep[20] := @GB00406BA4_VRV1.DynArraySetLength;
  Keep[21] := @GB0040743C_VRV1.EnumResourceModules;
  Keep[22] := @GB00407704_VRV1.TInterfacedObject.AfterConstruction;
  Keep[23] := @GB00411CD8_VRV1.AnsiStrPos;
  Keep[24] := @GB00412A40_VRV1.TMultiReadExclusiveWriteSynchronizer.BeginRead;
  Keep[25] := @GB0047A798_VRV1.TScreen.GetCursors;
  Keep[26] := @GB00484D5C_VRV1.TMenu.UpdateImage;
  Keep[27] := @GB00401550_VRV2.AddBlockAfter;
  Keep[28] := @GB004015E0_VRV2.MergeBlockAfter;
  Keep[29] := @GB004018D0_VRV2.Commit;
  Keep[30] := @GB00401A4C_VRV2.GetCommitted;
  Keep[31] := @GB00401C38_VRV2.FreeCommitted;
  Keep[32] := @GB00401EA4_VRV2.DeleteFree;
  Keep[33] := @GB00401F7C_VRV2.FillBeforeGap;
  Keep[34] := @GB0040207C_VRV2.FillerSizeAfterGap;
  Keep[35] := @GB00402178_VRV2.InsertFree;
  Keep[36] := @GB004023E0_VRV2.TryHarder;
  Keep[37] := @GB004028AC_VRV2.ResizeInPlace;
  Keep[38] := @GB004032A8_VRV2.ParamCount;
  Keep[39] := @GB00405628_VRV2._LStrFromPWChar;
  Keep[40] := @GB00405C70_VRV2._WStrFromPChar;
  Keep[41] := @GB00405D90_VRV2._WStrCat;
  Keep[42] := @GB004060EC_VRV2._WStrSetLength;
  Keep[43] := @GB00406D7C_VRV2._DynArrayCopyRange;
  Keep[44] := @GB00407598_VRV2.UnregisterModule;
  Keep[45] := @GB0040BC78_VRV2.DoExitProc;
  Keep[46] := @GB00411A14_VRV2.StrNextChar;
  Keep[47] := @GB0047339C_VRV2.SaveFocusState;
  Keep[48] := @GB0047D610_VRV2.GetCursorHeightMargin;
  Keep[49] := @GB00419C98_VRV2.VarArrayCopyForEach;
  Keep[50] := @GB00412944_VRV2.TMultiReadExclusiveWriteSynchronizer.BeginWrite;
  Keep[51] := @GB004044C4_VRV2.TObject.ClassName;
  Keep[52] := @GB00404500_VRV2.TObject.ClassParent;
  Keep[53] := @GB00404580_VRV2.TObject.InitInstance;
  Keep[54] := @GB004046C8_VRV2.TObject.GetInterfaceEntry;
  Keep[55] := Pointer(GB00407704_VRV1.TInterfacedObject);
end.
