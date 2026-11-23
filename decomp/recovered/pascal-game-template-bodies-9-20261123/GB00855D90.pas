unit GB00855D90;
interface
type
TD00855D90 = class(TObject) constructor dep_004C05A4; end;
TD00855D90C = class of TD00855D90;
TV00855D90 = class(TObject) Pad0: array[0..71] of Byte; FX: TD00855D90; procedure sub_00855D90; end;
var dep_004BF3A8: TD00855D90C;
implementation
constructor TD00855D90.dep_004C05A4;
begin end;
procedure TV00855D90.sub_00855D90;
begin if FX = nil then FX := dep_004BF3A8.dep_004C05A4; end;
end.
