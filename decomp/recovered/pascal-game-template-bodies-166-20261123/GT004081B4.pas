unit GT004081B4;
interface
procedure dep_004081B4; stdcall;
implementation
procedure dep_004081B4; external 'kernel32.dll' name 'FindFirstFileA';
end.
