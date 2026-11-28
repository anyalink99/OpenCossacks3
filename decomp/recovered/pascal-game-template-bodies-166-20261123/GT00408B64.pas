unit GT00408B64;
interface
procedure dep_00408B64; stdcall;
implementation
procedure dep_00408B64; external 'user32.dll' name 'GetWindowThreadProcessId';
end.
