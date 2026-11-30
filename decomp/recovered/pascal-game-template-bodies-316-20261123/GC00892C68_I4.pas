unit GC00892C68_I4;
{ routines of other units of the game image (bound to the native routines): the OSWApplicationFileIO wrappers of
  the SysUtils file search and SysUtils.SameText }
interface
uses SysUtils;
function dep_004C3198(const Path: string; Attr: Integer; out F: TSearchRec): Integer;  { FindFirst }
function dep_004C31C4(var F: TSearchRec): Integer;  { FindNext }
procedure dep_004C31CC(var F: TSearchRec);  { FindClose }
function dep_0040BE30(const S1, S2: string): Boolean;  { SysUtils.SameText }
implementation
function dep_004C3198(const Path: string; Attr: Integer; out F: TSearchRec): Integer; begin Result := 0; end;
function dep_004C31C4(var F: TSearchRec): Integer; begin Result := 0; end;
procedure dep_004C31CC(var F: TSearchRec); begin end;
function dep_0040BE30(const S1, S2: string): Boolean; begin Result := False; end;
end.
