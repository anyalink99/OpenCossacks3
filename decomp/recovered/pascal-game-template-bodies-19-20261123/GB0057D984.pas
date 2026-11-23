unit GB0057D984;
interface
type
TV0057D984 = class;
TV0057D984 = class(TObject)
  F4: Integer;
  Pad0: array[0..19] of Byte;
  F1C: Integer;
  procedure dep_0057DBCC;
  constructor Create(A: Integer);
end;
implementation
procedure TV0057D984.dep_0057DBCC;
begin end;
constructor TV0057D984.Create(A: Integer);
begin
  F4 := A;
  F1C := 0;
  dep_0057DBCC;
end;
end.
