unit GT005A3020;
interface
procedure dep_005A3020; stdcall;
implementation
procedure dep_005A3020; external 'wsock32.dll' name 'WSACleanup';
end.
