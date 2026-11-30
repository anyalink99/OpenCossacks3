library GameTemplateBodies261;
uses
  GB0048EE00_V2,
  GB0052F26C_G1,
  GB008D3F08_G6,
  GB008D3F4C_G6;
var Keep: array[0..3] of Pointer;
begin
  Keep[0] := @GB0048EE00_V2.TWinControl.ContainsControl;
  Keep[1] := @GB0052F26C_G1.TX.sub_0052F26C;
  Keep[2] := @GB008D3F08_G6.StrEndW;
  Keep[3] := @GB008D3F4C_G6.StrScanW;
end.
