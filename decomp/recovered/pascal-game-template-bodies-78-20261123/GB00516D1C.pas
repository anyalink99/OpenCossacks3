unit GB00516D1C;
interface
type
TVec3 = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
TR8 = record V: Single; Pad: Integer; end;
TS46 = class(TObject)
  Pad0: array[0..65] of Byte;
  F46: Byte;
end;
TF10 = class(TObject)
  Pad0: array[0..75] of Byte;
  Arr: array[0..4] of TR8;
  Pad1: array[0..3] of Byte;
  F7C: Single;
end;
TF18 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Single;
  Pad1: array[0..43] of Byte;
  F4C: Single;
  F50: Single;
  function dep_005151E8: TS46;
end;
TM = class(TObject)
  function dep_004CA428: TVec4;
end;
TX = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TF10;
  Pad1: array[0..3] of Byte;
  F18: TF18;
  Pad2: array[0..27] of Byte;
  F38: Single;
  Pad3: array[0..19] of Byte;
  F50: Byte;
  Pad4: array[0..2] of Byte;
  F54: Single;
  function dep_004CC5C8: TM;
  function sub_00516D1C(const Pos: TVec3; var Vol: Integer): Boolean;
end;
var dep_008FC430: ^Single;
function dep_004A257C(const A: TVec3; const B: TVec4): TVec4;
function dep_004A3278(const V: TVec4): Single;
function dep_004A6A5C(V: Single): Integer;
implementation
function TF18.dep_005151E8: TS46; begin Result := nil; end;
function TM.dep_004CA428: TVec4; begin end;
function TX.dep_004CC5C8: TM; begin Result := nil; end;
function dep_004A257C(const A: TVec3; const B: TVec4): TVec4; begin end;
function dep_004A3278(const V: TVec4): Single; begin Result := 0; end;
function dep_004A6A5C(V: Single): Integer; begin Result := 0; end;
function TX.sub_00516D1C(const Pos: TVec3; var Vol: Integer): Boolean;
var Dist, E: Single; D: TVec4; Q: TF18;
begin
  Vol := 0;
  Result := False;
  if dep_004CC5C8 <> nil then begin
  D := dep_004A257C(Pos, dep_004CC5C8.dep_004CA428);
  if F10 <> nil then D.Y := D.Y * F10.F7C;
  Dist := dep_004A3278(D);
  with F18 do begin
    if F4C * Self.F18.F4C >= Dist then begin
    if Dist > dep_008FC430^ then Dist := Sqrt(Dist);
    if Dist <= F50 then begin
      if (Self.F10 = nil) or (Self.F18.dep_005151E8 = nil) then
        Vol := dep_004A6A5C(Self.F18.F1C * Self.F38 * Self.F50 * Self.F54)
      else begin
        Q := F18;
        Vol := dep_004A6A5C(Self.F10.Arr[Q.dep_005151E8.F46].V * (Q.F1C * Self.F38 * Self.F50 * Self.F54));
      end;
    end else begin
      E := Self.F18.F4C - Self.F18.F50;
      if E < 0 then E := Self.F18.F4C;
      Dist := Dist - Self.F18.F50;
      Dist := Dist * Dist;
      E := E * E;
      if (Self.F10 = nil) or (Self.F18.dep_005151E8 = nil) then
        Vol := dep_004A6A5C((E - Dist) / E * Self.F18.F1C * Self.F38 * Self.F50 * Self.F54)
      else begin
        Q := F18;
        Vol := dep_004A6A5C(Self.F10.Arr[Q.dep_005151E8.F46].V * ((E - Dist) / E * Q.F1C * Self.F38 * Self.F50 * Self.F54));
      end;
    end;
  Result := True;
  end;
  end;
  end;
end;
end.
