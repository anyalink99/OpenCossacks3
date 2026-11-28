unit GT005A2FD8;
interface
procedure dep_005A2FD8; stdcall;
implementation
procedure dep_005A2FD8; external 'wsock32.dll' name 'gethostbyname';
end.
