library Carrier;

uses
  frmMemoEditor;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TMemoEditor;
    1: Result := @MemoEditor;
    2: Result := @ReleaseMemoEditor;
  end;
end;

procedure KeepProperties(Form: TMemoEditor); stdcall;
begin
  Form.Text := Form.Text;
  Form.OnEnter := Form.OnEnter;
  Form.OnExit := Form.OnExit;
end;

exports
  Keep, KeepProperties;

begin
end.
