unit GB0057D220;
//SYM TX.sub_0057D220
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TRA = record P, Q: Integer; end;
TQ = class(TObject) procedure dep_004D1F78(const V: TVec4; const A: TRA; B: Integer); end;
TX = class(TObject)
  Pad0: array[0..$3C-5] of Byte;
  F3C: Boolean;
  function dep_0057CDF4: Integer;
  function dep_0057C968: TQ;
  procedure sub_0057D220(X, Y: Integer; const A: TRA);
end;
function dep_004A225C(A, B, C, D: Single): TVec4;
implementation
procedure TQ.dep_004D1F78(const V: TVec4; const A: TRA; B: Integer); begin end;
function TX.dep_0057CDF4: Integer; begin Result := 0; end;
function TX.dep_0057C968: TQ; begin Result := nil; end;
function dep_004A225C(A, B, C, D: Single): TVec4; begin end;
procedure TX.sub_0057D220(X, Y: Integer; const A: TRA);
var L: TVec4;
begin
  if F3C then
    Y := dep_0057CDF4 - Y;
  L := dep_004A225C(X, Y, 0, 0);
  if dep_0057C968 <> nil then
    dep_0057C968.dep_004D1F78(L, A, 0);
end;
end.
