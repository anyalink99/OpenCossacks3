unit GB007D23CC;
interface
type
TV007D23CC = class;
TV007D23CC = class(TObject) Pad0: array[0..23] of Byte; F1C: Byte; procedure dep_007D223C; procedure sub_007D23CC(A: Integer); end;
implementation
procedure TV007D23CC.dep_007D223C;
begin end;
procedure TV007D23CC.sub_007D23CC(A: Integer);
begin F1C := A; dep_007D223C; end;
end.
