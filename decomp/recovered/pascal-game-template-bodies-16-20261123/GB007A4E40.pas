unit GB007A4E40;
interface
type
TV007A4E40 = class;
TV007A4E40 = class(TObject)
  function dep_007A4B94: Integer;
  procedure sub_007A4E40(A: Integer);
end;
procedure dep_007A4964(P0: Integer; P1: Integer);
implementation
function TV007A4E40.dep_007A4B94: Integer;
begin Result := 0; end;
procedure dep_007A4964(P0: Integer; P1: Integer);
begin end;
procedure TV007A4E40.sub_007A4E40(A: Integer);
begin
  if dep_007A4B94 = 0 then Exit;
  dep_007A4964(dep_007A4B94, A);
end;
end.
