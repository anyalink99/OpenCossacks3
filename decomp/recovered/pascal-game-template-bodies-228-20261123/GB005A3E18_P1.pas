unit GB005A3E18_P1;
interface
uses WinSock;
var
  dep_00903DD8: Integer;
  dep_00903DDC: string;
  dep_00903DE0: TWSAData;
  dep_00903F74: TInAddr;
function dep_005A3018(wVersionRequired: Word; var WSData: TWSAData): Integer; stdcall;
function dep_005A2FE8(name: PChar; len: Integer): Integer; stdcall;
function dep_005A2FD8(name: PChar): PHostEnt; stdcall;
function dep_005A3020: Integer; stdcall;
function dep_0040D690(const Str: PChar): Cardinal;
implementation
var HostEnt: PHostEnt;
function dep_005A3018(wVersionRequired: Word; var WSData: TWSAData): Integer; stdcall; begin Result := 0; end;
function dep_005A2FE8(name: PChar; len: Integer): Integer; stdcall; begin Result := 0; end;
function dep_005A2FD8(name: PChar): PHostEnt; stdcall; begin Result := nil; end;
function dep_005A3020: Integer; stdcall; begin Result := 0; end;
function dep_0040D690(const Str: PChar): Cardinal; begin Result := 0; end;
initialization
  if dep_005A3018($101, dep_00903DE0) = 0 then
  begin
    dep_00903DDC := 'localhost';
    SetLength(dep_00903DDC, 255);
    dep_00903DD8 := 0;
    if dep_005A2FE8(@dep_00903DDC[1], Length(dep_00903DDC)) = 0 then
    begin
      dep_00903DDC := Copy(dep_00903DDC, 1, dep_0040D690(PChar(dep_00903DDC)));
      HostEnt := dep_005A2FD8(PChar(dep_00903DDC));
      if HostEnt <> nil then
      begin
        dep_00903F74.S_addr := PInteger(HostEnt^.h_addr_list^)^;
        dep_00903DD8 := dep_00903F74.S_addr;
      end;
    end;
    dep_005A3020;
  end;
end.
