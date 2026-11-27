unit GB0087A4D4;
interface
type
TVec3 = record X, Y, Z: Single; end;
TCol = record R, G, B, A: Single; end;
TPart = record
  F0: Integer;
  Pos: TVec3;
  F10, F14, F18, F1C: Single;
  F20: Double;
  F28, F2C: Single;
  F30: Integer;
  F34: Single;
  F38, F48, F58: TCol;
  F68, F6C: Single;
  F70: Double;
  F78: Single;
end;
TW = class(TObject)
  function dep_004CA428: TCol;
end;
TE = class(TObject)
  function dep_00879A0C(var P: TPart): Boolean;
end;
TV0087A4D4 = class(TObject)
  Pad0: array[0..$F] of Byte;
  F14: Integer;
  F18: Boolean;
  Pad1: array[0..2] of Byte;
  F1C: Integer;
  F20: Integer;
  Pad2: array[0..7] of Byte;
  F2C: Integer;
  F30: Integer;
  F34: Integer;
  F38: Integer;
  Pad3: array[0..3] of Byte;
  F40: Single;
  F44: Single;
  Pad4: array[0..7] of Byte;
  F50: TVec3;
  Pad5: array[0..$2B] of Byte;
  F88: Single;
  F8C: Single;
  F90: Integer;
  F94: Integer;
  F98: Single;
  F9C: Single;
  FA0: Single;
  FA4: Single;
  FA8: Double;
  FB0: Double;
  FB8: Single;
  FBC: Single;
  FC0: Boolean;
  FC1: Boolean;
  Pad6: array[0..1] of Byte;
  FC4: TCol;
  FD4: TCol;
  Pad7: array[0..$33] of Byte;
  F118: TE;
  function dep_004CC5C8: TW;
  function dep_0087B1C0(var P: TPart): Single;
  procedure dep_0087A45C(var R: TVec3; var A, B: Single);
  procedure sub_0087A4D4;
end;
procedure dep_004A21A0(var A: TVec3; const B: TCol);
procedure dep_004A23F8(var A: TVec3; const B: TVec3);
procedure dep_004A2354(const A, B: TVec3; var R: TVec3);
function dep_004A64E4(X: Single): Single;
implementation
procedure dep_004A21A0(var A: TVec3; const B: TCol); begin end;
procedure dep_004A23F8(var A: TVec3; const B: TVec3); begin end;
procedure dep_004A2354(const A, B: TVec3; var R: TVec3); begin end;
function dep_004A64E4(X: Single): Single; begin Result := 0; end;
function TW.dep_004CA428: TCol; begin end;
function TE.dep_00879A0C(var P: TPart): Boolean; begin Result := False; end;
function TV0087A4D4.dep_004CC5C8: TW; begin Result := nil; end;
function TV0087A4D4.dep_0087B1C0(var P: TPart): Single; begin Result := 0; end;
procedure TV0087A4D4.dep_0087A45C(var R: TVec3; var A, B: Single); begin end;
procedure TV0087A4D4.sub_0087A4D4;
var K, H: Single; P: TPart; V88: TVec3; V94: TCol; B: Boolean;
begin
  B := F18 and (F1C < F20);
  if B then
  begin
    with P do
    begin
      F0 := Self.F14;
      if FC1 then
      begin
        Pos.X := 0.0 + F50.X;
        Pos.Z := 0.0 + F50.Z;
        Pos.Y := dep_0087B1C0(P) + F50.Y;
      end
      else
      begin
        V94 := dep_004CC5C8.dep_004CA428;
        dep_004A21A0(Pos, V94);
        dep_004A23F8(Pos, F50);
      end;
      dep_0087A45C(V88, F40, F44);
      dep_004A2354(Pos, V88, Pos);
      H := dep_0087B1C0(P);
      if Pos.Y < H then Pos.Y := H;
      F2C := Random(Self.F34 - Self.F38) + Self.F38;
      F1C := (Random(Self.F2C - Self.F30) + Self.F30) * 0.1;
      K := Random * (F8C - F88) + F88;
      F10 := Cos(dep_004A64E4(F2C)) * F1C * K;
      F14 := 0;
      F18 := Sin(dep_004A64E4(F2C)) * F1C * K;
      F20 := 0;
      F28 := 1;
      if FC0 then F30 := 0 else F30 := 1;
      F34 := (Random(F90 - F94) + F94) * 0.1;
      F70 := Random * (FB0 - FA8) + FA8;
      F78 := Random * (FBC - FB8) + FB8;
      F38 := FC4;
      F48 := FC4;
      F58 := FD4;
      F68 := Random * (FA4 - FA0) + FA0;
      F6C := Random * (F98 - F9C) + F9C;
    end;
    if F118.dep_00879A0C(P) then
    begin
      Inc(F1C);
      Inc(F14);
    end;
  end;
end;
end.
