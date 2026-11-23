unit GB007703E8;
interface
type
TV007703E8 = class;
TV007703E8 = class(TObject)
  function dep_00770440(const P0: AnsiString): Integer;
  procedure dep_0076D678(P0: Integer);
  procedure sub_007703E8(A: AnsiString; B: Integer);
end;
implementation
function TV007703E8.dep_00770440(const P0: AnsiString): Integer;
begin Result := 0; end;
procedure TV007703E8.dep_0076D678(P0: Integer);
begin end;
procedure TV007703E8.sub_007703E8(A: AnsiString; B: Integer);
var T0: Integer;
begin
  T0 := dep_00770440(A);
  if T0 = 0 then Exit;
  dep_0076D678(T0);
end;
end.
