unit GT004083AC;
interface
procedure dep_004083AC; stdcall;
implementation
procedure dep_004083AC; external 'kernel32.dll' name 'QueryPerformanceCounter';
end.
