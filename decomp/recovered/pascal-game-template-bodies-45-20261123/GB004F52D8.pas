unit GB004F52D8;
interface
type
TV004F52D8 = class;
TV004F52D8 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3(P0: Integer; P1: Byte); virtual;
  procedure dep_004F52A0(P0: Integer);
  constructor Create(A: Integer; S0: Byte);
end;
implementation
procedure TV004F52D8.V0;
begin end;
procedure TV004F52D8.V1;
begin end;
procedure TV004F52D8.V2;
begin end;
procedure TV004F52D8.V3(P0: Integer; P1: Byte);
begin end;
procedure TV004F52D8.dep_004F52A0(P0: Integer);
begin end;
constructor TV004F52D8.Create(A: Integer; S0: Byte);
begin
  V3(0, S0);
  dep_004F52A0(A);
end;
end.
