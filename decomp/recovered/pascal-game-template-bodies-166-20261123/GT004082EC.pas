unit GT004082EC;
interface
procedure dep_004082EC; stdcall;
implementation
procedure dep_004082EC; external 'kernel32.dll' name 'GetThreadPriority';
end.
