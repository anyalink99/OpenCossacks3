library GameTemplateBodies241;
uses
  GB00864AEC_P14,
  GB005F5BD8_P14,
  GB008214D8_P14,
  GB00402ECC_Q3,
  GB00403374_Q3,
  GB004033EC_Q3,
  GB00403490_Q3,
  GB004035D4_Q3,
  GB00403A0C_Q3,
  GB00403A28_Q3,
  GB00403D98_Q3,
  GB00403FB8_Q3,
  GB004044A4_Q3,
  GB004044D8_Q3,
  GB0040489C_Q3,
  GB00404980_Q3,
  GB004049A4_Q3,
  GB004049BC_Q3,
  GB004049D0_Q3,
  GB00404A04_Q3,
  GB00404A48_Q3,
  GB004050C0_Q3,
  GB004051A8_Q3,
  GB00405350_Q3,
  GB0040535C_Q3,
  GB00405960_Q3,
  GB00405AF8_Q3,
  GB00405B38_Q3,
  GB00405B48_Q3,
  GB00405B60_Q3,
  GB00406154_Q3,
  GB00406184_Q3,
  GB00406218_Q3,
  GB00406368_Q3,
  GB004063B0_Q3,
  GB00406B84_Q3,
  GB00406B94_Q3,
  GB00406B9C_Q3,
  GB00419B00_Q3,
  GB0041BC14_Q3,
  GB0041E1C8_Q3,
  GB0041E1DC_Q3,
  GB0041E1F0_Q3,
  GB00420974_Q3,
  GB00420980_Q3,
  GB0042098C_Q3,
  GB00420998_Q3,
  GB004209A4_Q3,
  GB004209B4_Q3,
  GB004209C4_Q3,
  GB004209D4_Q3,
  GB004209E4_Q3,
  GB004209F4_Q3,
  GB00420EF0_Q3,
  GB00420FEC_Q3,
  GB0042101C_Q3,
  GB00421090_Q3,
  GB00421870_Q3,
  GB004218B0_Q3,
  GB004218F0_Q3,
  GB00421968_Q3,
  GB00421990_Q3,
  GB00689F04_RA1;
var Keep: array[0..63] of Pointer;
begin
  Keep[0] := @GB00864AEC_P14.TXDWSState.Execute;
  Keep[1] := @GB005F5BD8_P14.TXGuiListBox.InsertItemW;
  Keep[2] := @GB008214D8_P14.TXSpacePartition.BuildSectors;
  Keep[3] := @GB00402ECC_Q3._ReallocMem;
  Keep[4] := @GB00403374_Q3._Pos;
  Keep[5] := @GB004033EC_Q3.Set8087CW;
  Keep[6] := @GB00403490_Q3._AbstractError;
  Keep[7] := @GB004035D4_Q3.TextOpen;
  Keep[8] := @GB00403A0C_Q3._RandInt;
  Keep[9] := @GB00403A28_Q3._RandExt;
  Keep[10] := @GB00403D98_Q3._WriteBytes;
  Keep[11] := @GB00403FB8_Q3._ValExt;
  Keep[12] := @GB004044A4_Q3._FpuInit;
  Keep[13] := @GB004044D8_Q3.TObject.ClassNameIs;
  Keep[14] := @GB0040489C_Q3.TObject.FieldAddress;
  Keep[15] := @GB00404980_Q3.NotifyNonDelphiException;
  Keep[16] := @GB004049A4_Q3.NotifyExcept;
  Keep[17] := @GB004049BC_Q3.NotifyOnExcept;
  Keep[18] := @GB004049D0_Q3.NotifyAnyExcept;
  Keep[19] := @GB00404A04_Q3.NotifyExceptFinally;
  Keep[20] := @GB00404A48_Q3.NotifyUnhandled;
  Keep[21] := @GB004050C0_Q3._InitResStrings;
  Keep[22] := @GB004051A8_Q3.ExitDll;
  Keep[23] := @GB00405350_Q3._RunError;
  Keep[24] := @GB0040535C_Q3._Assert;
  Keep[25] := @GB00405960_Q3._LStrDelete;
  Keep[26] := @GB00405AF8_Q3._WriteLString;
  Keep[27] := @GB00405B38_Q3.WStrSet;
  Keep[28] := @GB00405B48_Q3._WStrClr;
  Keep[29] := @GB00405B60_Q3._WStrArrayClr;
  Keep[30] := @GB00406154_Q3._InitializeRecord;
  Keep[31] := @GB00406184_Q3._InitializeArray;
  Keep[32] := @GB00406218_Q3._Initialize;
  Keep[33] := @GB00406368_Q3._AddRefRecord;
  Keep[34] := @GB004063B0_Q3._AddRefArray;
  Keep[35] := @GB00406B84_Q3.CopyArray;
  Keep[36] := @GB00406B94_Q3.FinalizeArray;
  Keep[37] := @GB00406B9C_Q3.DynArrayClear;
  Keep[38] := @GB00419B00_Q3._VarClr;
  Keep[39] := @GB0041BC14_Q3._VarToBool;
  Keep[40] := @GB0041E1C8_Q3._VarFromReal;
  Keep[41] := @GB0041E1DC_Q3._VarFromTDateTime;
  Keep[42] := @GB0041E1F0_Q3._VarFromCurr;
  Keep[43] := @GB00420974_Q3._VarAdd;
  Keep[44] := @GB00420980_Q3._VarSub;
  Keep[45] := @GB0042098C_Q3._VarMul;
  Keep[46] := @GB00420998_Q3._VarRDiv;
  Keep[47] := @GB004209A4_Q3._VarCmpEQ;
  Keep[48] := @GB004209B4_Q3._VarCmpNE;
  Keep[49] := @GB004209C4_Q3._VarCmpLT;
  Keep[50] := @GB004209D4_Q3._VarCmpLE;
  Keep[51] := @GB004209E4_Q3._VarCmpGT;
  Keep[52] := @GB004209F4_Q3._VarCmpGE;
  Keep[53] := @GB00420EF0_Q3.GetPropInfo;
  Keep[54] := @GB00420FEC_Q3.IsStoredProp;
  Keep[55] := @GB0042101C_Q3.GetOrdProp;
  Keep[56] := @GB00421090_Q3.SetOrdProp;
  Keep[57] := @GB00421870_Q3.GetVariantProp;
  Keep[58] := @GB004218B0_Q3.SetVariantProp;
  Keep[59] := @GB004218F0_Q3.GetMethodProp;
  Keep[60] := @GB00421968_Q3.GetInt64Prop;
  Keep[61] := @GB00421990_Q3.SetInt64Prop;
  Keep[62] := @GB00689F04_RA1.sub_00689F04;
  Keep[63] := Pointer(GB008214D8_P14.TC0081ECB4);
end.
