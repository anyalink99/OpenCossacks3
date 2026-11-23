unit GB008D1D00;
interface
type
TV008D1D00 = class;
TV008D1D00 = class(TObject) Pad0: array[0..51] of Byte; F38: Integer; F3C: Integer; procedure sub_008D1D00(A: Integer; B: Integer); end;
implementation
procedure TV008D1D00.sub_008D1D00(A: Integer; B: Integer);
begin F38 := A; F3C := B; end;
end.
