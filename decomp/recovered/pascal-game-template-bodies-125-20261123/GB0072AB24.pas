unit GB0072AB24;
interface
type
TVec3 = record X, Y, Z: Single; end;
TD00729C98 = class(TObject)
  constructor dep_00729C98;
end;
TD00729C98C = class of TD00729C98;
TD0072A1F0 = class(TObject)
  constructor dep_0072A1F0;
end;
TD0072A1F0C = class of TD0072A1F0;
TD0072A500 = class(TObject)
  constructor dep_0072A500;
end;
TD0072A500C = class of TD0072A500;
TD005E0364 = class(TObject)
  constructor dep_005E0364;
end;
TD005E0364C = class of TD005E0364;
TD0072A8F0 = class(TObject)
  constructor dep_0072A8F0;
end;
TD0072A8F0C = class of TD0072A8F0;
TD0089DD0C = class(TObject)
  constructor dep_0089DD0C;
end;
TD0089DD0CC = class of TD0089DD0C;
TD005DFB0C = class(TObject)
  constructor dep_005DFB0C;
end;
TD005DFB0CC = class of TD005DFB0C;
TX = class(TObject)
  F4: Integer;
  F8, FC, F10, F14, F18: string;
  F1C, F20, F24, F28: Integer;
  F2C: Single;
  F30, F34, F38, F3C, F40: Integer;
  F44, F48, F4C, F50, F54, F58, F5C: TObject;
  F60, F64, F68, F6C, F70: Integer;
  F74: TObject;
  F78, F84: TVec3;
  F90: string;
  F94: Integer;
  F98: TObject;
  F9C: string;
  FA0: TVec3;
  FAC: array of array of Boolean;
  FB0: string;
  FB4, FB8: Integer;
  constructor Create;
end;
var dep_00728884: TD00729C98C; dep_00728BB8: TD0072A1F0C; dep_00728D94: TD0072A500C; dep_005DFF84: TD005E0364C; dep_007290B0: TD0072A8F0C; dep_005DF890: TD0089DD0CC; dep_005DF9D0: TD0089DD0CC; dep_007E4464: TD0089DD0CC; dep_005DF830: TD005DFB0CC;
function dep_004A2144(X, Y, Z: Single): TVec3;
implementation
constructor TD00729C98.dep_00729C98; begin end;
constructor TD0072A1F0.dep_0072A1F0; begin end;
constructor TD0072A500.dep_0072A500; begin end;
constructor TD005E0364.dep_005E0364; begin end;
constructor TD0072A8F0.dep_0072A8F0; begin end;
constructor TD0089DD0C.dep_0089DD0C; begin end;
constructor TD005DFB0C.dep_005DFB0C; begin end;
function dep_004A2144(X, Y, Z: Single): TVec3; begin end;
constructor TX.Create;
begin
  F4 := 0;
  F8 := '';
  FC := '';
  F10 := '';
  F14 := '';
  F18 := '';
  F1C := 0;
  F20 := 0;
  F24 := 0;
  F28 := 0;
  F2C := 100;
  F30 := 0;
  F34 := 0;
  F38 := 0;
  F3C := 0;
  F40 := 0;
  F44 := dep_00728884.dep_00729C98;
  F48 := dep_00728BB8.dep_0072A1F0;
  F4C := dep_00728D94.dep_0072A500;
  F50 := dep_005DFF84.dep_005E0364;
  F54 := dep_007290B0.dep_0072A8F0;
  F58 := dep_005DF890.dep_0089DD0C;
  F5C := dep_005DF830.dep_005DFB0C;
  F64 := 0;
  F68 := 0;
  F6C := 0;
  F70 := 0;
  F74 := dep_005DF9D0.dep_0089DD0C;
  with F78 do
  begin
    X := 0;
    Y := 0;
    Z := 0;
  end;
  with F84 do
  begin
    X := 0;
    Y := 0;
    Z := 0;
  end;
  F90 := '';
  F94 := 0;
  F98 := dep_007E4464.dep_0089DD0C;
  F9C := '';
  FA0 := dep_004A2144(0, 0, 0);
  FAC := nil;
  FB0 := '';
  FB4 := 0;
  FB8 := 0;
  F60 := 0;
end;
end.
