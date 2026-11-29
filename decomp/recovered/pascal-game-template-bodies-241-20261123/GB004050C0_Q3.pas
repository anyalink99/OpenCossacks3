{$H+,I-,R-,O+,W-}
unit GB004050C0_Q3;
interface
function dep_00407AE0(ResStringRec: PResStringRec): string;
procedure _InitResStrings;
implementation
function dep_00407AE0(ResStringRec: PResStringRec): string;
begin
end;
procedure _InitResStrings;
asm
        { ->    EAX     Pointer to init table               }
        {                 record                            }
        {                   cnt: Integer;                   }
        {                   tab: array [1..cnt] record      }
        {                      variableAddress: Pointer;    }
        {                      resStringAddress: Pointer;   }
        {                   end;                            }
        {                 end;                              }
        { EBX = caller's GOT for PIC callers, 0 for non-PIC }


        PUSH    EBX
        XOR     EBX,EBX

        PUSH    EDI
        PUSH    ESI
        MOV     EDI,[EBX+EAX]
        LEA     ESI,[EBX+EAX+4]
@@loop:
        MOV     EAX,[ESI+4]       { load resStringAddress   }
        MOV     EDX,[ESI]         { load variableAddress    }
        ADD     EAX,EBX
        ADD     EDX,EBX
        CALL    dep_00407AE0
        ADD     ESI,8
        DEC     EDI
        JNZ     @@loop

        POP     ESI
        POP     EDI

        POP     EBX

end;
end.
