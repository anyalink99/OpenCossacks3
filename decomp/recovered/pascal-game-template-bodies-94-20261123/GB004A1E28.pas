unit GB004A1E28;
interface
type
TC004A0714 = class(TObject)
  procedure dep_004A0D20(P: Pointer);
  function dep_004A1330: Integer;
  function dep_004A0D74(I: Integer): AnsiString;
end;
TC00422D78 = class(TObject)
  constructor dep_0042861C(const S: AnsiString);
end;
TX = class(TObject)
  F4: TC00422D78;
  F8: Integer;
  constructor Create(P: Pointer);
end;
implementation
procedure TC004A0714.dep_004A0D20(P: Pointer); begin end;
function TC004A0714.dep_004A1330: Integer; begin Result := 0; end;
function TC004A0714.dep_004A0D74(I: Integer): AnsiString; begin end;
constructor TC00422D78.dep_0042861C(const S: AnsiString); begin end;
constructor TX.Create(P: Pointer);
var L: TC004A0714;
begin
  inherited Create;
  L := TC004A0714.Create;
  L.dep_004A0D20(P);
  if L.dep_004A1330 > 0 then
    F4 := TC00422D78.dep_0042861C(L.dep_004A0D74(0))
  else
    F4 := nil;
  L.Free;
  F8 := 0;
end;
end.
