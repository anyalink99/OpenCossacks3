unit GT004082E4;
interface
procedure dep_004082E4; stdcall;
implementation
procedure dep_004082E4; external 'kernel32.dll' name 'GetThreadLocale';
end.
