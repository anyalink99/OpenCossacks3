unit GB004A07EC;
interface
type
TD0042817C = class(TObject) constructor dep_0042817C(const FileName: AnsiString; Mode: Word); end;
TD0042817CC = class of TD0042817C;
TX = class(TObject)
  procedure dep_004A0844(S: TD0042817C);
  procedure sub_004A07EC(const FileName: AnsiString);
end;
var dep_00422C0C: TD0042817CC;
implementation
constructor TD0042817C.dep_0042817C(const FileName: AnsiString; Mode: Word); begin end;
procedure TX.dep_004A0844(S: TD0042817C); begin end;
procedure TX.sub_004A07EC(const FileName: AnsiString);
var S: TD0042817C;
begin
  S := dep_00422C0C.dep_0042817C(FileName, $FFFF);
  try
    dep_004A0844(S);
  finally
    S.Free;
  end;
end;
end.
