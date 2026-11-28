unit GT004082AC;
interface
procedure dep_004082AC; stdcall;
implementation
procedure dep_004082AC; external 'kernel32.dll' name 'GetModuleFileNameA';
end.
