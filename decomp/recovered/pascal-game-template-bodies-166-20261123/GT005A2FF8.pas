unit GT005A2FF8;
interface
procedure dep_005A2FF8; stdcall;
implementation
procedure dep_005A2FF8; external 'wsock32.dll' name 'WSAAsyncGetHostByName';
end.
