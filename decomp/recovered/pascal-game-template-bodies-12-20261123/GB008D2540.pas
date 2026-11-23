unit GB008D2540;
interface
type
TD004D2C0C = class(TObject) constructor dep_004D2C0C(A: TObject); end;
TD004D2C0CC = class of TD004D2C0C;
TP008D2540 = class(TObject) constructor Create; end;
TV008D2540 = class(TP008D2540) Pad0: array[0..67] of Byte; F48: TD004D2C0C; procedure dep_008D25C4; procedure dep_008D2618; constructor Create; end;
var dep_004C9270: TD004D2C0CC;
implementation
constructor TD004D2C0C.dep_004D2C0C(A: TObject);
begin end;
constructor TP008D2540.Create;
begin end;
procedure TV008D2540.dep_008D25C4;
begin end;
procedure TV008D2540.dep_008D2618;
begin end;
constructor TV008D2540.Create;
begin inherited Create; F48 := dep_004C9270.dep_004D2C0C(nil); dep_008D25C4; dep_008D2618; end;
end.
