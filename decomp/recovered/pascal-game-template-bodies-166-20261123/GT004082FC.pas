unit GT004082FC;
interface
procedure dep_004082FC; stdcall;
implementation
procedure dep_004082FC; external 'kernel32.dll' name 'GetVersion';
end.
