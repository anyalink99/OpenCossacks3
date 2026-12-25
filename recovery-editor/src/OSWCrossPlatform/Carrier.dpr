library Carrier;

uses
  OSWCrossPlatform;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := @ShowHtmlURL;
    1: Result := @SavePictureDialog;
    2: Result := @OpenPictureDialog;
    3: Result := @Int64ToKStringFormatted;
    4: Result := @OSWGetFileVersion;
    5: Result := @DeleteDirectory;
  end;
end;

exports
  Keep;

begin
end.
