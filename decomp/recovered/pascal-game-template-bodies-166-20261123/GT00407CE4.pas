unit GT00407CE4;
interface
procedure dep_00407CE4; stdcall;
implementation
procedure dep_00407CE4; external 'kernel32.dll' name 'TlsGetValue';
end.
