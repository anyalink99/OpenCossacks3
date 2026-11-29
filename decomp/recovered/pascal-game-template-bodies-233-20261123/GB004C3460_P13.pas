unit GB004C3460_P13;
//VA 004C3460 SIZE 408
//SYM CreateFileZipStream
//NOTE hand-written: OSWApplicationFileIO stream factory (ApplicationFileIO CreateFileStream extended: hook procvar, handler object, zip writer/reader, memory or file stream; failures logged); entry extended over its finally handler tail
interface
uses SysUtils, Classes;
type
TAFIOCreateFileStream = function(const fileName: string; mode: Word; inMemory: Boolean): TStream;
TAFIOFileStreamHandler = class(TObject)
public
  function dep_004C398C(const fileName: string; mode: Word; inMemory: Boolean): TStream;
end;
{ TC<slot> names the native classes whose VMT self-pointer slot is read (the prover binds class references by these names) }
TC004A15F0 = class(TStream)  { TOSWZipWriter }
public
  constructor dep_004A1D00(const FileName: string);
end;
TC004A1558 = class(TStream)  { TOSWDMemoryStream }
public
  constructor dep_004A1B78(const FileName: string; Mode: Word);
end;
TC004A1684 = class(TStream)  { TOSWZipReader }
public
  constructor dep_004A1EF0(AStream: TStream; AOwnsStream: Boolean);
end;
TC00422C0C = class(THandleStream)  { Classes.TFileStream }
public
  constructor dep_0042817C(const FileName: string; Mode: Word);
end;
TC004A0714 = class(TObject)  { TZipFile }
public
  class function dep_004A1340(Stream: TStream): Boolean;  { stream holds a zip archive }
end;
var
  dep_008F4D3C: TAFIOCreateFileStream;
  dep_008F4D48: TAFIOFileStreamHandler;
function CreateFileZipStream(const fileName: string; mode: Word; inMemory: Boolean): TStream;
implementation
function TAFIOFileStreamHandler.dep_004C398C(const fileName: string; mode: Word; inMemory: Boolean): TStream; begin Result := nil; end;
constructor TC004A15F0.dep_004A1D00(const FileName: string); begin end;
constructor TC004A1558.dep_004A1B78(const FileName: string; Mode: Word); begin end;
constructor TC004A1684.dep_004A1EF0(AStream: TStream; AOwnsStream: Boolean); begin end;
constructor TC00422C0C.dep_0042817C(const FileName: string; Mode: Word); begin end;
class function TC004A0714.dep_004A1340(Stream: TStream): Boolean; begin Result := False; end;
function dep_0040D0A4(const FileName: string): string; begin Result := FileName; end;  { SysUtils.ExtractFilePath }
procedure dep_004C322C(const Dir: string); begin end;  { creates the directory }
function dep_004A17E8(const FileName: string): string; begin Result := FileName; end;
function dep_008CECB0(const Msg: AnsiString): AnsiString; begin Result := Msg; end;  { debug log }
function CreateFileZipStream(const fileName: string; mode: Word; inMemory: Boolean): TStream;
begin
  Result := nil;
  try
    if Assigned(dep_008F4D3C) then
      Result := dep_008F4D3C(fileName, mode, inMemory);
    if Result = nil then begin
      if Assigned(dep_008F4D48) then
        Result := dep_008F4D48.dep_004C398C(fileName, mode, inMemory);
      if Result = nil then
        if (mode and 1) <> 0 then begin
          dep_004C322C(dep_0040D0A4(fileName));
          Result := TC004A15F0.dep_004A1D00(dep_004A17E8(fileName));
        end else if inMemory then
          Result := TC004A1558.dep_004A1B78(dep_004A17E8(fileName), mode)
        else
          Result := TC00422C0C.dep_0042817C(dep_004A17E8(fileName), mode);
    end;
    if (mode and 1) = 0 then
      if TC004A0714.dep_004A1340(Result) then
        Result := TC004A1684.dep_004A1EF0(Result, True);
  except
    Result.Free;
    Result := nil;
  end;
  if Result = nil then
    dep_008CECB0('CreateFileZipStream: ' + fileName);
end;
end.
