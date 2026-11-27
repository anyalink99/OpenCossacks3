unit GB0050D8A0;
interface
var
  dep_008FBDF8: Pointer;
function dep_00407AE0(R: Pointer): AnsiString;
function dep_0040C758(V: Integer): AnsiString;
procedure Outer(DT: TDateTime);
implementation
function dep_00407AE0(R: Pointer): AnsiString; begin end;
function dep_0040C758(V: Integer): AnsiString; begin end;
procedure Outer(DT: TDateTime);
  function sub_0050D8A0(V, W: Word): AnsiString;
  begin
    if W = $FFFF then begin
      if DT = 0 then Result := dep_00407AE0(dep_008FBDF8)
      else Result := dep_0040C758(V);
    end else
      Result := dep_0040C758(W);
  end;
begin
  sub_0050D8A0(1, 2);
end;
end.
