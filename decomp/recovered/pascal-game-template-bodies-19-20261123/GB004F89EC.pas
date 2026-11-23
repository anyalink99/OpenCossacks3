unit GB004F89EC;
interface
type
TV004F89EC = class;
TV004F89EC = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Integer;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3(P0: Integer); virtual;
  constructor Create(A: Integer);
end;
implementation
procedure TV004F89EC.V0;
begin end;
procedure TV004F89EC.V1;
begin end;
procedure TV004F89EC.V2;
begin end;
procedure TV004F89EC.V3(P0: Integer);
begin end;
constructor TV004F89EC.Create(A: Integer);
begin
  V3(0);
  F1C := A;
end;
end.
