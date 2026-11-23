unit GB007CFD08;
interface
type
TV007CFD08 = class;
TV007CFD08 = class(TObject) Pad0: array[0..83] of Byte; FX: TV007CFD08; Pad1: array[0..67] of Byte; FB: Boolean; procedure sub_007CFD08; end;
implementation
procedure TV007CFD08.sub_007CFD08;
begin if not FB then FX.sub_007CFD08; end;
end.
