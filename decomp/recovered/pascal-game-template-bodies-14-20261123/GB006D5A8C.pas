unit GB006D5A8C;
interface
type
TV006D5A8C = class;
TV006D5A8C = class(TObject) Pad0: array[0..11] of Byte; F10: Byte; procedure sub_006D5A8C(A: Integer; B: Integer); end;
implementation
procedure TV006D5A8C.sub_006D5A8C(A: Integer; B: Integer);
begin F10 := B; end;
end.
