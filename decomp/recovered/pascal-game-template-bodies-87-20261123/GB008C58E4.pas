unit GB008C58E4;
interface
type
TX = class(TObject)
  procedure sub_008C58E4(Sender: TObject; var Key: Char);
end;
function dep_00408994(K: Integer): SmallInt; stdcall;
implementation
function dep_00408994(K: Integer): SmallInt; stdcall; begin Result := 0; end;
procedure TX.sub_008C58E4(Sender: TObject; var Key: Char);
begin
  if (Key = ' ') and (dep_00408994($11) < 0) then Key := #0;
end;
end.
