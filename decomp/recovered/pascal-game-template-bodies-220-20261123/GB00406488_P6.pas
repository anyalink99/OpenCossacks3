unit GB00406488_P6;
//VA 00406488
//SYM _CopyRecord
//NOTE BASM: System._CopyRecord is hand-written assembler in the Delphi 7 RTL (System.pas), copied with its callees as dep_ stubs
interface
procedure _CopyRecord{ dest, source, typeInfo: Pointer };
implementation
const
  { TTypeKind values tested by the RTL (System.pas) }
  tkLString = 10; tkWString = 11; tkVariant = 12; tkArray = 13; tkRecord = 14;
  tkInterface = 15; tkDynArray = 17;
  reInvalidPtr = 2;
{ System callees, bound to their native addresses }
procedure dep_00403104(const Source; var Dest; Count: Integer); begin end;   { Move }
procedure dep_00405454(var Dest: AnsiString; const Source: AnsiString); begin end; { _LStrAsg }
procedure dep_00405B84(var Dest: WideString; const Source: WideString); begin end; { _WStrAsg }
procedure dep_00406470(var Dest: TVarData; const Source: TVarData); begin end;     { _VarCopy }
procedure dep_004065A4; begin end;                                           { _CopyArray }
procedure dep_00407634(var Dest: IInterface; const Source: IInterface); begin end; { _IntfCopy }
procedure dep_00406EB8(var Dest: Pointer; Source: Pointer; TypeInfo: Pointer); begin end; { _DynArrayAsg }
procedure dep_00403064(ErrorCode: Byte); begin end;                          { Error }

procedure _CopyRecord{ dest, source, typeInfo: Pointer };
asm
        { ->    EAX pointer to dest             }
        {       EDX pointer to source           }
        {       ECX pointer to typeInfo         }
        PUSH    EBX
        PUSH    ESI
        PUSH    EDI
        PUSH    EBP

        MOV     EBX,EAX
        MOV     ESI,EDX

        { EDI -> managed field table, EBP = field count, [ESP] = record size }
        XOR     EAX,EAX
        MOV     AL,[ECX+1]
        LEA     EDI,[ECX+EAX+2+8]
        MOV     EBP,[EDI-4]
        XOR     EAX,EAX
        MOV     ECX,[EDI-8]
        PUSH    ECX
@@loop:
        { move the unmanaged bytes before the next managed field }
        MOV     ECX,[EDI+4]
        SUB     ECX,EAX
        JLE     @@nomove1
        MOV     EDX,EAX
        ADD     EAX,ESI
        ADD     EDX,EBX
        CALL    dep_00403104
@@noMove1:
        MOV     EAX,[EDI+4]

        MOV     EDX,[EDI]
        MOV     EDX,[EDX]
        MOV     CL,[EDX]

        CMP     CL,tkLString
        JE      @@LString
        CMP     CL,tkWString
        JE      @@WString
        CMP     CL,tkVariant
        JE      @@Variant
        CMP     CL,tkArray
        JE      @@Array
        CMP     CL,tkRecord
        JE      @@Record
        CMP     CL,tkInterface
        JE      @@Interface
        CMP     CL,tkDynArray
        JE      @@DynArray
        MOV     AL,reInvalidPtr
        POP     EBP
        POP     EDI
        POP     ESI
        POP     EBX
        JMP     dep_00403064

@@LString:
        MOV     EDX,[ESI+EAX]
        ADD     EAX,EBX
        CALL    dep_00405454
        MOV     EAX,4
        JMP     @@common

@@WString:
        MOV     EDX,[ESI+EAX]
        ADD     EAX,EBX
        CALL    dep_00405B84
        MOV     EAX,4
        JMP     @@common

@@Variant:
        LEA     EDX,[ESI+EAX]
        ADD     EAX,EBX
        CALL    dep_00406470
        MOV     EAX,16
        JMP     @@common

@@Array:
        XOR     ECX,ECX
        MOV     CL,[EDX+1]
        PUSH    dword ptr [EDX+ECX+2]
        PUSH    dword ptr [EDX+ECX+2+4]
        MOV     ECX,[EDX+ECX+2+8]
        MOV     ECX,[ECX]
        LEA     EDX,[ESI+EAX]
        ADD     EAX,EBX
        CALL    dep_004065A4
        POP     EAX
        JMP     @@common

@@Record:
        XOR     ECX,ECX
        MOV     CL,[EDX+1]
        MOV     ECX,[EDX+ECX+2]
        PUSH    ECX
        MOV     ECX,EDX
        LEA     EDX,[ESI+EAX]
        ADD     EAX,EBX
        CALL    _CopyRecord
        POP     EAX
        JMP     @@common

@@Interface:
        MOV     EDX,[ESI+EAX]
        ADD     EAX,EBX
        CALL    dep_00407634
        MOV     EAX,4
        JMP     @@common

@@DynArray:
        MOV     ECX,EDX
        MOV     EDX,[ESI+EAX]
        ADD     EAX,EBX
        CALL    dep_00406EB8
        MOV     EAX,4

@@common:
        { advance past the managed field }
        ADD     EAX,[EDI+4]
        ADD     EDI,8
        DEC     EBP
        JNZ     @@loop

        { move the unmanaged tail }
        POP     ECX
        SUB     ECX,EAX
        JLE     @@noMove2
        LEA     EDX,[EBX+EAX]
        ADD     EAX,ESI
        CALL    dep_00403104
@@noMove2:

        POP     EBP
        POP     EDI
        POP     ESI
        POP     EBX
end;
end.
