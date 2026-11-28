unit GT004082C4;
interface
procedure dep_004082C4; stdcall;
implementation
procedure dep_004082C4; external 'kernel32.dll' name 'GetStdHandle';
end.
