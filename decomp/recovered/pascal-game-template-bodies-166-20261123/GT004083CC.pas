unit GT004083CC;
interface
procedure dep_004083CC; stdcall;
implementation
procedure dep_004083CC; external 'kernel32.dll' name 'ResetEvent';
end.
