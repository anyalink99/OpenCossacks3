unit GT004083F4;
interface
procedure dep_004083F4; stdcall;
implementation
procedure dep_004083F4; external 'kernel32.dll' name 'SetErrorMode';
end.
