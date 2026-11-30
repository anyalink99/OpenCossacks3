{$H+,I-,R-,O+,W-}
unit GB00403DEC_V1x;
interface
threadvar
  dep_0090D004: Integer;
procedure dep_00403D98;
function _WriteSpaces(var t: TTextRec; cnt: Longint): Pointer;
implementation
procedure dep_00403D98;
begin
end;

function _WriteSpaces(var t: TTextRec; cnt: Longint): Pointer;
{$IFDEF PUREPASCAL}
const
  s64Spaces = '                                                                ';
begin
  Result := @t;
  while cnt > 64 do
  begin
    dep_00403D98(t, s64Spaces, 64);
    if dep_0090D004 <> 0 then Exit;
    Dec(cnt, 64);
  end;
  if cnt > 0 then
    dep_00403D98(t, s64Spaces, cnt);
end;
{$ELSE}
const
  spCnt = 64;
asm
// -> EAX Pointer to text record
//  EDX Number of spaces (<= 0: None)

        MOV     ECX,EDX
@@loop:
{$IFDEF PIC}
        LEA     EDX, [EBX] + offset @@spBuf
{$ELSE}
        MOV     EDX,offset @@spBuf
{$ENDIF}

        CMP     ECX,spCnt
        JLE     @@1

        SUB     ECX,spCnt
        PUSH    EAX
        PUSH    ECX
        MOV     ECX,spCnt
        CALL    dep_00403D98
        CALL    SysInit.@GetTLS
        CMP     [EAX].dep_0090D004,0
        JNE     @@error
        POP     ECX
        POP     EAX
        JMP     @@loop

@@error:
        POP ECX
        POP EAX
        JMP     @@exit

@@spBuf:  // 64 spaces
        DB '                                                                ';
@@1:
        TEST  ECX,ECX
        JG  dep_00403D98
@@exit:
end;
{$ENDIF}
end.
