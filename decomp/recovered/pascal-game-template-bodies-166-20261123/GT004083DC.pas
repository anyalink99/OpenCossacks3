unit GT004083DC;
interface
procedure dep_004083DC; stdcall;
implementation
procedure dep_004083DC; external 'kernel32.dll' name 'SetConsoleCursorPosition';
end.
