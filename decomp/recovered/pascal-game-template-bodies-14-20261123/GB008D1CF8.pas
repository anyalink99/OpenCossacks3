unit GB008D1CF8;
interface
type
TV008D1CF8 = class;
TV008D1CF8 = class(TObject) Pad0: array[0..43] of Byte; F30: Integer; F34: Integer; procedure sub_008D1CF8(A: Integer; B: Integer); end;
implementation
procedure TV008D1CF8.sub_008D1CF8(A: Integer; B: Integer);
begin F30 := A; F34 := B; end;
end.
