unit GameUnit205;
{$I oc3.inc}

{ Local host name and IPv4 address, resolved once at unit initialization (0x5A3E18). }

interface

var
  G00903DD8: LongInt;     { local IPv4 address (network order), 0 if unresolved }
  G00903DDC: AnsiString;  { local host name, 'localhost' by default }
  G00903F74: LongInt;     { copy of the resolved address }

function Sub_005A3D98: LongInt;     { 0x5A3D98 }
function Sub_005A3DA0: AnsiString;  { 0x5A3DA0 }

implementation

uses Windows, SysUtils, WinSock;

var
  GWSAData: TWSAData;     { 0x903DE0 }

function Sub_005A3D98: LongInt;
begin
  Result := G00903DD8;
end;

function Sub_005A3DA0: AnsiString;
begin
  Result := G00903DDC;
end;

procedure InitLocalHost;
var
  H: PHostEnt;
begin
  if WSAStartup($101, GWSAData) <> 0 then
    Exit;
  G00903DDC := 'localhost';
  SetLength(G00903DDC, 255);
  G00903DD8 := 0;
  if gethostname(PAnsiChar(G00903DDC), Length(G00903DDC)) = 0 then
  begin
    G00903DDC := Copy(G00903DDC, 1, StrLen(PAnsiChar(G00903DDC)));
    H := gethostbyname(PAnsiChar(G00903DDC));
    if H <> nil then
    begin
      G00903F74 := PLongInt(H^.h_addr_list^)^;
      G00903DD8 := G00903F74;
    end;
  end;
  WSACleanup;
end;

initialization
  InitLocalHost;

end.
