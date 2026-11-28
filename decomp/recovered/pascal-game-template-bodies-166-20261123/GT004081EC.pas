unit GT004081EC;
interface
procedure dep_004081EC; stdcall;
implementation
procedure dep_004081EC; external 'kernel32.dll' name 'FreeLibrary';
end.
