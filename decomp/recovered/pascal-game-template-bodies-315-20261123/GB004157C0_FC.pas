unit GB004157C0_FC;

{ FastCode LowerCase (Fastcode project), IA-32 version: hand-written
  assembler. Converts four characters per pass with a branch-free bit trick: the case
  bit $20 is added exactly to the bytes from 'A' to 'Z'. Works from the end of the string. }

interface

procedure dep_00405A4C(var S: string; NewLength: Integer); { System.@LStrSetLength }
procedure dep_00405400(var S: string); { System.@LStrClr }
function LowerCase_IA32(const S: string): string;

implementation

procedure dep_00405A4C(var S: string; NewLength: Integer);
begin
end;

procedure dep_00405400(var S: string);
begin
end;

function LowerCase_IA32(const S: string): string;
asm
        PUSH    EBX
        PUSH    EDI
        PUSH    ESI
        TEST    EAX, EAX
        MOV     ESI, EAX                { ESI = S }
        MOV     EDI, EDX                { EDI = @Result }
        MOV     EAX, EDX
        JE      @@Nil
        MOV     EDX, [ESI-4]            { Length(S) }
        TEST    EDX, EDX
        JE      @@Nil
        MOV     EBX, EDX
        CALL    dep_00405A4C            { SetLength(Result, Length(S)) }
        MOV     EDI, [EDI]              { EDI = Result }
        MOV     EAX, [ESI+EBX-4]        { last four characters (may overlap the next block) }
        MOV     ECX, EAX
        OR      EAX, $80808080          { bit 7 set: no borrow between bytes }
        MOV     EDX, EAX
        SUB     EAX, $5B5B5B5B          { bit 7 clear for bytes >= 'Z'+1 }
        XOR     EDX, ECX                { bit 7 set for bytes < $80 }
        OR      EAX, $80808080
        SUB     EAX, $66666666          { bit 7 set for bytes >= 'A' }
        AND     EAX, EDX                { bit 7 set for 'A'..'Z' }
        SHR     EAX, 2                  { $20 for 'A'..'Z' }
        ADD     ECX, EAX
        MOV     [EDI+EBX-4], ECX
        SUB     EBX, 1
        AND     EBX, -4                 { offset of the last whole dword block }
        JMP     @@Next
@@Nil:                                  { S = '': Result := '' }
        POP     ESI
        POP     EDI
        POP     EBX
        JMP     dep_00405400
@@Loop:                                 { four characters per pass, downwards }
        MOV     EAX, [ESI+EBX]
        MOV     ECX, EAX
        OR      EAX, $80808080
        MOV     EDX, EAX
        SUB     EAX, $5B5B5B5B
        XOR     EDX, ECX
        OR      EAX, $80808080
        SUB     EAX, $66666666
        AND     EAX, EDX
        SHR     EAX, 2
        ADD     ECX, EAX
        MOV     [EDI+EBX], ECX
@@Next:
        SUB     EBX, 4
        JNC     @@Loop
        POP     ESI
        POP     EDI
        POP     EBX
end;

end.
