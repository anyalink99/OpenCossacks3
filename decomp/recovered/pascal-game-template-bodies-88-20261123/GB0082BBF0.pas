unit GB0082BBF0;
{$G+}
interface
uses GC0082BBF0;
type
TVec4 = record X, Y, Z, W: Single; end;
TA = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TVec3;
end;
TB = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TVec3;
end;
TQ = class(TObject)
  Pad0: array[0..$38-5] of Byte;
  F38: TB;
  Pad1: array[0..$44-$3C-1] of Byte;
  F44: TA;
end;
TX = class(TObject)
  F4: TQ;
  Pad0: array[0..$48-9] of Byte;
  F48: TVec3;
  procedure sub_0082BBF0;
end;
function dep_004A257C(const A, B: TVec3): TVec4;
function dep_004A215C(const W: TVec4): TVec3;
function dep_004A31FC(const V: TVec3): Single;
procedure dep_004A328C(var V: TVec3);
implementation
function dep_004A257C(const A, B: TVec3): TVec4; begin end;
function dep_004A215C(const W: TVec4): TVec3; begin end;
function dep_004A31FC(const V: TVec3): Single; begin Result := 0; end;
procedure dep_004A328C(var V: TVec3); begin end;
procedure TX.sub_0082BBF0;
begin
  F48 := dep_004A215C(dep_004A257C(F4.F44.F1C, F4.F38.F30));
  F48.Y := 0;
  if dep_004A31FC(F48) > dep_008F5CC4 then
    dep_004A328C(F48)
  else
    F48 := dep_008F4A68;
end;
end.
