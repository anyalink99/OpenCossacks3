unit GB005D181C;
interface
type
TD005BCF08 = class(TObject)
  constructor dep_005BCF08(A: TObject);
end;
TD005BCF08C = class of TD005BCF08;
TD005BD1D8 = class(TObject)
  constructor dep_005BD1D8(A: TObject);
end;
TD005BD1D8C = class of TD005BD1D8;
TD005BDC1C = class(TObject)
  constructor dep_005BDC1C(A: TObject);
end;
TD005BDC1CC = class of TD005BDC1C;
TD004C05A4 = class(TObject)
  constructor dep_004C05A4;
end;
TD004C05A4C = class of TD004C05A4;
TD004C151C = class(TObject)
  constructor dep_004C151C;
end;
TD004C151CC = class of TD004C151C;
TD004C1184 = class(TObject)
  constructor dep_004C1184;
end;
TD004C1184C = class of TD004C1184;
TD004F0DF4 = class(TObject)
  constructor dep_004F0DF4(A: TObject);
end;
TD004F0DF4C = class of TD004F0DF4;
TX = class(TObject)
  F4, F8, FC, F10, F14, F18, F1C, F20, F24, F28, F2C, F30, F34, F38, F3C: TObject;
  F40: Boolean;
  Pad0: array[0..2] of Byte;
  F44, F48, F4C, F50: Integer;
  F54, F55, F56, F57, F58: Boolean;
  Pad1: array[0..2] of Byte;
  F5C, F60, F64, F68: Integer;
  F6C: TObject;
  F70, F74: AnsiString;
  F78: Integer;
  constructor Create;
  procedure dep_005D2984(A, B: Integer);
  procedure dep_005D29B0(A, B: Integer);
end;
var
  dep_005BC564: TD005BCF08C;
  dep_005BD004: TD005BD1D8C;
  dep_005BD890: TD005BDC1CC;
  dep_004BF3A8: TD004C05A4C;
  dep_004BF7C0: TD004C151CC;
  dep_004BF754: TD004C1184C;
  dep_004E9064: TD004F0DF4C;
implementation
constructor TD005BCF08.dep_005BCF08(A: TObject); begin end;
constructor TD005BD1D8.dep_005BD1D8(A: TObject); begin end;
constructor TD005BDC1C.dep_005BDC1C(A: TObject); begin end;
constructor TD004C05A4.dep_004C05A4; begin end;
constructor TD004C151C.dep_004C151C; begin end;
constructor TD004C1184.dep_004C1184; begin end;
constructor TD004F0DF4.dep_004F0DF4(A: TObject); begin end;
procedure TX.dep_005D2984(A, B: Integer); begin end;
procedure TX.dep_005D29B0(A, B: Integer); begin end;
constructor TX.Create;
begin
  F4 := dep_005BC564.dep_005BCF08(nil);
  F8 := dep_005BD004.dep_005BD1D8(nil);
  FC := dep_005BD890.dep_005BDC1C(nil);
  F10 := dep_004BF3A8.dep_004C05A4;
  F14 := dep_004BF3A8.dep_004C05A4;
  F18 := dep_004BF3A8.dep_004C05A4;
  F1C := dep_004BF3A8.dep_004C05A4;
  F20 := dep_004BF3A8.dep_004C05A4;
  F24 := dep_004BF7C0.dep_004C151C;
  F28 := dep_004BF754.dep_004C1184;
  F2C := dep_004BF754.dep_004C1184;
  F30 := dep_004BF7C0.dep_004C151C;
  F34 := dep_004BF7C0.dep_004C151C;
  F38 := dep_004BF7C0.dep_004C151C;
  F3C := dep_004BF7C0.dep_004C151C;
  F40 := False;
  F44 := 800;
  F48 := 600;
  F4C := F44 div 4;
  F50 := F48 div 4;
  dep_005D2984(F44, F48);
  dep_005D29B0(F4C, F50);
  F54 := True;
  F56 := True;
  F55 := True;
  F57 := True;
  F58 := False;
  F5C := 5;
  F60 := 5;
  F64 := $DE1;
  F68 := 0;
  F6C := dep_004E9064.dep_004F0DF4(nil);
  F70 := '';
  F74 := '';
  F78 := -1;
end;

end.
