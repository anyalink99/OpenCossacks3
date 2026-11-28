unit GT004083FC;
interface
procedure dep_004083FC; stdcall;
implementation
procedure dep_004083FC; external 'kernel32.dll' name 'SetEvent';
end.
