library GameTemplateBodies264;
uses
  GB00413F2C_G1,
  GB004141F4_G1,
  GB004144EC_G1,
  GB004255B0_V1,
  GB004255DC_V1;
var Keep: array[0..4] of Pointer;
begin
  Keep[0] := @GB00413F2C_G1.Backwards_MMX;
  Keep[1] := @GB004141F4_G1.Backwards_SSE;
  Keep[2] := @GB004144EC_G1.Backwards_SSE2;
  Keep[3] := @GB004255B0_V1.TBits.SetBit;
  Keep[4] := @GB004255DC_V1.TBits.GetBit;
end.
