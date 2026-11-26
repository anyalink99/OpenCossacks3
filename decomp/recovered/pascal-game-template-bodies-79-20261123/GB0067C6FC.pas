unit GB0067C6FC;
interface
type
TPoint = record X, Y: Integer; end;
TF = class(TObject)
  function dep_0048B64C(const P: TPoint): TPoint;
end;
TM = class(TObject)
  Pad0: array[0..$44-$4-1] of Byte;
  F44: TF;
end;
TS = class(TObject)
  function dep_0047A1D0: Integer;
  function dep_0047A1C4: Integer;
end;
var dep_008FC6AC: ^TM; dep_008FCD5C: ^TS;
procedure sub_0067C6FC(X, Y: Integer); stdcall;
function dep_00423680(X, Y: Integer): TPoint;
function dep_004A6A5C(S: Single): Integer;
procedure dep_00408EFC(F: Cardinal; X, Y: Integer; D, E: Cardinal); stdcall;
implementation
function TF.dep_0048B64C(const P: TPoint): TPoint; begin Result.X := 0; end;
function TS.dep_0047A1D0: Integer; begin Result := 0; end;
function TS.dep_0047A1C4: Integer; begin Result := 0; end;
function dep_00423680(X, Y: Integer): TPoint; begin Result.X := 0; end;
function dep_004A6A5C(S: Single): Integer; begin Result := 0; end;
procedure dep_00408EFC(F: Cardinal; X, Y: Integer; D, E: Cardinal); stdcall; begin end;
procedure sub_0067C6FC(X, Y: Integer); stdcall;
begin
  X := dep_004A6A5C(dep_008FC6AC^.F44.dep_0048B64C(dep_00423680(X, Y)).X * 65535 / dep_008FCD5C^.dep_0047A1D0);
  Y := dep_004A6A5C(dep_008FC6AC^.F44.dep_0048B64C(dep_00423680(X, Y)).Y * 65535 / dep_008FCD5C^.dep_0047A1C4);
  dep_00408EFC($8001, X, Y, 0, 0);
end;
end.
