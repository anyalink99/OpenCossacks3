unit GB004ED264;
interface
type
TA = class(TObject)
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
  class function V30: Integer; virtual; abstract;
  procedure w13; virtual; abstract;
  procedure w14; virtual; abstract;
  procedure w15; virtual; abstract;
  function V40(I: Integer): Integer; virtual; abstract;
end;
TX = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: TA;
  function sub_004ED264: Boolean;
end;
implementation
function TX.sub_004ED264: Boolean;
begin
  Result := F24.V40(F24.V30) <> 0;
end;
end.
