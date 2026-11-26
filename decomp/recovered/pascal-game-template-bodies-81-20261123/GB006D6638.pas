unit GB006D6638;
interface
type
TX = class(TObject)
  Pad0: array[0..$2C-5] of Byte;
  F2C: Single;
  F30: Single;
  F34: Single;
  F38: Single;
  function dep_004CC5C8: Pointer;
  function dep_006D6424(A: TObject): Single;
  function sub_006D6638(A: TObject): Single;
end;
function dep_004A2B6C(A, B, C: Single): Single;
function dep_004A6E64(A, B, C: Single): Single;
implementation
function TX.dep_004CC5C8: Pointer; begin Result := nil; end;
function TX.dep_006D6424(A: TObject): Single; begin Result := 0; end;
function dep_004A2B6C(A, B, C: Single): Single; begin Result := 0; end;
function dep_004A6E64(A, B, C: Single): Single; begin Result := 0; end;
function TX.sub_006D6638(A: TObject): Single;
var T, U: Single;
begin
  if (dep_004CC5C8 <> nil) and (A <> nil) then begin
    T := dep_006D6424(A);
    if T > F38 then
      T := F38;
    U := (T - F34) / (F38 - F34);
    Result := dep_004A6E64(dep_004A2B6C(F2C, F30, U), F2C, F30);
  end else
    Result := F30;
end;
end.
