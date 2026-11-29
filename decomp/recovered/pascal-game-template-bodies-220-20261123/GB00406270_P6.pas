unit GB00406270_P6;
//VA 00406270
//SYM _FinalizeArray
//NOTE BASM: System._FinalizeArray is hand-written assembler in the Delphi 7 RTL (System.pas, non-PUREPASCAL branch), copied with its callees as dep_ stubs
interface
procedure _FinalizeArray(p: Pointer; typeInfo: Pointer; elemCount: Cardinal);
implementation
const
  { TTypeKind values tested by the RTL (System.pas) }
  tkLString = 10; tkWString = 11; tkVariant = 12; tkArray = 13; tkRecord = 14;
  tkInterface = 15; tkDynArray = 17;
  reInvalidPtr = 2;
{ System callees, bound to their native addresses }
procedure dep_00405400(var S: AnsiString); begin end;               { _LStrClr }
procedure dep_00405424(var S; Count: Integer); begin end;           { _LStrArrayClr }
procedure dep_00405B48(var S: WideString); begin end;               { _WStrClr }
procedure dep_00405B60(var S; Count: Integer); begin end;           { _WStrArrayClr }
procedure dep_00406258(var V: TVarData); begin end;                 { _VarClr }
procedure dep_00406224(P: Pointer; TypeInfo: Pointer); begin end;   { _FinalizeRecord }
procedure dep_0040761C(var Intf: IInterface); begin end;            { _IntfClear }
procedure dep_00406E7C(var A: Pointer; TypeInfo: Pointer); begin end; { _DynArrayClear }
procedure dep_00403064(ErrorCode: Byte); begin end;                 { Error }

procedure _FinalizeArray(p: Pointer; typeInfo: Pointer; elemCount: Cardinal);
asm
        { ->    EAX     pointer to data to be finalized         }
        {       EDX     pointer to type info describing data    }
        {       ECX     number of elements of that type         }
        CMP     ECX, 0                        { no array -> nop }
        JE      @@zerolength

        PUSH    EAX
        PUSH    EBX
        PUSH    ESI
        PUSH    EDI
        MOV     EBX,EAX
        MOV     ESI,EDX
        MOV     EDI,ECX

        { dispatch on the type kind; EDX = length of the type name }
        XOR     EDX,EDX
        MOV     AL,[ESI]
        MOV     DL,[ESI+1]

        CMP     AL,tkLString
        JE      @@LString
        CMP     AL,tkWString
        JE      @@WString
        CMP     AL,tkVariant
        JE      @@Variant
        CMP     AL,tkArray
        JE      @@Array
        CMP     AL,tkRecord
        JE      @@Record
        CMP     AL,tkInterface
        JE      @@Interface
        CMP     AL,tkDynArray
        JE      @@DynArray
        JMP     @@error

@@LString:
        CMP     ECX,1
        MOV     EAX,EBX
        JG      @@LStringArray
        CALL    dep_00405400
        JMP     @@exit
@@LStringArray:
        MOV     EDX,ECX
        CALL    dep_00405424
        JMP     @@exit

@@WString:
        CMP     ECX,1
        MOV     EAX,EBX
        JG      @@WStringArray
        CALL    dep_00405B48
        JMP     @@exit
@@WStringArray:
        MOV     EDX,ECX
        CALL    dep_00405B60
        JMP     @@exit

@@Variant:
        { 16-byte variants, one at a time }
        MOV     EAX,EBX
        ADD     EBX,16
        CALL    dep_00406258
        DEC     EDI
        JG      @@Variant
        JMP     @@exit

@@Array:
        { element type info, size and count follow the type name }
        PUSH    EBP
        MOV     EBP,EDX
@@ArrayLoop:
        MOV     EDX,[ESI+EBP+2+8]
        MOV     EAX,EBX
        ADD     EBX,[ESI+EBP+2]
        MOV     ECX,[ESI+EBP+2+4]
        MOV     EDX,[EDX]
        CALL    _FinalizeArray
        DEC     EDI
        JG      @@ArrayLoop
        POP     EBP
        JMP     @@exit

@@Record:
        PUSH    EBP
        MOV     EBP,EDX
@@RecordLoop:
        { inv: EDI = number of array elements to finalize }
        MOV     EAX,EBX
        ADD     EBX,[ESI+EBP+2]
        MOV     EDX,ESI
        CALL    dep_00406224
        DEC     EDI
        JG      @@RecordLoop
        POP     EBP
        JMP     @@exit

@@Interface:
        MOV     EAX,EBX
        ADD     EBX,4
        CALL    dep_0040761C
        DEC     EDI
        JG      @@Interface
        JMP     @@exit

@@DynArray:
        MOV     EAX,EBX
        MOV     EDX,ESI
        ADD     EBX,4
        CALL    dep_00406E7C
        DEC     EDI
        JG      @@DynArray
        JMP     @@exit

@@error:
        POP     EDI
        POP     ESI
        POP     EBX
        POP     EAX
        MOV     AL,reInvalidPtr
        JMP     dep_00403064

@@exit:
        POP     EDI
        POP     ESI
        POP     EBX
        POP     EAX
@@zerolength:
end;
end.
