unit GT00401430;
interface
procedure dep_00401430; stdcall;
implementation
procedure dep_00401430; external 'kernel32.dll' name 'InterlockedIncrement';
end.
