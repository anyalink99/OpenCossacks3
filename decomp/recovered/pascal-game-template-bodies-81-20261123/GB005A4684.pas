unit GB005A4684;
//sym TX.sub_005A4684
//size 118
interface
type
TL = class(TObject)
  procedure dep_005A4140(const S: AnsiString);
end;
TX = class(TObject)
  function dep_00425C6C: TL;
  function dep_00425DDC: Integer;
  function sub_005A4684: TL;
end;
function dep_0040C758(V: Integer): AnsiString;
implementation
function dep_0040C758(V: Integer): AnsiString; begin end;
procedure TL.dep_005A4140(const S: AnsiString); begin end;
function TX.dep_00425C6C: TL; begin Result := nil; end;
function TX.dep_00425DDC: Integer; begin Result := 0; end;
function TX.sub_005A4684: TL;
begin
  Result := dep_00425C6C;
  Result.dep_005A4140('DefaultName' + dep_0040C758(dep_00425DDC - 1));
end;
end.
