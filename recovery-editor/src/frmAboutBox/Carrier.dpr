library Carrier;

uses
  OSWGraphicsFormats, frmAboutBox;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TAboutBox;
    1: Result := @FormAboutBox;
  end;
end;

// A class that is reached only through class methods or "is" is linked as nil
function KeepClass(Index: Integer): TClass; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TOSWGraphicFormats;
  end;
end;

exports
  Keep, KeepClass;

begin
end.
