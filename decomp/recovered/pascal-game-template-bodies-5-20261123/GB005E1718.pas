unit GB005E1718;
interface
type
TV005E1718 = class;
TV005E1718 = class(TObject) Pad0: array[0..31] of Byte; FS: AnsiString; procedure dep_005E16F4(const S: AnsiString; K: Byte); procedure sub_005E1718; end;
implementation
procedure TV005E1718.dep_005E16F4(const S: AnsiString; K: Byte);
begin end;
procedure TV005E1718.sub_005E1718;
begin if FS <> '' then dep_005E16F4(FS, 1); end;
end.
