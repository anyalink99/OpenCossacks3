unit GB007ED83C;
interface
type
TD007ED83C = class(TObject) constructor dep_00858E14; end;
TD007ED83CC = class of TD007ED83C;
TV007ED83C = class(TObject) Pad0: array[0..63] of Byte; FX: TD007ED83C; procedure sub_007ED83C; end;
var dep_00857D00: TD007ED83CC;
implementation
constructor TD007ED83C.dep_00858E14;
begin end;
procedure TV007ED83C.sub_007ED83C;
begin if FX = nil then FX := dep_00857D00.dep_00858E14; end;
end.
