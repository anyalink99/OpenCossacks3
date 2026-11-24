unit GB005F3120;
interface
type
TV005F3120 = class;
TP005F3120 = class(TObject) constructor Create(P0: Integer); end;
TV005F3120 = class(TP005F3120)
  Pad0: array[0..147] of Byte;
  F98: Integer;
  Pad1: array[0..235] of Byte;
  F188: Integer;
  F18C: Integer;
  procedure dep_005F3178;
  constructor Create(A: Integer);
end;
implementation
procedure TV005F3120.dep_005F3178;
begin end;
constructor TP005F3120.Create(P0: Integer);
begin end;
constructor TV005F3120.Create(A: Integer);
begin
  F98 := A;
  F18C := 0;
  F188 := 0;
  dep_005F3178;
  inherited Create(A);
end;
end.
