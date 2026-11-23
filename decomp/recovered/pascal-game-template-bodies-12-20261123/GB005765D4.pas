unit GB005765D4;
interface
type
TD004F0DF4 = class(TObject) constructor dep_004F0DF4(A: TObject); end;
TD004F0DF4C = class of TD004F0DF4;
TD005761B0 = class(TObject) constructor dep_005761B0; end;
TD005761B0C = class of TD005761B0;
TD00575B74 = class(TObject) constructor dep_00575B74; end;
TD00575B74C = class of TD00575B74;
TP005765D4 = class(TObject) constructor Create; end;
TV005765D4 = class(TP005765D4) F4: TD004F0DF4; F8: AnsiString; FC: Integer; F10: Integer; F14: TD005761B0; F18: TD00575B74; Pad0: array[0..131] of Byte; FA0: Byte; Pad1: array[0..2] of Byte; FA4: Integer; FA8: Byte;  constructor Create; end;
var dep_004E9064: TD004F0DF4C;
var dep_00574690: TD005761B0C;
var dep_0057454C: TD00575B74C;
implementation
constructor TD004F0DF4.dep_004F0DF4(A: TObject);
begin end;
constructor TD005761B0.dep_005761B0;
begin end;
constructor TD00575B74.dep_00575B74;
begin end;
constructor TP005765D4.Create;
begin end;
constructor TV005765D4.Create;
begin inherited Create; F4 := dep_004E9064.dep_004F0DF4(nil); F8 := ''; FC := 0; F10 := 0; F14 := dep_00574690.dep_005761B0; F18 := dep_0057454C.dep_00575B74; FA0 := 0; FA4 := 0; FA8 := 0; end;
end.
