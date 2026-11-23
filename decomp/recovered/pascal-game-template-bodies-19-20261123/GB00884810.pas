unit GB00884810;
interface
type
TV00884810 = class;
TP00884810 = class(TObject) constructor Create(P0: Integer); end;
TV00884810 = class(TP00884810)
  Pad0: array[0..15] of Byte;
  F14: Integer;
  function dep_004CC5C8: Integer;
  constructor Create(A: Integer);
end;
implementation
function TV00884810.dep_004CC5C8: Integer;
begin Result := 0; end;
constructor TP00884810.Create(P0: Integer);
begin end;
constructor TV00884810.Create(A: Integer);
begin
  inherited Create(A);
  if A <> 0 then begin
F14 := dep_004CC5C8;
end else begin
F14 := 0;
end;
end;
end.
