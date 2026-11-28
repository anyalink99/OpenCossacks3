unit GT004083D4;
interface
procedure dep_004083D4; stdcall;
implementation
procedure dep_004083D4; external 'kernel32.dll' name 'ResumeThread';
end.
