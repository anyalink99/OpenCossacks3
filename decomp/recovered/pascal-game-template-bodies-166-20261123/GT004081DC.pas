unit GT004081DC;
interface
procedure dep_004081DC; stdcall;
implementation
procedure dep_004081DC; external 'kernel32.dll' name 'FormatMessageA';
end.
