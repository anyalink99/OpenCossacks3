unit GB004C9F04;
interface
type
TB = class(TObject)
  procedure w0; virtual; abstract;
  procedure w1; virtual; abstract;
  procedure w2; virtual; abstract;
  procedure w3; virtual; abstract;
  procedure w4; virtual; abstract;
  procedure w5; virtual; abstract;
  procedure w6; virtual; abstract;
  procedure w7; virtual; abstract;
  procedure w8; virtual; abstract;
  procedure w9; virtual; abstract;
  procedure w10; virtual; abstract;
  constructor Create(P: Pointer); virtual;
end;
TBC = class of TB;
TX = class(TObject)
  procedure w0; virtual; abstract;
  procedure w1; virtual; abstract;
  procedure w2; virtual; abstract;
  procedure w3; virtual; abstract;
  procedure w4; virtual; abstract;
  procedure w5; virtual; abstract;
  procedure w6; virtual; abstract;
  procedure w7; virtual; abstract;
  procedure w8; virtual; abstract;
  procedure w9; virtual; abstract;
  procedure w10; virtual; abstract;
  procedure w11; virtual; abstract;
  procedure w12; virtual; abstract;
  procedure w13; virtual; abstract;
  procedure w14; virtual; abstract;
  procedure w15; virtual; abstract;
  procedure w16; virtual; abstract;
  procedure w17; virtual; abstract;
  procedure w18; virtual; abstract;
  procedure w19; virtual; abstract;
  procedure w20; virtual; abstract;
  procedure w21; virtual; abstract;
  procedure w22; virtual; abstract;
  procedure w23; virtual; abstract;
  procedure w24; virtual; abstract;
  procedure w25; virtual; abstract;
  procedure w26; virtual; abstract;
  procedure w27; virtual; abstract;
  procedure w28; virtual; abstract;
  procedure w29; virtual; abstract;
  procedure w30; virtual; abstract;
  procedure V7C(A: Integer; O: TB); virtual; abstract;
  function sub_004C9F04(C: TBC): TB;
end;
implementation
constructor TB.Create(P: Pointer); begin end;
function TX.sub_004C9F04(C: TBC): TB;
var R: TB;
begin
  Self := Self; Self := Self;
  R := C.Create(nil);
  V7C(0, R);
  Result := R;
end;
end.
