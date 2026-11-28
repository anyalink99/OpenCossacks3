unit GT004081A4;
interface
procedure dep_004081A4; stdcall;
implementation
procedure dep_004081A4; external 'kernel32.dll' name 'FileTimeToLocalFileTime';
end.
