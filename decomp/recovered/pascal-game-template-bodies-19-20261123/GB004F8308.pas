unit GB004F8308;
interface
type
TV004F8308 = class;
TV004F8308 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Integer;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3(P0: Integer); virtual;
  constructor Create(A: Integer);
end;
implementation
procedure TV004F8308.V0;
begin end;
procedure TV004F8308.V1;
begin end;
procedure TV004F8308.V2;
begin end;
procedure TV004F8308.V3(P0: Integer);
begin end;
constructor TV004F8308.Create(A: Integer);
begin
  F1C := A;
  V3(0);
end;
end.
