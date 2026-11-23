unit GB005400C4;
interface
type
TV005400C4 = class;
TV005400C4 = class(TObject) Pad0: array[0..228] of Byte; FE9: Byte; procedure dep_004CD104; procedure sub_005400C4; end;
implementation
procedure TV005400C4.dep_004CD104;
begin end;
procedure TV005400C4.sub_005400C4;
begin FE9 := 1; dep_004CD104; end;
end.
