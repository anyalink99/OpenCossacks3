unit GB0050CF2C;
interface
{$G+}
uses GC0050CF2C;
type
TW = class(TObject)
  function dep_00895430(const Name: AnsiString): TW;
  procedure dep_00895E58(var V: Integer; const Name: AnsiString);
  procedure dep_00895F10(var V: Single; const Name: AnsiString);
  procedure dep_00895DFC(var V: Byte; const Name: AnsiString);
  procedure dep_00895F6C(var V: AnsiString; const Name: AnsiString);
  procedure dep_0089667C(var V: TVec4; const Name: AnsiString; N: Integer);
  procedure dep_00896550(var V: TVec4; const Name: AnsiString; N: Integer);
end;
TCol = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TVec4;
end;
T68 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: TVec4;
end;
TItem = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TCol;
  F10: TCol;
  F14: Single;
  Pad1: array[0..7] of Byte;
  F20: Single;
  Pad2: array[0..3] of Byte;
  F28: Single;
end;
TL88 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_0088C214(I: Integer): TItem;
end;
TX = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: Byte;
  Pad1: array[0..38] of Byte;
  F5C: Byte;
  Pad2: array[0..0] of Byte;
  F5E: Byte;
  F5F: Byte;
  Pad3: array[0..7] of Byte;
  F68: T68;
  F6C: Single;
  Pad4: array[0..23] of Byte;
  F88: TL88;
  Pad5: array[0..7] of Byte;
  F94: TCol;
  F98: TCol;
  F9C: Single;
  FA0: Byte;
  Pad6: array[0..2] of Byte;
  FA4: Single;
  Pad7: array[0..63] of Byte;
  FE8: Single;
  FEC: Single;
  Pad8: array[0..7] of Byte;
  FF8: AnsiString;
  Pad9: array[0..3] of Byte;
  F100: Byte;
  F101: Byte;
  Pad10: array[0..5] of Byte;
  F108: Integer;
  F10C: Integer;
  F110: Integer;
  F114: Integer;
  F118: Single;
  F11C: Single;
  F120: Single;
  F124: Byte;
  function sub_0050CF2C(W: TW): Boolean;
end;
function dep_0040C758(V: Integer): AnsiString;
implementation
function TW.dep_00895430(const Name: AnsiString): TW; begin Result := nil; end;
procedure TW.dep_00895E58(var V: Integer; const Name: AnsiString); begin end;
procedure TW.dep_00895F10(var V: Single; const Name: AnsiString); begin end;
procedure TW.dep_00895DFC(var V: Byte; const Name: AnsiString); begin end;
procedure TW.dep_00895F6C(var V: AnsiString; const Name: AnsiString); begin end;
procedure TW.dep_0089667C(var V: TVec4; const Name: AnsiString; N: Integer); begin end;
procedure TW.dep_00896550(var V: TVec4; const Name: AnsiString; N: Integer); begin end;
function TL88.dep_00425DDC: Integer; begin Result := 0; end;
function TL88.dep_0088C214(I: Integer): TItem; begin Result := nil; end;
function dep_0040C758(V: Integer): AnsiString; begin Result := ''; end;
function TX.sub_0050CF2C(W: TW): Boolean;
var V: Integer; Node, Child: TW; S: AnsiString; F: Single; B: Byte; I: Integer; R: TVec4;
begin
  Result := False;
  if W <> nil then begin
    V := F108; W.dep_00895E58(V, 'TexMapSize');
    F := F118; W.dep_00895F10(F, 'Smoothness');
    F := F11C; W.dep_00895F10(F, 'Brightness');
    F := F120; W.dep_00895F10(F, 'Gamma');
    V := F10C; W.dep_00895E58(V, 'NoiseSeed');
    V := F110; W.dep_00895E58(V, 'NoiseScale');
    V := F114; W.dep_00895E58(V, 'NoiseAmplitude');
    S := dep_008FAF7C[F101]; W.dep_00895F6C(S, 'ColorMode');
    S := dep_008FAF8C[F100]; W.dep_00895F6C(S, 'SpritesPerTexture');
    F := F9C; W.dep_00895F10(F, 'ParticleSize');
    R := F94.F18; W.dep_0089667C(R, 'ColorInner', 4);
    R := F98.F18; W.dep_0089667C(R, 'ColorOuter', 4);
    Node := W.dep_00895430('LifeColors');
    for I := 0 to F88.dep_00425DDC - 1 do begin
      Child := Node.dep_00895430(dep_0040C758(I));
      F := F88.dep_0088C214(I).F14; Child.dep_00895F10(F, 'LifeTime');
      F := F88.dep_0088C214(I).F28; Child.dep_00895F10(F, 'RotateAngle');
      F := F88.dep_0088C214(I).F20; Child.dep_00895F10(F, 'SizeScale');
      R := F88.dep_0088C214(I).FC.F18; Child.dep_0089667C(R, 'ColorInner', 4);
      R := F88.dep_0088C214(I).F10.F18; Child.dep_0089667C(R, 'ColorOuter', 4);
    end;
    F := FE8; W.dep_00895F10(F, 'AspectRatio');
    F := FEC; W.dep_00895F10(F, 'Rotation');
    F := F6C; W.dep_00895F10(F, 'Friction');
    S := dep_008F5A78[F34]; W.dep_00895F6C(S, 'BlendingMode');
    R := F68.F1C; W.dep_00896550(R, 'Acceleration', 3);
    S := FF8; W.dep_00895F6C(S, 'ShareLibMaterialName');
    B := FA0; W.dep_00895DFC(B, 'MixLSDiff0');
    F := FA4; W.dep_00895F10(F, 'MixLSDiff0Factor');
    B := F5C; W.dep_00895DFC(B, 'ZTest');
    B := F5E; W.dep_00895DFC(B, 'ZSort');
    B := F124; W.dep_00895DFC(B, 'PointLightImage');
    B := F5F; W.dep_00895DFC(B, 'NoFog');
    Result := True;
  end;
end;
end.
