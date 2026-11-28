unit GT005A2FC8;
interface
procedure dep_005A2FC8; stdcall;
implementation
procedure dep_005A2FC8; external 'wsock32.dll' name 'setsockopt';
end.
