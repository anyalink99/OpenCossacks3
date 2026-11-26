unit GB00861F94;
//keep ["TC008616E8"]
interface
type
TC008616E8 = class(TObject)
  procedure dep_00861EAC(const S: AnsiString);
end;
TS = class(TObject)
  function dep_00425C6C: TObject;
  function dep_00425DDC: Integer;
  function sub_00861F94: TC008616E8;
end;
function dep_0040C758(V: Integer): AnsiString;
implementation
procedure TC008616E8.dep_00861EAC(const S: AnsiString); begin end;
function TS.dep_00425C6C: TObject; begin Result := nil; end;
function TS.dep_00425DDC: Integer; begin Result := 0; end;
function dep_0040C758(V: Integer): AnsiString; begin Result := ''; end;
function TS.sub_00861F94: TC008616E8;
begin
  Result := dep_00425C6C as TC008616E8;
  Result.dep_00861EAC('SoundLibrary' + dep_0040C758(dep_00425DDC - 1));
end;
end.
