unit GT004082D4;
interface
procedure dep_004082D4; stdcall;
implementation
procedure dep_004082D4; external 'kernel32.dll' name 'GetSystemInfo';
end.
