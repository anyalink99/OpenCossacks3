unit GB00891CF0_I4;
//VA 00891CF0
//SYM GetFileVersion
//SIZE 284
//BIND Windows.GetFileVersionInfoSize=0040849C
//BIND Windows.GetFileVersionInfo=00408494
//BIND Windows.VerQueryValue=004084A4
//NOTE hand-written Pascal (P12 draft): the no-resource case exits early, so PChar(FileName) stays one common subexpression and Handle is the last local
interface
uses Windows;

{ Reads the four parts of a file's version resource (all 0 and False when it has none). }
function GetFileVersion(FileName: string; var Major, Minor, Release, Build: Integer): Boolean;

implementation

function GetFileVersion(FileName: string; var Major, Minor, Release, Build: Integer): Boolean;
var
  VerInfoSize: DWORD;
  VerInfo: Pointer;
  FixedInfo: PVSFixedFileInfo;
  FixedInfoSize: UINT;
  Handle: DWORD;
begin
  Result := False;
  VerInfoSize := GetFileVersionInfoSize(PChar(FileName), Handle);
  if VerInfoSize = 0 then
  begin
    Major := 0;
    Minor := 0;
    Release := 0;
    Build := 0;
    Exit;
  end;
  GetMem(VerInfo, VerInfoSize);
  try
    GetFileVersionInfo(PChar(FileName), 0, VerInfoSize, VerInfo);
    VerQueryValue(VerInfo, '', Pointer(FixedInfo), FixedInfoSize);
    Major := FixedInfo^.dwFileVersionMS shr 16;
    Minor := FixedInfo^.dwFileVersionMS and $FFFF;
    Release := FixedInfo^.dwFileVersionLS shr 16;
    Build := FixedInfo^.dwFileVersionLS and $FFFF;
    Result := True;
  finally
    FreeMem(VerInfo, FixedInfoSize);
  end;
end;
end.
