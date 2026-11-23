unit GB007A4BBC;
interface
type
TV007A4BBC = class;
TV007A4BBC = class(TObject) Pad0: array[0..11] of Byte; F10: Integer; procedure dep_007A4B50; procedure sub_007A4BBC(A: Integer); end;
implementation
procedure TV007A4BBC.dep_007A4B50;
begin end;
procedure TV007A4BBC.sub_007A4BBC(A: Integer);
begin dep_007A4B50; F10 := A; end;
end.
