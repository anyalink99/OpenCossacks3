unit GB008593C8;
interface
type
TVec2 = record X, Y: Single; end;
TVec3 = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
TP = record
  F0, F4: Integer;
  V: TVec4;
end;
PP = ^TP;
TT = class(TObject)
  procedure dep_004C1094(A: Integer; B: Integer);
  procedure dep_004C1080(A: Integer; B: Single);
  procedure dep_004C10A0(A: Integer; const B: TVec2);
  procedure dep_004C10B0(A: Integer; const B: TVec3);
  procedure dep_004C10C4(A: Integer; const B: TVec4);
  procedure dep_004C10DC(A: Integer; const B: TVec4);
end;
TH = class(TObject)
  F4: TT;
end;
TX = class(TObject)
  F4: TH;
  F8: Byte;
  Pad0: array[0..$54-9-1] of Byte;
  F54: Integer;
  function dep_00859170: Integer;
  procedure sub_008593C8(P: PP);
end;
function dep_004A6A5C(S: Single): Integer;
function dep_004A211C(X, Y: Single): TVec2;
function dep_004A2144(X, Y, Z: Single): TVec3;
implementation
procedure TT.dep_004C1094(A: Integer; B: Integer); begin end;
procedure TT.dep_004C1080(A: Integer; B: Single); begin end;
procedure TT.dep_004C10A0(A: Integer; const B: TVec2); begin end;
procedure TT.dep_004C10B0(A: Integer; const B: TVec3); begin end;
procedure TT.dep_004C10C4(A: Integer; const B: TVec4); begin end;
procedure TT.dep_004C10DC(A: Integer; const B: TVec4); begin end;
function TX.dep_00859170: Integer; begin Result := 0; end;
function dep_004A6A5C(S: Single): Integer; begin Result := 0; end;
function dep_004A211C(X, Y: Single): TVec2; begin end;
function dep_004A2144(X, Y, Z: Single): TVec3; begin end;
procedure TX.sub_008593C8(P: PP);
begin
  case F8 of
    0: if dep_00859170 >= 0 then F4.F4.dep_004C1094(F54, dep_004A6A5C(P.V.X));
    1: if dep_00859170 >= 0 then F4.F4.dep_004C1080(F54, P.V.X);
    2: if dep_00859170 >= 0 then F4.F4.dep_004C10A0(F54, dep_004A211C(P.V.X, P.V.Y));
    3: if dep_00859170 >= 0 then F4.F4.dep_004C10B0(F54, dep_004A2144(P.V.X, P.V.Y, P.V.Z));
    4: if dep_00859170 >= 0 then F4.F4.dep_004C10C4(F54, P.V);
    5: if dep_00859170 >= 0 then F4.F4.dep_004C10DC(F54, P.V);
  end;
end;
end.
