unit GB0079B6F0;
interface
type
TX = class(TObject)
  function dep_0079BE00(I: Integer): Integer;
  function dep_0079BDC0(I: Integer): Integer;
  procedure dep_0079B7A8(A, B, C: Integer);
  procedure sub_0079B6F0(P: Integer);
end;
implementation
function TX.dep_0079BE00(I: Integer): Integer; begin end;
function TX.dep_0079BDC0(I: Integer): Integer; begin end;
procedure TX.dep_0079B7A8(A, B, C: Integer); begin end;
procedure TX.sub_0079B6F0(P: Integer);
var A, N: Integer;
begin
  A := dep_0079BE00(0); N := dep_0079BDC0(0);
  if N > 0 then dep_0079B7A8(A, A + N - 1, P);
  A := dep_0079BE00(2); N := dep_0079BDC0(2);
  if N > 0 then dep_0079B7A8(A, A + N - 1, P);
  A := dep_0079BE00(1); N := dep_0079BDC0(1);
  if N > 0 then dep_0079B7A8(A, A + N - 1, P);
  A := dep_0079BE00(3); N := dep_0079BDC0(3);
  if N > 0 then dep_0079B7A8(A, A + N - 1, P);
end;
end.
