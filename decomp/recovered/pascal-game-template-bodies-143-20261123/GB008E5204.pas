unit GB008E5204;
{$G+}
interface
uses GC008E5204;
var
  dep_00905CDC: Integer;
  dep_00905CE0: Boolean;
  dep_00905F6C: Integer;
function dep_004082E4: Integer; stdcall;
function dep_008E4F58(L: Integer): Integer;
function dep_008E4510: Integer;
procedure sub_008E5204;
implementation
function dep_004082E4: Integer; stdcall; begin Result := 0; end;
function dep_008E4F58(L: Integer): Integer; begin Result := 0; end;
function dep_008E4510: Integer; begin Result := 0; end;
procedure sub_008E5204; begin end;
initialization
  if (dep_008F27F0 = 2) and (dep_008F27F4 >= 5) then
    dep_00905CDC := 3
  else
    dep_00905CDC := dep_008E4F58(dep_004082E4);
  dep_00905F6C := dep_008E4510;
  dep_00905CE0 := dep_008F202C > 0;
end.
