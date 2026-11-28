unit GT005A2F90;
interface
procedure dep_005A2F90; stdcall;
implementation
procedure dep_005A2F90; external 'wsock32.dll' name 'inet_ntoa';
end.
