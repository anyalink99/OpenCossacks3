unit GB00855D5C;
interface
type
TD00855D5C = class(TObject) constructor dep_004C151C; end;
TD00855D5CC = class of TD00855D5C;
TV00855D5C = class(TObject) Pad0: array[0..67] of Byte; FX: TD00855D5C; procedure sub_00855D5C; end;
var dep_004BF7C0: TD00855D5CC;
implementation
constructor TD00855D5C.dep_004C151C;
begin end;
procedure TV00855D5C.sub_00855D5C;
begin if FX = nil then FX := dep_004BF7C0.dep_004C151C; end;
end.
