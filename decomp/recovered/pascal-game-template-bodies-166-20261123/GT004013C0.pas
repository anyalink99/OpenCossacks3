unit GT004013C0;
interface
procedure dep_004013C0; stdcall;
implementation
procedure dep_004013C0; external 'kernel32.dll' name 'GetThreadLocale';
end.
