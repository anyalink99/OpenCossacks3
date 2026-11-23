unit GB004FBD24;
interface
type
TD0089DD0C = class(TObject) constructor dep_0089DD0C; end;
TD0089DD0CC = class of TD0089DD0C;
TD004A9B84 = class(TObject) constructor dep_004A9B84; end;
TD004A9B84C = class of TD004A9B84;
TP004FBD24 = class(TObject) constructor Create; end;
TV004FBD24 = class(TP004FBD24) Pad0: array[0..65] of Byte; F46: Byte; Pad1: array[0..24] of Byte; F60: TD0089DD0C; Pad2: array[0..23] of Byte; F7C: Integer; F80: TD004A9B84; F84: TD004A9B84; F88: Integer; F8C: Integer; F90: TD004A9B84; F94: TD004A9B84; F98: TD004A9B84; F9C: Integer; FA0: Integer; FA4: Integer; FA8: Byte; Pad3: array[0..2] of Byte; FAC: Integer; FB0: Integer; FB4: Integer; FB8: Integer; FBC: Byte; Pad4: array[0..2] of Byte; FC0: Integer; FC4: Integer; FC8: Integer; FCC: Integer; FD0: Integer; FD4: Integer; FD8: AnsiString; FDC: Integer; FE0: Integer; FE4: Integer; FE8: Integer; FEC: Integer; FF0: Integer; FF4: Byte; Pad5: array[0..2] of Byte; FF8: Integer; FFC: Integer; F100: Integer; F104: Byte;  constructor Create; end;
var dep_004F59EC: TD0089DD0CC;
var dep_004A89AC: TD004A9B84C;
implementation
constructor TD0089DD0C.dep_0089DD0C;
begin end;
constructor TD004A9B84.dep_004A9B84;
begin end;
constructor TP004FBD24.Create;
begin end;
constructor TV004FBD24.Create;
begin F60 := dep_004F59EC.dep_0089DD0C; F7C := 0; F80 := dep_004A89AC.dep_004A9B84; F84 := dep_004A89AC.dep_004A9B84; F88 := 0; F8C := 0; FEC := -1; FF0 := -1; FF4 := 0; F90 := dep_004A89AC.dep_004A9B84; F94 := dep_004A89AC.dep_004A9B84; F98 := dep_004A89AC.dep_004A9B84; F9C := 0; FA0 := 0; F46 := 1; FA4 := 0; FA8 := 0; FAC := 0; FB0 := 0; FB4 := 0; FB8 := 0; FBC := 1; FC0 := 0; FC4 := 0; FC8 := 0; FCC := 4; FD0 := 5; FD4 := -1; FD8 := 'boneMatrices[0]'; FDC := 0; FE4 := 0; FE0 := 0; FE8 := 0; FF8 := 0; FFC := 0; F100 := 0; F104 := 0; inherited Create; end;
end.
