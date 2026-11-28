unit GT004081F4;
interface
procedure dep_004081F4; stdcall;
implementation
procedure dep_004081F4; external 'kernel32.dll' name 'InterlockedDecrement';
end.
