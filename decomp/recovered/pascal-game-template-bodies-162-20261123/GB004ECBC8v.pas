unit GB004ECBC8v;
interface
type
TRec = record X, Y, Z: Integer; end;
TP = class(TObject)
  procedure dep_004ED028(K: Integer; var A: Integer; B: Integer);
  procedure M(var A: Integer; B: Integer);
end;
implementation
procedure TP.dep_004ED028(K: Integer; var A: Integer; B: Integer); begin end;
procedure TP.M(var A: Integer; B: Integer);
begin
  dep_004ED028(2, A, B);
end;
end.
