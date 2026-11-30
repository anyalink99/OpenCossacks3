library GameTemplateBodies254;
uses
  GB00430B0C_V2,
  GB00433534_V2,
  GB0045CF0C_V2,
  GB00479ABC_V2,
  GB0047A3BC_V2,
  GB0047D600_V2,
  GB0047D7D0_V2,
  GB004809BC_V2,
  GB00480E20_V2,
  GB00485E80_V2;
var Keep: array[0..10] of Pointer;
begin
  Keep[0] := @GB00430B0C_V2.GetHashCode;
  Keep[1] := @GB00433534_V2.ByteSwapColors;
  Keep[2] := @GB0045CF0C_V2.TToolBar.WrapButtons;
  Keep[3] := @GB00479ABC_V2.TCustomDockForm.Create;
  Keep[4] := @GB0047A3BC_V2.TScreen.DestroyCursors;
  Keep[5] := @GB0047D600_V2.TApplication.ActivateHint;
  Keep[6] := @GB0047D7D0_V2.TApplication.ActivateHint;
  Keep[7] := @GB004809BC_V2.Error;
  Keep[8] := @GB00480E20_V2.IterateMenus;
  Keep[9] := @GB00485E80_V2.StripHotkey;
  Keep[10] := Pointer(GB00479ABC_V2.TCustomDockForm);
end.
