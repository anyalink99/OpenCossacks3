unit DsCodeBuffer;
interface
uses Windows, SysUtils;
{$A8}{$R-}{$Q-}
type
 TProgramBufferView = class
  Native04: array[0..$47] of Byte;
  CodeBuffer: Pointer;
  OwnedVariables: Pointer;
  MemoryProtection: Cardinal;
  ProtectionApplied: Boolean;
  Native59: array[0..2] of Byte;
  CodeSize: Integer;
  procedure InstallCode(Code: Pointer; Size: Integer);
 end;
var BufferErrors: Integer;
function MakeExecutable(Buffer: Pointer; Size, Protection: Cardinal): Cardinal;
procedure ReleaseCode(Buffer: Pointer; Size: Cardinal);
procedure ResizeCode(var Buffer: Pointer; NewSize: Integer; OldSize: Cardinal);
function CodeProtectionNative: Cardinal;
implementation
function MakeExecutable(Buffer: Pointer; Size, Protection: Cardinal): Cardinal;
begin
 Result:=0;
 if (Buffer<>nil)and(Size>0)and(Protection<>0)then begin
  if FlushInstructionCache(GetCurrentProcess,Buffer,Size)then begin
   if not VirtualProtect(Buffer,Size,Protection,Result)then begin
    Inc(BufferErrors); Sleep(0);
   end;
  end else Inc(BufferErrors);
 end;
end;
procedure ReleaseCode(Buffer: Pointer; Size: Cardinal);
begin
 FlushInstructionCache(GetCurrentProcess,Buffer,Size);
 FreeMem(Buffer);
end;
procedure ResizeCode(var Buffer: Pointer; NewSize: Integer; OldSize: Cardinal);
begin
 FlushInstructionCache(GetCurrentProcess,Buffer,OldSize);
 ReallocMem(Buffer,NewSize);
end;
procedure TProgramBufferView.InstallCode(Code: Pointer; Size: Integer);
var OldProtection: Cardinal; Applied: Boolean;
begin
 if CodeBuffer<>nil then ReleaseCode(CodeBuffer,CodeSize);
 if (Code<>nil)and(Size>0)then begin
  OldProtection:=MakeExecutable(Code,Size,CodeProtectionNative);
  Applied:=OldProtection<>0;
  if not Applied then Inc(BufferErrors);
 end;
 CodeBuffer:=Code; CodeSize:=Size;
 MemoryProtection:=OldProtection; ProtectionApplied:=Applied;
end;
function CodeProtectionNative: Cardinal;
begin raise Exception.Create('already accepted native protection policy'); end;
end.
