unit GT005A2F78;
interface
procedure dep_005A2F78; stdcall;
implementation
procedure dep_005A2F78; external 'wsock32.dll' name 'getsockopt';
end.
