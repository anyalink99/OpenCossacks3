unit GB00614B48;
interface
type
TX = class(TObject)
  procedure dep_00614EC4;
  function dep_00614ED0: Integer;
  function sub_00614B48(const S: AnsiString): Integer;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
procedure TX.dep_00614EC4; begin end;
function TX.dep_00614ED0: Integer; begin Result := 0; end;
function TX.sub_00614B48(const S: AnsiString): Integer;
begin
  if dep_0040BE30(S, 'Clear') then
    dep_00614EC4
  else if dep_0040BE30(S, 'Count') then
    Result := dep_00614ED0
  else
    Result := -1;
end;
end.
