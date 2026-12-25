library Carrier;

uses
  frmAnimationsLibrary;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormAnimationsLibrary;
    1: Result := @FormAnimationsLibrary;
    2: Result := @TFormAnimationsLibrary.SetAnimationsLib;
    3: Result := @TFormAnimationsLibrary.Refresh;
  end;
end;

exports
  Keep;

begin
end.
