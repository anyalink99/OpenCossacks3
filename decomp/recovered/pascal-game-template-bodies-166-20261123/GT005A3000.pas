unit GT005A3000;
interface
procedure dep_005A3000; stdcall;
implementation
procedure dep_005A3000; external 'wsock32.dll' name 'WSAAsyncGetServByName';
end.
