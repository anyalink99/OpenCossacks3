unit GB008940FC;
interface
type
TRF = (rfReplaceAll, rfIgnoreCase);
TRFS = set of TRF;
TX = class(TObject)
  function sub_008940FC(P: Pointer): AnsiString;
end;
function dep_004A17E8(P: Pointer): AnsiString;
function dep_00412404(const S, OldPattern, NewPattern: AnsiString; Flags: TRFS): AnsiString;
implementation
function dep_004A17E8(P: Pointer): AnsiString; begin end;
function dep_00412404(const S, OldPattern, NewPattern: AnsiString; Flags: TRFS): AnsiString; begin end;
function TX.sub_008940FC(P: Pointer): AnsiString;
begin
  Result := dep_00412404(dep_004A17E8(P), '\\', '\', [rfReplaceAll, rfIgnoreCase]);
  if (Length(Result) >= 2) and (Result[1] = '.') and (Result[2] = '\') then
    Delete(Result, 1, 2);
end;
end.
