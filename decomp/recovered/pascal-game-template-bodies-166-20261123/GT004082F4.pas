unit GT004082F4;
interface
procedure dep_004082F4; stdcall;
implementation
procedure dep_004082F4; external 'kernel32.dll' name 'GetTickCount';
end.
