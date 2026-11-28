unit GT004083EC;
interface
procedure dep_004083EC; stdcall;
implementation
procedure dep_004083EC; external 'kernel32.dll' name 'SetEndOfFile';
end.
