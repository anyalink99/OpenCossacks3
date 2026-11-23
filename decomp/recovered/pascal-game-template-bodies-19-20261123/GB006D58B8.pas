unit GB006D58B8;
interface
type
TV006D58B8 = class;
TP006D58B8 = class(TObject) constructor Create(P0: Integer); end;
TV006D58B8 = class(TP006D58B8)
  procedure dep_004CC92C(P0: Byte);
  constructor Create(A: Integer);
end;
implementation
procedure TV006D58B8.dep_004CC92C(P0: Byte);
begin end;
constructor TP006D58B8.Create(P0: Integer);
begin end;
constructor TV006D58B8.Create(A: Integer);
begin
  dep_004CC92C(1);
  inherited Create(A);
end;
end.
