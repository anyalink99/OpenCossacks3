unit GC00738544_X5;
{ OSWApplicationFileIO: its wrappers of the SysUtils file search (bound to the native routines) }
interface
uses SysUtils;
function dep_004C3198(const Path: string; Attr: Integer; out F: TSearchRec): Integer;  { FindFirst }
function dep_004C31C4(var F: TSearchRec): Integer;  { FindNext }
procedure dep_004C31CC(var F: TSearchRec);  { FindClose }
function dep_004C3618(const FileName: string): Boolean;  { FileExists }
implementation
function dep_004C3198(const Path: string; Attr: Integer; out F: TSearchRec): Integer; begin Result := 0; end;
function dep_004C31C4(var F: TSearchRec): Integer; begin Result := 0; end;
procedure dep_004C31CC(var F: TSearchRec); begin end;
function dep_004C3618(const FileName: string): Boolean; begin Result := False; end;
end.
