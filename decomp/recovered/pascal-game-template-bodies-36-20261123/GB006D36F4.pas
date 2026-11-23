unit GB006D36F4;
interface
type
TW006D36F4_0 = class;
TV006D36F4 = class;
TW006D36F4_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV006D36F4 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Integer;
  Pad1: array[0..11] of Byte;
  F2C: Integer;
  Pad2: array[0..11] of Byte;
  F3C: Integer;
  Pad3: array[0..11] of Byte;
  F4C: Integer;
  Pad4: array[0..19] of Byte;
  F64: Integer;
  procedure sub_006D36F4(A: TW006D36F4_0; B: Integer; S0: Single; S1: Single; S2: Single; S3: Single);
end;
procedure dep_004A225C(var P0; P1: Single; P2: Single; P3: Single; P4: Single);
implementation
function TW006D36F4_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure dep_004A225C(var P0; P1: Single; P2: Single; P3: Single; P4: Single);
begin end;
procedure TV006D36F4.sub_006D36F4(A: TW006D36F4_0; B: Integer; S0: Single; S1: Single; S2: Single; S3: Single);
begin
  if A.dep_0040BE30('Ambient') then begin
dep_004A225C(F1C, S0, S1, S2, S3);
end else begin
if A.dep_0040BE30('Diffuse') then begin
dep_004A225C(F2C, S0, S1, S2, S3);
end else begin
if A.dep_0040BE30('Emission') then begin
dep_004A225C(F3C, S0, S1, S2, S3);
end else begin
if A.dep_0040BE30('Specular') then begin
dep_004A225C(F4C, S0, S1, S2, S3);
end else begin
if not A.dep_0040BE30('Color') then Exit;
dep_004A225C(F64, S0, S1, S2, S3);
end;
end;
end;
end;
end;
end.
