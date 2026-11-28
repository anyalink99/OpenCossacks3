unit GB004ECBB8v;
interface
type
TRec = record X, Y, Z: Integer; end;
TP = class(TObject)
  procedure dep_004ECBD8(K: Integer; var A: Integer; B: Integer);
  procedure M(var A: Integer; B: Integer);
end;
implementation
procedure TP.dep_004ECBD8(K: Integer; var A: Integer; B: Integer); begin end;
procedure TP.M(var A: Integer; B: Integer);
begin
  dep_004ECBD8(2, A, B);
end;
end.
