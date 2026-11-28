unit GT005A2F80;
interface
procedure dep_005A2F80; stdcall;
implementation
procedure dep_005A2F80; external 'wsock32.dll' name 'htons';
end.
