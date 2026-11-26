unit GB008C985C;
interface
type
TFormScriptEvaluate = class(TObject)
  procedure MemoCodeKeyPress(Sender: TObject; var Key: Char);
end;
function dep_00408994(K: Integer): SmallInt; stdcall;
implementation
function dep_00408994(K: Integer): SmallInt; stdcall; begin Result := 0; end;
procedure TFormScriptEvaluate.MemoCodeKeyPress(Sender: TObject; var Key: Char);
begin
  if (Key = ' ') and (dep_00408994(17) < 0) then Key := #0;
end;
end.