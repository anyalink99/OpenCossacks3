library GameTemplateBodies253;
uses
  GB004888AC_V2,
  GB005EA648_V2,
  GB005EA654_V2,
  GB005EA684_V2,
  GB005EF818_V2,
  GB005EFA00_V2,
  GB008D7274_V2,
  GB00689D58_G6,
  GB008C3AB8_G6;
var Keep: array[0..9] of Pointer;
begin
  Keep[0] := @GB004888AC_V2.InitWndProc;
  Keep[1] := @GB005EA648_V2.FillDWord;
  Keep[2] := @GB005EA654_V2.StackAlloc;
  Keep[3] := @GB005EA684_V2.StackFree;
  Keep[4] := @GB005EF818_V2.TSparsePointerArray.ForAll;
  Keep[5] := @GB005EFA00_V2.TSparseList.ForAll;
  Keep[6] := @GB008D7274_V2.TWideStrings.Error;
  Keep[7] := @GB00689D58_G6.sub_00689D58;
  Keep[8] := @GB008C3AB8_G6.sub_008C3AB8;
  Keep[9] := Pointer(GB008D7274_V2.TWideStrings);
end.
