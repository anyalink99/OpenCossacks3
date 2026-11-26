unit GB0040D310;
interface
function dep_0040D12C(const FileName: AnsiString): AnsiString;
function dep_00411C34(const S1, S2: AnsiString): Boolean;
function dep_0040D27C(const FileName: AnsiString): AnsiString;
function dep_0040D2E0(var Lead: PChar): PChar;
function dep_0040D1C0(const FileName: AnsiString): AnsiString;
function sub_0040D310(const BaseName, DestName: AnsiString): AnsiString;
implementation
function dep_0040D12C(const FileName: AnsiString): AnsiString; begin end;
function dep_00411C34(const S1, S2: AnsiString): Boolean; begin Result := False; end;
function dep_0040D27C(const FileName: AnsiString): AnsiString; begin end;
function dep_0040D2E0(var Lead: PChar): PChar; begin Result := nil; end;
function dep_0040D1C0(const FileName: AnsiString): AnsiString; begin end;
function sub_0040D310(const BaseName, DestName: AnsiString): AnsiString;
var
  BasePath, DestPath: AnsiString;
  BaseLead, DestLead: PChar;
  BasePtr, DestPtr: PChar;
  A1: Pointer absolute BasePath;
  A2: Pointer absolute DestPath;
  A3: Pointer absolute BaseLead;
  A4: Pointer absolute DestLead;
  BPA: Pointer absolute BasePtr;
  DPA: Pointer absolute DestPtr;
begin
  if dep_00411C34(dep_0040D12C(BaseName), dep_0040D12C(DestName)) then
  begin
    BasePath := dep_0040D27C(BaseName);
    UniqueString(BasePath);
    DestPath := dep_0040D27C(DestName);
    UniqueString(DestPath);
    BaseLead := Pointer(BasePath);
    BasePtr := dep_0040D2E0(BaseLead);
    DestLead := Pointer(DestPath);
    DestPtr := dep_0040D2E0(DestLead);
    while (BasePtr <> nil) and (DestPtr <> nil) and dep_00411C34(BasePtr, DestPtr) do
    begin
      BasePtr := dep_0040D2E0(BaseLead);
      DestPtr := dep_0040D2E0(DestLead);
    end;
    Result := '';
    while BaseLead <> nil do
    begin
      Result := Result + '..' + '\';
      dep_0040D2E0(BaseLead);
    end;
    if (DestPtr <> nil) and (DestPtr^ <> #0) then
      Result := Result + DestPtr + '\';
    if DestLead <> nil then
      Result := Result + DestLead;
    Result := Result + dep_0040D1C0(DestName);
  end
  else
    Result := DestName;
end;
end.
