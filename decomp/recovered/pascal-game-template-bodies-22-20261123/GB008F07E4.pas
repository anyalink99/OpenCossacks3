unit GB008F07E4;
interface
type
TV008F07E4 = class;
TV008F07E4 = class(TObject)
  function dep_00492324(P0: Single): Integer;
  procedure sub_008F07E4;
end;
procedure dep_00408EAC(P0: Integer); stdcall;
implementation
function TV008F07E4.dep_00492324(P0: Single): Integer;
begin Result := 0; end;
procedure dep_00408EAC(P0: Integer); stdcall;
begin end;
procedure TV008F07E4.sub_008F07E4;
begin
  dep_00408EAC(dep_00492324(1.4153114489680652e-43));
  dep_00408EAC(dep_00492324(1.4293244336113134e-43));
end;
end.
