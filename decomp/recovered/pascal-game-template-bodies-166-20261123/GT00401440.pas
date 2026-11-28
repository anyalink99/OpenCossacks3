unit GT00401440;
interface
procedure dep_00401440; stdcall;
implementation
procedure dep_00401440; external 'kernel32.dll' name 'GetCurrentThreadId';
end.
