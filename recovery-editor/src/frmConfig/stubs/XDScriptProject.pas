unit XDScriptProject;

interface

function DScriptGetAvailableResolutionsToActiveParser(WideScreen: Boolean; MinWidth, MinHeight: Integer): Boolean; stdcall; // @0077989C

implementation

function DScriptGetAvailableResolutionsToActiveParser(WideScreen: Boolean; MinWidth, MinHeight: Integer): Boolean; stdcall; {@0077989C}
begin
  Result := False;
end;

end.
