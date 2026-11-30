library GameTemplateBodies296;
uses
  GB004173C0_OUT2,
  GB00417454_OUT2,
  GB004174F0_OUT2,
  GB0041731C_FC;
var Keep: array[0..3] of Pointer;
begin
  Keep[0] := @GB004173C0_OUT2.FillChar_MMX;
  Keep[1] := @GB00417454_OUT2.FillChar_IA32;
  Keep[2] := @GB004174F0_OUT2.FillChar_SSE;
  Keep[3] := @GB0041731C_FC.FillChar_SSE;
end.
