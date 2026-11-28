unit GT005A3018;
interface
procedure dep_005A3018; stdcall;
implementation
procedure dep_005A3018; external 'wsock32.dll' name 'WSAStartup';
end.
