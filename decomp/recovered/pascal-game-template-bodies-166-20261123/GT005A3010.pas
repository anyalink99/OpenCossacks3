unit GT005A3010;
interface
procedure dep_005A3010; stdcall;
implementation
procedure dep_005A3010; external 'wsock32.dll' name 'WSAGetLastError';
end.
