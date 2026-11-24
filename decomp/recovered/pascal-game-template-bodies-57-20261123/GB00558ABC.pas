unit GB00558ABC;
interface
type
TV00558ABC = class;
TV00558ABC = class(TObject)
  function dep_004056C0: Integer;
  procedure dep_00405920(P0: Integer; P1: Integer; P2: Integer);
  procedure sub_00558ABC(A: Integer; B: Integer);
end;
implementation
function TV00558ABC.dep_004056C0: Integer;
begin Result := 0; end;
procedure TV00558ABC.dep_00405920(P0: Integer; P1: Integer; P2: Integer);
begin end;
procedure TV00558ABC.sub_00558ABC(A: Integer; B: Integer);
begin
  dep_00405920(A, ((dep_004056C0 - A) + 1), B);
end;
end.
