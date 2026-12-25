library Carrier;

uses
  StdCtrls, frmPFXThor;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormPFXThor;
    1: Result := @FormPFXThor;
    2: Result := @ReleaseFormPFXThor;
  end;
end;

// A class that is reached only through class methods or "is" is linked as nil
function KeepClass(Index: Integer): TClass; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TComboBox;
  end;
end;

exports
  Keep, KeepClass;

begin
end.
