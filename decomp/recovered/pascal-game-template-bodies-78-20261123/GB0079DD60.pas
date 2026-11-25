unit GB0079DD60;
interface
type
T5C = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: Byte;
end;
T34b = class(TObject)
  Pad0: array[0..87] of Byte;
  F5C: T5C;
end;
T4b = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: T34b;
end;
T10 = class(TObject)
  F4: T4b;
end;
T34 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: T10;
  function dep_0079AF6C: Integer;
end;
TSz = class(TObject)
  F4: Integer;
  F8: Integer;
end;
T38 = class(TObject)
  F4: TSz;
  function dep_0084A958(X, Y: Integer): Boolean;
end;
TX = class(TObject)
  Pad0: array[0..35] of Byte;
  F28: Single;
  Pad1: array[0..3] of Byte;
  F30: Single;
  F34: T34;
  F38: T38;
  function sub_0079DD60: Boolean;
end;
function dep_0050FBB4(V, Lo, Hi: Single): Boolean;
function dep_004A6AA0(V: Single): Integer;
implementation
function T34.dep_0079AF6C: Integer; begin Result := 0; end;
function T38.dep_0084A958(X, Y: Integer): Boolean; begin Result := False; end;
function dep_0050FBB4(V, Lo, Hi: Single): Boolean; begin Result := False; end;
function dep_004A6AA0(V: Single): Integer; begin Result := 0; end;
function TX.sub_0079DD60: Boolean;
var W, H: Integer; SX, SY: Single;
begin
  Result := False;
  if F34.dep_0079AF6C = 0 then begin
    Result := True;
    Exit;
  end;
  W := F38.F4.F4;
  H := F38.F4.F8;
  SX := W / Sqrt(F34.F10.F4.F34.F5C.F14);
  SY := H / Sqrt(F34.F10.F4.F34.F5C.F14);
  if not (dep_0050FBB4(F28, -SX / 2, SX / 2) and dep_0050FBB4(F30, -SY / 2, SY / 2)) then
    Result := True;
  if not F38.dep_0084A958(dep_004A6AA0(2 * F28 + W div 2), dep_004A6AA0(2 * F30 + H div 2)) then
    Result := True;
end;
end.
