unit GB004AA6F8_P1;
{ OSWVectorLists (GLScene VectorLists heritage): linear search in an Integer vector. }
interface
function IntegerSearch(Item: Integer; List: Pointer; Count: Integer): Integer;
implementation
function IntegerSearch(Item: Integer; List: Pointer; Count: Integer): Integer;
// returns the index of the first Item in List[0..Count-1], or -1
asm
        PUSH    EDI
        TEST    ECX, ECX
        JZ      @@NotFound
        MOV     EDI, EDX                // EDI := List
        MOV     EDX, ECX                // keep Count
        REPNE   SCASD                   // scan for EAX = Item
        JE      @@FoundIt
@@NotFound:
        XOR     EAX, EAX
        DEC     EAX                     // Result := -1
        POP     EDI
        RET
@@FoundIt:
        SUB     EDX, ECX
        DEC     EDX
        MOV     EAX, EDX                // Result := Count - remaining - 1
        POP     EDI
end;
end.
