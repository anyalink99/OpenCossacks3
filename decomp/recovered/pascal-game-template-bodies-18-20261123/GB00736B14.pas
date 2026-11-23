unit GB00736B14;
interface
type
TV00736B14 = class;
TV00736B14 = class(TObject)
  function dep_00736B08: Integer;
  procedure dep_005BA670(P0: Integer);
  procedure sub_00736B14(A: Integer; B: Integer);
end;
function dep_008CE8D0(const P0: AnsiString): AnsiString;
implementation
function TV00736B14.dep_00736B08: Integer;
begin Result := 0; end;
procedure TV00736B14.dep_005BA670(P0: Integer);
begin end;
function dep_008CE8D0(const P0: AnsiString): AnsiString;
begin Result := ''; end;
procedure TV00736B14.sub_00736B14(A: Integer; B: Integer);
var L4: AnsiString;
begin
  if A <> dep_00736B08 then begin
L4 := dep_008CE8D0('DoLanClientDisconnect need restore player to cmPC');
end;
  dep_005BA670(A);
end;
end.
