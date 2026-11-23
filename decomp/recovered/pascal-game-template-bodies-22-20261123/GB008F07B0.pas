unit GB008F07B0;
interface
type
TV008F07B0 = class;
TV008F07B0 = class(TObject)
  procedure dep_008F07E4;
  function dep_00492324(P0: Single; P1: Single; P2: Single): Integer;
  procedure sub_008F07B0;
end;
procedure dep_00408CE4(P0: Integer); stdcall;
implementation
procedure TV008F07B0.dep_008F07E4;
begin end;
function TV008F07B0.dep_00492324(P0: Single; P1: Single; P2: Single): Integer;
begin Result := 0; end;
procedure dep_00408CE4(P0: Integer); stdcall;
begin end;
procedure TV008F07B0.sub_008F07B0;
begin
  dep_008F07E4;
  dep_00408CE4(dep_00492324(6.165713243029195e-44, 0.0, 1.4153114489680652e-43));
  dep_00408CE4(dep_00492324(6.165713243029195e-44, 1.401298464324817e-45, 1.4293244336113134e-43));
end;
end.
