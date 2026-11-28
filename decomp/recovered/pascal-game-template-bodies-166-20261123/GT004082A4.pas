unit GT004082A4;
interface
procedure dep_004082A4; stdcall;
implementation
procedure dep_004082A4; external 'kernel32.dll' name 'GetModuleFileNameA';
end.
