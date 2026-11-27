unit GB008594F0;
interface
type
TVec2 = record X, Y: Single; end;
TVec3 = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
TMat4 = array[0..15] of Single;
TGL = class(TObject)
  procedure dep_004C1094(L: Integer; I: Integer);
  procedure dep_004C1080(L: Integer; V: Single);
  procedure dep_004C10A0(L: Integer; const V: TVec2);
  procedure dep_004C10B0(L: Integer; const V: TVec3);
  procedure dep_004C10C4(L: Integer; const V: TVec4);
  procedure dep_004C10DC(L: Integer; const M: TMat4);
end;
TF4 = class(TObject)
  F4: TGL;
end;
TF64 = class(TObject)
  Pad0: array[0..$10C-5] of Byte;
  F10C: Integer;
  procedure dep_0088FA48(K: Byte);
end;
TP = record
  Pad0: array[0..$64-1] of Byte;
  F64: TF64;
end;
TV008594F0 = class(TObject)
  F4: TF4;
  F8: Byte;
  Pad0: array[0..6] of Byte;
  F10: record case Integer of 0: (V: TVec4); 1: (M: TMat4); end;
  F50: Boolean;
  Pad1: array[0..2] of Byte;
  F54: Integer;
  Pad2: array[0..1] of Byte;
  F5A: Boolean;
  function dep_00859170: Integer;
  procedure sub_008594F0(var P: TP);
end;
function dep_004A6A5C(V: Single): Integer;
function dep_004A211C(X, Y: Single): TVec2;
function dep_004A2144(X, Y, Z: Single): TVec3;
implementation
procedure TGL.dep_004C1094(L: Integer; I: Integer); begin end;
procedure TGL.dep_004C1080(L: Integer; V: Single); begin end;
procedure TGL.dep_004C10A0(L: Integer; const V: TVec2); begin end;
procedure TGL.dep_004C10B0(L: Integer; const V: TVec3); begin end;
procedure TGL.dep_004C10C4(L: Integer; const V: TVec4); begin end;
procedure TGL.dep_004C10DC(L: Integer; const M: TMat4); begin end;
procedure TF64.dep_0088FA48(K: Byte); begin end;
function TV008594F0.dep_00859170: Integer; begin Result := 0; end;
function dep_004A6A5C(V: Single): Integer; begin Result := 0; end;
function dep_004A211C(X, Y: Single): TVec2; begin end;
function dep_004A2144(X, Y, Z: Single): TVec3; begin end;
procedure TV008594F0.sub_008594F0(var P: TP);
begin
  case F8 of
    0: if dep_00859170 >= 0 then F4.F4.dep_004C1094(F54, dep_004A6A5C(F10.V.X));
    1: if dep_00859170 >= 0 then F4.F4.dep_004C1080(F54, F10.V.X);
    2: if dep_00859170 >= 0 then F4.F4.dep_004C10A0(F54, dep_004A211C(F10.V.X, F10.V.Y));
    3: if dep_00859170 >= 0 then F4.F4.dep_004C10B0(F54, dep_004A2144(F10.V.X, F10.V.Y, F10.V.Z));
    4: if dep_00859170 >= 0 then F4.F4.dep_004C10C4(F54, F10.V);
    5: if dep_00859170 >= 0 then F4.F4.dep_004C10DC(F54, F10.M);
  end;
  if F5A then P.F64.F10C := dep_00859170;
  if not F50 then P.F64.dep_0088FA48(3);
end;
end.
