unit GB005DAB0C;
interface
type
TV005DAB0C = class;
TW005DAB0C = class;
TV005DAB0C = class(TObject) Pad0: array[0..43] of Byte; FX: TW005DAB0C; procedure sub_005DAB0C; end;
TW005DAB0C = class(TObject)  procedure dep_004CFF18(K: Byte); procedure dep_004CFF2C(K: Byte); end;
implementation
procedure TW005DAB0C.dep_004CFF18(K: Byte);
begin end;
procedure TW005DAB0C.dep_004CFF2C(K: Byte);
begin end;
procedure TV005DAB0C.sub_005DAB0C;
begin FX.dep_004CFF18(3); FX.dep_004CFF2C(2); end;
end.
