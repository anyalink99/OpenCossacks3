unit GB005F3230;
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
  procedure sub_005F3230(var V: TVec3);
end;
var dep_008FC308: PVec3;
procedure dep_007175F0(P: Pointer; var S: Single);
procedure dep_004A215C(const L: TVec4; var V: TVec3);
implementation
function TQ.dep_004CA428: TVec4; begin end;
function TOb.dep_007B049C(X, Z: Single): TA; begin Result := nil; end;
procedure dep_007175F0(P: Pointer; var S: Single); begin end;
procedure dep_004A215C(const L: TVec4; var V: TVec3); begin end;
procedure TX.sub_005F3230(var V: TVec3);
var O: TOb; Q: TQ;
begin
  Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self;
  V := dep_008FC308^;
  O := F188;
  if O <> nil then begin
    Q := O.F164;
    if Q = nil then begin
      V := O.F48;
      dep_007175F0(O.dep_007B049C(V.X, V.Z).F4.F34, V.Y);
    end else
      dep_004A215C(Q.dep_004CA428, V);
  end else begin
    O := TOb(F18C);
    if O = nil then Exit;
    dep_004A215C(TQ(O).dep_004CA428, V);
  end;
  V.Y := V.Y + F19C;
end;
end.
