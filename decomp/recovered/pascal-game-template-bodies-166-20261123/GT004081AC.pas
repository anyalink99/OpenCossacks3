unit GT004081AC;
interface
procedure dep_004081AC; stdcall;
implementation
procedure dep_004081AC; external 'kernel32.dll' name 'FindClose';
end.
