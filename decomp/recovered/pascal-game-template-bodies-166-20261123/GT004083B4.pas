unit GT004083B4;
interface
procedure dep_004083B4; stdcall;
implementation
procedure dep_004083B4; external 'kernel32.dll' name 'QueryPerformanceFrequency';
end.
