unit GB004CFB8C;
interface
type
TP004CFB8C = class(TObject)
  constructor Create(AOwner: TObject);
end;
TD004CD1D8 = class(TObject)
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual;
  procedure V3; virtual; procedure V4; virtual; procedure V5; virtual;
  procedure V6(const S: AnsiString); virtual;
  constructor dep_004CD1D8(AOwner: TObject);
end; TD004CD1D8C = class of TD004CD1D8;
TD0089DD0C = class(TObject)
  constructor dep_0089DD0C;
  procedure dep_0089E0F0(N: Integer);
end; TD0089DD0CC = class of TD0089DD0C;
TV004CFB8C = class(TP004CFB8C)
  Pad0: array[0..$30-$4-1] of Byte;
  F30: Integer;
  F34: Integer;
  F38: TD004CD1D8;
  F3C: TD004CD1D8;
  F40: Integer;
  F44: TD0089DD0C;
  F48: Integer;
  F4C: Integer;
  F50: Integer;
  F54: Byte;
  F55: Byte;
  F58: procedure of object;
  F60: Integer;
  F64: Integer;
  F68: Integer;
  constructor Create(AOwner: TObject);
end;
var dep_004C6F00: TD004CD1D8C; dep_0089D1DC: TD0089DD0CC;
implementation
constructor TP004CFB8C.Create(AOwner: TObject); begin end;
procedure TD004CD1D8.V0; begin end; procedure TD004CD1D8.V1; begin end; procedure TD004CD1D8.V2; begin end;
procedure TD004CD1D8.V3; begin end; procedure TD004CD1D8.V4; begin end; procedure TD004CD1D8.V5; begin end;
procedure TD004CD1D8.V6(const S: AnsiString); begin end;
constructor TD004CD1D8.dep_004CD1D8(AOwner: TObject); begin end;
constructor TD0089DD0C.dep_0089DD0C; begin end;
procedure TD0089DD0C.dep_0089E0F0(N: Integer); begin end;
constructor TV004CFB8C.Create(AOwner: TObject);
begin
  inherited Create(AOwner);
  F38 := dep_004C6F00.dep_004CD1D8(Self);
  F38.V6('ObjectRoot');
  F3C := dep_004C6F00.dep_004CD1D8(Self);
  F3C.V6('CameraRoot');
  F44 := dep_0089D1DC.dep_0089DD0C;
  F54 := 3;
  F55 := 1;
  F44.dep_0089E0F0(8);
  F34 := 0;
  F30 := 0;
  F40 := 0;
  F48 := 0;
  F4C := 0;
  F50 := 0;
  F58 := nil;
  F60 := 0;
  F64 := 0;
  F68 := 0;
end;
end.
