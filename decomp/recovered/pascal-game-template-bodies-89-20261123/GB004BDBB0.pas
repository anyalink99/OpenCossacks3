unit GB004BDBB0;
interface
var dep_00902DFC: Pointer;
    dep_00902E00: Pointer;
function dep_004BDC04(const A, B: AnsiString): Boolean;
function sub_004BDBB0: Boolean;
implementation
function dep_004BDC04(const A, B: AnsiString): Boolean; begin Result := False; end;
function sub_004BDBB0: Boolean;
begin
  if (dep_00902DFC = nil) or (dep_00902E00 = nil) then
    Result := dep_004BDC04('opengl32.dll', 'GLU32.dll')
  else Result := True;
end;
end.
