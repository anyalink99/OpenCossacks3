unit GT004014AC;
interface
procedure dep_004014AC; stdcall;
implementation
procedure dep_004014AC; external 'kernel32.dll' name 'EnterCriticalSection';
end.
