{$H+,I-,R-,O+,W-}
unit GB004056C8_U71;
interface
type
  StrRec = packed record
    refCnt: Longint;
    length: Longint;
  end;
const
  skew = SizeOf(StrRec);
procedure dep_00405454(var dest; const source);
procedure dep_00405A4C(var str: AnsiString; newLength: Integer);
procedure dep_00403104(const Source; var Dest; Count: Integer);
procedure       _LStrCat{var dest: AnsiString; source: AnsiString};
implementation
procedure dep_00405454(var dest; const source);
begin
end;
procedure dep_00405A4C(var str: AnsiString; newLength: Integer);
begin
end;
procedure dep_00403104(const Source; var Dest; Count: Integer);
begin
end;
procedure       _LStrCat{var dest: AnsiString; source: AnsiString};
asm
        { ->    EAX     pointer to dest }
        {       EDX source              }

        TEST    EDX,EDX
        JE      @@exit

        MOV     ECX,[EAX]
        TEST    ECX,ECX
        JE      dep_00405454

        PUSH    EBX
        PUSH    ESI
        PUSH    EDI
        MOV     EBX,EAX
        MOV     ESI,EDX
        MOV     EDI,[ECX-skew].StrRec.length

        MOV     EDX,[ESI-skew].StrRec.length
        ADD     EDX,EDI
        CMP     ESI,ECX
        JE      @@appendSelf

        CALL    dep_00405A4C
        MOV     EAX,ESI
        MOV     ECX,[ESI-skew].StrRec.length

@@appendStr:
        MOV     EDX,[EBX]
        ADD     EDX,EDI
        CALL    dep_00403104
        POP     EDI
        POP     ESI
        POP     EBX
        RET

@@appendSelf:
        CALL    dep_00405A4C
        MOV     EAX,[EBX]
        MOV     ECX,EDI
        JMP     @@appendStr

@@exit:
end;
end.
