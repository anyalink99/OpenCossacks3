unit GB007B658C;
interface
type
TVec3 = record X, Y, Z: Single; end;
TX = class(TObject)
  Pad0: array[0..$48-5] of Byte;
  F48: TVec3;
  procedure dep_007B3C28;
  function dep_007B59C0(const A, B: TVec3; Q: Integer; F: Single): Boolean;
  function sub_007B658C(P: TX; Q: Integer): Boolean;
end;
implementation
procedure TX.dep_007B3C28; begin end;
function TX.dep_007B59C0(const A, B: TVec3; Q: Integer; F: Single): Boolean; begin Result := False; end;
function TX.sub_007B658C(P: TX; Q: Integer): Boolean;
var A, B: TVec3;
begin
  Result := False;
  if P <> nil then begin
    dep_007B3C28;
    P.dep_007B3C28;
    A := F48;
    B := P.F48;
    if Q <> 0 then
      Result := dep_007B59C0(A, B, Q, 1);
  end;
end;
end.
