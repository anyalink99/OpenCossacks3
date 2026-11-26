unit GB00859264;
interface
type
TVec2 = record X, Y: Single; end;
TVec3 = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
TS = class(TObject)
  procedure dep_004C1094(A: Integer; B: Integer);
  procedure dep_004C1080(A: Integer; V: Single);
  procedure dep_004C10A0(A: Integer; const V: TVec2);
  procedure dep_004C10B0(A: Integer; const V: TVec3);
  procedure dep_004C10C4(A: Integer; const V: TVec4);
  procedure dep_004C10DC(A: Integer; const V: TVec4);
end;
TO4 = class(TObject)
  F4: TS;
end;
TG = record
  Pad0: array[0..$10C-1] of Byte;
  F10C: Integer;
end;
PG = ^TG;
TP = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: PG;
end;
TX = class(TObject)
  F4: TO4;
  F8: Byte;
  Pad0: array[0..$10-$9-1] of Byte;
  F10: TVec4;
  Pad1: array[0..$50-$20-1] of Byte;
  F50: Boolean;
  Pad2: array[0..$54-$51-1] of Byte;
  F54: Integer;
  Pad3: array[0..$59-$58-1] of Byte;
  F59: Boolean;
  F5A: Boolean;
  function dep_00859170: Integer;
  procedure sub_00859264(P: TP);
end;
function dep_004A6A5C(V: Single): Integer;
procedure dep_0088FA48(var G: TG; B: Byte);
function dep_004A211C(X, Y: Single): TVec2;
function dep_004A2144(X, Y, Z: Single): TVec3;
implementation
procedure TS.dep_004C1094(A: Integer; B: Integer); begin end;
procedure TS.dep_004C1080(A: Integer; V: Single); begin end;
procedure TS.dep_004C10A0(A: Integer; const V: TVec2); begin end;
procedure TS.dep_004C10B0(A: Integer; const V: TVec3); begin end;
procedure TS.dep_004C10C4(A: Integer; const V: TVec4); begin end;
procedure TS.dep_004C10DC(A: Integer; const V: TVec4); begin end;
procedure dep_0088FA48(var G: TG; B: Byte); begin end;
function TX.dep_00859170: Integer; begin Result := 0; end;
function dep_004A6A5C(V: Single): Integer; begin Result := 0; end;
function dep_004A211C(X, Y: Single): TVec2; begin end;
function dep_004A2144(X, Y, Z: Single): TVec3; begin end;
procedure TX.sub_00859264(P: TP);
var
  V2: TVec2;
  V3: TVec3;
begin
  if F4 = nil then Exit;
  if F59 then
    case F8 of
      0: if dep_00859170 >= 0 then F4.F4.dep_004C1094(F54, dep_004A6A5C(F10.X));
      1: if dep_00859170 >= 0 then F4.F4.dep_004C1080(F54, F10.X);
      2: if dep_00859170 >= 0 then begin
           V2 := dep_004A211C(F10.X, F10.Y);
           F4.F4.dep_004C10A0(F54, V2);
         end;
      3: if dep_00859170 >= 0 then begin
           V3 := dep_004A2144(F10.X, F10.Y, F10.Z);
           F4.F4.dep_004C10B0(F54, V3);
         end;
      4: if dep_00859170 >= 0 then F4.F4.dep_004C10C4(F54, F10);
      5: if dep_00859170 >= 0 then F4.F4.dep_004C10DC(F54, F10);
    end;
  if F5A then P.F64^.F10C := dep_00859170;
  if not F50 then dep_0088FA48(P.F64^, 3);
end;
end.
