unit GT004081CC;
interface
procedure dep_004081CC; stdcall;
implementation
procedure dep_004081CC; external 'kernel32.dll' name 'FlushInstructionCache';
end.
