unit GT004081BC;
interface
procedure dep_004081BC; stdcall;
implementation
procedure dep_004081BC; external 'kernel32.dll' name 'FindNextFileA';
end.
