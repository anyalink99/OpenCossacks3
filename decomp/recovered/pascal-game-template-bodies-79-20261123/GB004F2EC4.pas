unit GB004F2EC4;
{$G+}
interface
uses GC004F2EC4;
type
TEv = procedure of object;
TD004F2B70 = class(TObject)
  Pad0: array[0..$10-$4-1] of Byte;
  F10: TEv;
  constructor dep_004F2B70(AOwner: TObject);
  procedure dep_004F2D18(const A, B: TVec3; const C: TVec4; const D: TVec2);
end;
TD004F2B70C = class of TD004F2B70;
TP004F2EC4 = class(TObject)
  constructor Create(AOwner: TObject);
end;
{$A1}
TV004F2EC4 = class(TP004F2EC4)
  Pad0: array[0..$A8-$4-1] of Byte;
  FA8: TD004F2B70;
  FAC: Byte;
  FAD: Byte;
  Pad1: array[0..$B0-$AE-1] of Byte;
  FB0: Single;
  procedure dep_004F2FD0;
  constructor Create(AOwner: TObject);
end;
{$A8}
var
  dep_004F296C: TD004F2B70C;
implementation
constructor TD004F2B70.dep_004F2B70(AOwner: TObject); begin end;
procedure TD004F2B70.dep_004F2D18(const A, B: TVec3; const C: TVec4; const D: TVec2); begin end;
constructor TP004F2EC4.Create(AOwner: TObject); begin end;
procedure TV004F2EC4.dep_004F2FD0; begin end;
constructor TV004F2EC4.Create(AOwner: TObject);
begin
  inherited Create(AOwner);
  FA8 := dep_004F296C.dep_004F2B70(Self);
  FA8.dep_004F2D18(dep_008F4A68, dep_008F4A80, dep_008F4B04, dep_008F4A60);
  FA8.dep_004F2D18(dep_008F4A74, dep_008F4A80, dep_008F4B04, dep_008F4A60);
  FA8.dep_004F2D18(dep_008F4A80, dep_008F4A80, dep_008F4B04, dep_008F4A60);
  FA8.F10 := dep_004F2FD0;
  FB0 := -1;
  FAD := 3;
end;
end.
