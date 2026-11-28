unit GT00407CEC;
interface
procedure dep_00407CEC; stdcall;
implementation
procedure dep_00407CEC; external 'kernel32.dll' name 'TlsSetValue';
end.
