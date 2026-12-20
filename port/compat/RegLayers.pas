unit RegLayers;
{$I oc3.inc}

{ Port of the game's unnamed native unit at 0x00607444..0x006079B0 (registry string helpers and the
  AppCompatFlags "DisableNXShowUI" layer check used by the program's main block before anything else).
  Raw RegQueryValueExA/RegSetValueExA on TRegistry.CurrentKey, as the original does. }


interface

uses Windows, SysUtils, Registry;

type
  { Same numbering as the native TRegDataType: rdUnknown, rdString, rdExpandString, rdInteger, rdBinary. }
  TGameRegData = (grdUnknown, grdString, grdExpandString, grdInteger, grdBinary);

function GameRegDataToType(Value: TGameRegData): Integer;                               { 0x00607444 }
function GameTypeToRegData(Value: Integer): TGameRegData;                               { 0x00607474 }
function GameRegGetData(Reg: TRegistry; const Name: AnsiString; Buffer: Pointer;
  BufSize: Integer; var RegData: TGameRegData): Integer;                                { 0x0060749C }
procedure GameRegReadString(Reg: TRegistry; const Name: AnsiString; var Value: AnsiString); { 0x006074EC }
function GameRegPutData(Reg: TRegistry; const Name: AnsiString; Buffer: Pointer;
  BufSize: Integer; RegData: TGameRegData): Boolean;                                    { 0x00607564 }
function GameRegWriteString(Reg: TRegistry; const Name, Value: AnsiString): Boolean;    { 0x006075A8 }
function IsNXLayerSet(FileName: string): Boolean;                                       { 0x006075D4 }
function SetNXLayer(FileName: string): Boolean;                                         { 0x00607758 }
procedure ReadRegString(Root: HKEY; const Key, Name: AnsiString; var S: AnsiString);    { 0x006078E8 }

implementation

uses Forms;

const
  LayersKey = '\Software\Microsoft\Windows NT\CurrentVersion\AppCompatFlags\Layers';
  NXLayer = 'DisableNXShowUI';

function GameRegDataToType(Value: TGameRegData): Integer;
begin
  case Value of
    grdString: Result := REG_SZ;
    grdExpandString: Result := REG_EXPAND_SZ;
    grdInteger: Result := REG_DWORD;
    grdBinary: Result := REG_BINARY;
  else
    Result := REG_NONE;
  end;
end;

function GameTypeToRegData(Value: Integer): TGameRegData;
begin
  if Value = REG_SZ then Result := grdString
  else if Value = REG_EXPAND_SZ then Result := grdExpandString
  else if Value = REG_DWORD then Result := grdInteger
  else if Value = REG_BINARY then Result := grdBinary
  else Result := grdUnknown;
end;

function GameRegGetData(Reg: TRegistry; const Name: AnsiString; Buffer: Pointer;
  BufSize: Integer; var RegData: TGameRegData): Integer;
var
  DataType: DWORD;
  Size: DWORD;
begin
  DataType := REG_NONE;
  Size := BufSize;
  if RegQueryValueExA(Reg.CurrentKey, PAnsiChar(Name), nil, @DataType, Buffer, @Size) <> ERROR_SUCCESS then
    Result := 0
  else
    Result := Size;
  RegData := GameTypeToRegData(DataType);
end;

procedure GameRegReadString(Reg: TRegistry; const Name: AnsiString; var Value: AnsiString);
var
  N: Integer;
  RegData: TGameRegData;
begin
  N := Reg.GetDataSize(string(Name));
  if N > 0 then
  begin
    SetString(Value, nil, N);
    GameRegGetData(Reg, Name, PAnsiChar(Value), N, RegData);
    if RegData in [grdString, grdExpandString] then
      SetLength(Value, StrLen(PAnsiChar(Value)))
    else
      Value := '';
  end
  else
    Value := '';
end;

function GameRegPutData(Reg: TRegistry; const Name: AnsiString; Buffer: Pointer;
  BufSize: Integer; RegData: TGameRegData): Boolean;
begin
  Result := RegSetValueExA(Reg.CurrentKey, PAnsiChar(Name), 0, GameRegDataToType(RegData), Buffer,
    BufSize) = ERROR_SUCCESS;
end;

function GameRegWriteString(Reg: TRegistry; const Name, Value: AnsiString): Boolean;
begin
  Result := GameRegPutData(Reg, Name, PAnsiChar(Value), Length(Value) + 1, grdString);
end;

function IsNXLayerSet(FileName: string): Boolean;
var
  Reg: TRegistry;
  Value: AnsiString;
  Path: string;
begin
  Result := False;
  Reg := TRegistry.Create(KEY_READ or KEY_WOW64_64KEY);
  try
    if FileName = '' then
      Path := Application.ExeName
    else
      Path := FileName;
    Reg.LazyWrite := False;
    Reg.RootKey := HKEY_LOCAL_MACHINE;
    if Reg.OpenKey(LayersKey, False) then
    begin
      GameRegReadString(Reg, AnsiString(Path), Value);
      if SameText(string(Value), NXLayer) then
        Result := True;
    end;
    Reg.CloseKey;
  finally
    Reg.Free;
  end;
end;

function SetNXLayer(FileName: string): Boolean;
var
  Reg: TRegistry;
  Value: AnsiString;
  Path: string;
begin
  Result := False;
  Reg := TRegistry.Create(KEY_READ or KEY_WRITE or KEY_WOW64_64KEY);
  try
    if FileName = '' then
      Path := Application.ExeName
    else
      Path := FileName;
    Reg.LazyWrite := False;
    Reg.RootKey := HKEY_LOCAL_MACHINE;
    if Reg.OpenKey(LayersKey, True) then
    begin
      GameRegReadString(Reg, AnsiString(Path), Value);
      if not SameText(string(Value), NXLayer) then
        Result := GameRegWriteString(Reg, AnsiString(Path), NXLayer);
    end;
    Reg.CloseKey;
  finally
    Reg.Free;
  end;
end;

procedure ReadRegString(Root: HKEY; const Key, Name: AnsiString; var S: AnsiString);
var
  Reg: TRegistry;
begin
  Reg := TRegistry.Create($20119);  { KEY_READ or KEY_WOW64_64KEY }
  try
    S := '';
    Reg.LazyWrite := False;
    Reg.RootKey := Root;
    if Reg.OpenKey(string(Key), False) then
      GameRegReadString(Reg, Name, S);
    Reg.CloseKey;
  finally
    Reg.Free;
  end;
end;

end.
