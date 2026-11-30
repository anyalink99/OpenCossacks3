unit GB005F3230_R2c;
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
TVec4 = record X, Y, Z, W: Single; end;
TQ = class(TObject)
  function dep_004CA428: TVec4;
end;
TA4 = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: Pointer;
end;
TA = class(TObject)
  F4: TA4;
end;
TOb = class(TObject)
  Pad0: array[0..$48-5] of Byte;
  F48: TVec3;
  Pad54: array[0..$164-$54-1] of Byte;
  F164: TQ;
  function dep_007B049C(X, Z: Single): TA;
end;
TX = class(TObject)
  Pad0: array[0..$188-5] of Byte;
  F188: TOb;
  F18C: TQ;
  Pad190: array[0..$19C-$190-1] of Byte;
  F19C: Single;
  function sub_005F3230: TVec3;
end;
var dep_008FC308: PVec3;
procedure dep_007175F0(P: Pointer; var S: Single);
function dep_004A215C(const L: TVec4): TVec3;
implementation
function TQ.dep_004CA428: TVec4; begin end;
function TOb.dep_007B049C(X, Z: Single): TA; begin Result := nil; end;
procedure dep_007175F0(P: Pointer; var S: Single); begin end;
function dep_004A215C(const L: TVec4): TVec3; begin end;
function TX.sub_005F3230: TVec3;
begin
  Result := dep_008FC308^;
  if F188 <> nil then begin
    if F188.F164 = nil then begin
      Result := F188.F48;
      dep_007175F0(F188.dep_007B049C(Result.X, Result.Z).F4.F34, Result.Y);
    end else
      Result := dep_004A215C(F188.F164.dep_004CA428);
  end else begin
    if F18C = nil then Exit;
    Result := dep_004A215C(F18C.dep_004CA428);
  end;
  Result.Y := Result.Y + F19C;
end;
end.
