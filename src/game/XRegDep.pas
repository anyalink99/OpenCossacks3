unit XRegDep;

interface

uses Windows, Registry;

var
  gIsAppInDEPExceptionList: Boolean = False; // @addr $8FA2E8 @indirect $8FCD0C

function RegistryValueType(DataType: TRegDataType): Cardinal; // @addr $607444
function RegistryDataType(ValueType: Cardinal): TRegDataType; // @addr $607474
function ReadRegistryData(Registry: TRegistry; const Name: AnsiString;
  Buffer: Pointer; BufferSize: Integer; var DataType: TRegDataType): Integer; // @addr $60749C
function ReadRegistryString(Registry: TRegistry; const Name: AnsiString): AnsiString; // @addr $6074EC
function WriteRegistryData(Registry: TRegistry; const Name: AnsiString;
  Buffer: Pointer; BufferSize: Integer; DataType: TRegDataType): Boolean; // @addr $607564
function WriteRegistryString(Registry: TRegistry; const Name, Value: AnsiString): Boolean; // @addr $6075A8
function HasDEPCompatibility(FileName: AnsiString): Boolean; // @addr $6075D4
function SetDEPCompatibility(FileName: AnsiString): Boolean; // @addr $607758
function ReadRootRegistryString(Root: Cardinal; const Key, Name: AnsiString): AnsiString; // @addr $6078E8

implementation

uses Forms, SysUtils;

{ @routine $607444 RegistryValueType }
function RegistryValueType(DataType: TRegDataType): Cardinal;
begin
  case DataType of
    rdString: Result := REG_SZ;
    rdExpandString: Result := REG_EXPAND_SZ;
    rdInteger: Result := REG_DWORD;
    rdBinary: Result := REG_BINARY;
  else
    Result := REG_NONE;
  end;
end;
{ @end $607444 }

{ @routine $607474 RegistryDataType }
function RegistryDataType(ValueType: Cardinal): TRegDataType;
begin
  if ValueType = REG_SZ then Result := rdString
  else if ValueType = REG_EXPAND_SZ then Result := rdExpandString
  else if ValueType = REG_DWORD then Result := rdInteger
  else if ValueType = REG_BINARY then Result := rdBinary
  else Result := rdUnknown;
end;
{ @end $607474 }

{ @routine $60749C ReadRegistryData }
function ReadRegistryData(Registry: TRegistry; const Name: AnsiString;
  Buffer: Pointer; BufferSize: Integer; var DataType: TRegDataType): Integer;
var
  ValueType: Cardinal;
begin
  ValueType := 0;
  if RegQueryValueEx(Registry.CurrentKey, PChar(Name), nil, @ValueType,
    Buffer, @BufferSize) <> ERROR_SUCCESS then
    Result := 0
  else
    Result := BufferSize;
  DataType := RegistryDataType(ValueType);
end;
{ @end $60749C }

{ @routine $6074EC ReadRegistryString }
function ReadRegistryString(Registry: TRegistry; const Name: AnsiString): AnsiString;
var
  Len: Integer;
  DataType: TRegDataType;
begin
  Len := Registry.GetDataSize(Name);
  if Len > 0 then
  begin
    SetString(Result, nil, Len);
    ReadRegistryData(Registry, Name, PChar(Result), Len, DataType);
    if (DataType = rdString) or (DataType = rdExpandString) then
      SetLength(Result, StrLen(PChar(Result)))
    else
      Result := '';
  end
  else
    Result := '';
end;
{ @end $6074EC }

{ @routine $607564 WriteRegistryData }
function WriteRegistryData(Registry: TRegistry; const Name: AnsiString;
  Buffer: Pointer; BufferSize: Integer; DataType: TRegDataType): Boolean;
var
  ValueType: Cardinal;
begin
  ValueType := RegistryValueType(DataType);
  Result := RegSetValueEx(Registry.CurrentKey, PChar(Name), 0, ValueType,
    Buffer, BufferSize) = ERROR_SUCCESS;
end;
{ @end $607564 }

{ @routine $6075A8 WriteRegistryString }
function WriteRegistryString(Registry: TRegistry; const Name, Value: AnsiString): Boolean;
begin
  Result := WriteRegistryData(Registry, Name, PChar(Value), Length(Value) + 1, rdString);
end;
{ @end $6075A8 }

{ @routine $6075D4 HasDEPCompatibility }
function HasDEPCompatibility(FileName: AnsiString): Boolean;
var
  Reg: TRegistry;
  Value, Key, ExeName: AnsiString;
  Opened: Boolean;
begin
  Result := False;
  Reg := TRegistry.Create(KEY_READ or $100);
  try
    if FileName = '' then ExeName := Application.ExeName else ExeName := FileName;
    Reg.LazyWrite := False;
    Reg.RootKey := HKEY_LOCAL_MACHINE;
    Key := '\Software\Microsoft\Windows NT\CurrentVersion\AppCompatFlags\Layers';
    Opened := Reg.OpenKey(Key, False);
    if Opened then
    begin
      Value := ReadRegistryString(Reg, ExeName);
      if SameText(Value, 'DisableNXShowUI') then Result := True;
    end;
    Reg.CloseKey;
  finally
    Reg.Free;
  end;
end;
{ @end $6075D4 }

{ @routine $607758 SetDEPCompatibility }
function SetDEPCompatibility(FileName: AnsiString): Boolean;
var
  Reg: TRegistry;
  Value, Key, ExeName: AnsiString;
  Opened: Boolean;
begin
  Result := False;
  Reg := TRegistry.Create(KEY_READ or KEY_WRITE or $100);
  try
    if FileName = '' then ExeName := Application.ExeName else ExeName := FileName;
    Reg.LazyWrite := False;
    Reg.RootKey := HKEY_LOCAL_MACHINE;
    Key := '\Software\Microsoft\Windows NT\CurrentVersion\AppCompatFlags\Layers';
    Opened := Reg.OpenKey(Key, True);
    if Opened then
    begin
      Value := ReadRegistryString(Reg, ExeName);
      if not SameText(Value, 'DisableNXShowUI') then
        Result := WriteRegistryString(Reg, ExeName, 'DisableNXShowUI');
    end;
    Reg.CloseKey;
  finally
    Reg.Free;
  end;
end;
{ @end $607758 }

{ @routine $6078E8 ReadRootRegistryString }
function ReadRootRegistryString(Root: Cardinal; const Key, Name: AnsiString): AnsiString;
var
  Reg: TRegistry;
begin
  Reg := TRegistry.Create(KEY_READ or $100);
  try
    Result := '';
    Reg.LazyWrite := False;
    Reg.RootKey := Root;
    if Reg.OpenKey(Key, False) then Result := ReadRegistryString(Reg, Name);
    Reg.CloseKey;
  finally
    Reg.Free;
  end;
end;
{ @end $6078E8 }

// @unit-initialization $6079B0
// @unit-finalization $607980
initialization
end.
