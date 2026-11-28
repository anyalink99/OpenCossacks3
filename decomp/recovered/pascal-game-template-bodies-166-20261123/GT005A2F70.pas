unit GT005A2F70;
interface
procedure dep_005A2F70; stdcall;
implementation
procedure dep_005A2F70; external 'wsock32.dll' name 'getsockname';
end.
