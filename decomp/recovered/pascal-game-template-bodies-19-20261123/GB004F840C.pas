unit GB004F840C;
interface
type
TV004F840C = class;
TV004F840C = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Integer;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3(P0: Integer); virtual;
  constructor Create(A: Integer);
end;
implementation
procedure TV004F840C.V0;
begin end;
procedure TV004F840C.V1;
begin end;
procedure TV004F840C.V2;
begin end;
procedure TV004F840C.V3(P0: Integer);
begin end;
constructor TV004F840C.Create(A: Integer);
begin
  F1C := A;
  V3(0);
end;
end.
