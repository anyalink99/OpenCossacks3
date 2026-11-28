unit GT005A2FE0;
interface
procedure dep_005A2FE0; stdcall;
implementation
procedure dep_005A2FE0; external 'wsock32.dll' name 'getservbyname';
end.
