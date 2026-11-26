unit GB008096DC;
interface
type
TX = class(TObject)
  function dep_00809634: Single;
  procedure sub_008096DC(I: Integer);
end;
procedure dep_004A698C(S: Single);
implementation
function TX.dep_00809634: Single; begin Result := 0; end;
procedure dep_004A698C(S: Single); begin end;
procedure TX.sub_008096DC(I: Integer);
begin
  dep_004A698C(dep_00809634 * I);
end;
end.
