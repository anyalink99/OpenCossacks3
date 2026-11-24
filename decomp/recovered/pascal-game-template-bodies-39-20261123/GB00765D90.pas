unit GB00765D90;
interface
type
TV00765D90 = class;
TP00765D90 = class(TObject) constructor Create; end;
TV00765D90 = class(TP00765D90)
  procedure dep_004CC3C0(P0: Byte);
  constructor Create;
end;
implementation
procedure TV00765D90.dep_004CC3C0(P0: Byte);
begin end;
constructor TP00765D90.Create;
begin end;
constructor TV00765D90.Create;
begin
  inherited Create;
  dep_004CC3C0(1);
end;
end.
