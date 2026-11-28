unit GT004081FC;
interface
procedure dep_004081FC; stdcall;
implementation
procedure dep_004081FC; external 'kernel32.dll' name 'InterlockedExchange';
end.
