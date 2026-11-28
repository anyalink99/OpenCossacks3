unit GT00408204;
interface
procedure dep_00408204; stdcall;
implementation
procedure dep_00408204; external 'kernel32.dll' name 'InterlockedIncrement';
end.
