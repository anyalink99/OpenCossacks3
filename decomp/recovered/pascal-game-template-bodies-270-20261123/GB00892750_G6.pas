unit GB00892750_G6;
{@KEY 00892750} {@SYM CountFiles} {@SIZE 382} {@NOTE hand-written: recursive file count of a directory through the OSWApplicationFileIO FindFirst/FindNext/FindClose wrappers (TSearchRec local, try/except); size 382 = index row 365 B plus its 17-byte handler tail, which no index row owns}
interface
uses SysUtils;
function dep_004C3198(const Path: string; Attr: Integer; out F: TSearchRec): Integer; {FindFirst}
function dep_004C31C4(var F: TSearchRec): Integer; {FindNext}
procedure dep_004C31CC(var F: TSearchRec); {FindClose}
function CountFiles(Dir: string; Recursive: Boolean): Integer;
implementation
function dep_004C3198(const Path: string; Attr: Integer; out F: TSearchRec): Integer; begin Result := 0; end;
function dep_004C31C4(var F: TSearchRec): Integer; begin Result := 0; end;
procedure dep_004C31CC(var F: TSearchRec); begin end;
function CountFiles(Dir: string; Recursive: Boolean): Integer;
var
  SR: TSearchRec;
begin
  try
    Result := 0;
    if dep_004C3198(Dir + '\' + '*', -1, SR) = 0 then
    begin
      repeat
        if (SR.Attr and faDirectory) = faDirectory then
        begin
          if Recursive and (SR.Name <> '.') and (SR.Name <> '..') then
            Inc(Result, CountFiles(Dir + '\' + SR.Name, Recursive));
        end
        else
          Inc(Result);
      until dep_004C31C4(SR) <> 0;
      dep_004C31CC(SR);
    end;
  except
  end;
end;
end.
