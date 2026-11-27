library GameTemplateBodies116;
uses
  GB0040D754,
  GB0040D728,
  GB0040D77C,
  GB00411B90,
  GB00411DE0,
  GB0047353C,
  GB00412BE4,
  GB0047A434,
  GB00411D98,
  GB008B0674,
  GB008B0654,
  GB008B3678,
  GB008B8460,
  GB008B85B8,
  GB008BC510,
  GB0040C38C,
  GB00473718,
  GB0040C240,
  GB0040C4A0,
  GB0047B1E4,
  GB00412618,
  GB00411CD8,
  GB00455508;
var Keep: array[0..22] of Pointer;
begin
  Keep[0] := @GB0040D754.StrPLCopy;
  Keep[1] := @GB0040D728.StrPCopy;
  Keep[2] := @GB0040D77C.StrCat;
  Keep[3] := @GB00411B90.AnsiPos;
  Keep[4] := @GB00411DE0.AnsiStrScan;
  Keep[5] := @GB0047353C.EnableTaskWindows;
  Keep[6] := @GB00412BE4.Supports;
  Keep[7] := @GB0047A434.TScreen.DeleteCursor;
  Keep[8] := @GB00411D98.AnsiStrRScan;
  Keep[9] := @GB008B0674.TSE.SetCaretY;
  Keep[10] := @GB008B0654.TSE.SetCaretX;
  Keep[11] := @GB008B3678.TSE.GetCanUndo;
  Keep[12] := @GB008B8460.TSE.M8460;
  Keep[13] := @GB008B85B8.TSE.M85B8;
  Keep[14] := @GB008BC510.TSE.GetPositionOfMouse;
  Keep[15] := @GB0040C38C.AnsiExtractQuotedStr;
  Keep[16] := @GB00473718.sub_00473718;
  Keep[17] := @GB0040C240.AnsiQuotedStr;
  Keep[18] := @GB0040C4A0.AdjustLineBreaks;
  Keep[19] := @GB0047B1E4.TX.Create;
  Keep[20] := @GB00412618.FreeTerminateProcs;
  Keep[21] := @GB00411CD8.AnsiStrPos;
  Keep[22] := @GB00455508.TListItems.AddItem;
end.
