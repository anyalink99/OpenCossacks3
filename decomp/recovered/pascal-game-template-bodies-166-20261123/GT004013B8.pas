unit GT004013B8;
interface
procedure dep_004013B8; stdcall;
implementation
procedure dep_004013B8; external 'kernel32.dll' name 'GetStartupInfoA';
end.
