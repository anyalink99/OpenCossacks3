library GameTemplateBodies307;
uses
  GB00414164_O1,
  GB00414458_O1,
  GB00414674_FC,
  GB00414708_FC,
  GB00414754_FC,
  GB0041478C_FC,
  GB004147C4_FC,
  GB004147FC_FC,
  GB00414834_FC,
  GB00415720_FC;
var Keep: array[0..9] of Pointer;
begin
  Keep[0] := @GB00414164_O1.Forwards_SSE;
  Keep[1] := @GB00414458_O1.Forwards_SSE2;
  Keep[2] := @GB00414674_FC.Forwards_SSE3;
  Keep[3] := @GB00414708_FC.Backwards_SSE3;
  Keep[4] := @GB00414754_FC.MoveJOH_IA32;
  Keep[5] := @GB0041478C_FC.MoveJOH_MMX;
  Keep[6] := @GB004147C4_FC.MoveJOH_SSE;
  Keep[7] := @GB004147FC_FC.MoveJOH_SSE2;
  Keep[8] := @GB00414834_FC.MoveJOH_SSE3;
  Keep[9] := @GB00415720_FC.LowerCase_MMX;
end.
