unit GB00508FAC;
interface
type
TV00508FAC = class;
TV00508FAC = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Integer;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3(P0: Integer); virtual;
  constructor Create(A: Integer);
end;
implementation
procedure TV00508FAC.V0;
begin end;
procedure TV00508FAC.V1;
begin end;
procedure TV00508FAC.V2;
begin end;
procedure TV00508FAC.V3(P0: Integer);
begin end;
constructor TV00508FAC.Create(A: Integer);
begin
  F1C := A;
  V3(0);
end;
end.
