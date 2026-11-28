unit GT004082DC;
interface
procedure dep_004082DC; stdcall;
implementation
procedure dep_004082DC; external 'kernel32.dll' name 'GetTempPathA';
end.
