unit GB006CCA7C;
interface
type
TV006CCA7C = class;
TW006CCA7C_1 = class;
TV006CCA7C = class(TObject)
  F4: Integer;
  Pad0: array[0..11] of Byte;
  F14: Integer;
  Pad1: array[0..11] of Byte;
  F24: Integer;
  Pad2: array[0..11] of Byte;
  F34: Integer;
  Pad3: array[0..11] of Byte;
  F44: Single;
  F48: Integer;
  F4C: Integer;
  Pad4: array[0..7] of Byte;
  F58: Integer;
  Pad5: array[0..7] of Byte;
  F64: Integer;
  Pad6: array[0..11] of Byte;
  F74: Single;
  F78: Single;
  F7C: Single;
  procedure sub_006CCA7C(A: TW006CCA7C_1);
end;
TW006CCA7C_1 = class(TObject)
  procedure dep_008972DC(const P0: AnsiString; var P1; P2: Integer);
  procedure dep_0089713C(const P0: AnsiString; P1: Single);
  procedure dep_008970B0(const P0: AnsiString; P1: Integer);
  procedure dep_00897600(const P0: AnsiString; var P1; P2: Integer);
end;
implementation
procedure TW006CCA7C_1.dep_008972DC(const P0: AnsiString; var P1; P2: Integer);
begin end;
procedure TW006CCA7C_1.dep_0089713C(const P0: AnsiString; P1: Single);
begin end;
procedure TW006CCA7C_1.dep_008970B0(const P0: AnsiString; P1: Integer);
begin end;
procedure TW006CCA7C_1.dep_00897600(const P0: AnsiString; var P1; P2: Integer);
begin end;
procedure TV006CCA7C.sub_006CCA7C(A: TW006CCA7C_1);
begin
  A.dep_008972DC('Ambient', F4, 4);
  A.dep_008972DC('Diffuse', F14, 4);
  A.dep_008972DC('Emission', F24, 4);
  A.dep_008972DC('Specular', F34, 4);
  A.dep_0089713C('AlphaChannel', F44);
  A.dep_008970B0('Shininess', F48);
  A.dep_00897600('TexOffset', F4C, 3);
  A.dep_00897600('TexScale', F58, 3);
  A.dep_008972DC('Color', F64, 4);
  A.dep_0089713C('Time', F74);
  A.dep_0089713C('Power', F78);
  A.dep_0089713C('Sleep', F7C);
end;
end.
