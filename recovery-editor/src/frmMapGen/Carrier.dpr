library Carrier;

uses
  frmMapGen;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormMapGen;
    1: Result := @FormMapGen;
    2: FormMapGen.Project := nil;
  end;
end;

exports
  Keep;

begin
end.
