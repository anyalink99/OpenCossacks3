unit GB005DEB28;
interface
uses GC005DEB28;
type
TX = class(TObject)
  procedure dep_005DEA50(const A: AnsiString; const B: WideString);
  procedure sub_005DEB28(const S: WideString);
end;
implementation
function dep_0053E000(const Sub, S: WideString): Integer; begin Result := 0; end;
function dep_0053E0A4(const S: WideString; I, N: Integer): WideString; begin end;
procedure TX.dep_005DEA50(const A: AnsiString; const B: WideString); begin end;
procedure TX.sub_005DEB28(const S: WideString);
var P: Integer;
begin
  P := dep_0053E000('=', S);
  if P > 0 then
    dep_005DEA50(dep_0053E0A4(S, 1, P - 1), dep_0053E0A4(S, P + 1, Length(S)))
  else
    dep_005DEA50(S, dep_008F27EC);
end;
end.
