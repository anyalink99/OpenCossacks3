unit GB004065A4_P6;
//VA 004065A4
//SYM _CopyArray
//NOTE BASM: System._CopyArray is hand-written assembler in the Delphi 7 RTL (System.pas), copied with its callees as dep_ stubs
interface
procedure _CopyArray{ dest, source, typeInfo: Pointer; cnt: Integer };
implementation
const
  { TTypeKind values tested by the RTL (System.pas) }
  tkLString = 10; tkWString = 11; tkVariant = 12; tkArray = 13; tkRecord = 14;
  tkInterface = 15; tkDynArray = 17;
  reInvalidPtr = 2;
{ System callees, bound to their native addresses }
procedure dep_00405454(var Dest: AnsiString; const Source: AnsiString); begin end; { _LStrAsg }
procedure dep_00405B84(var Dest: WideString; const Source: WideString); begin end; { _WStrAsg }
procedure dep_00406470(var Dest: TVarData; const Source: TVarData); begin end;     { _VarCopy }
procedure dep_00406488; begin end;                                           { _CopyRecord }
procedure dep_00407634(var Dest: IInterface; const Source: IInterface); begin end; { _IntfCopy }
procedure dep_00406EB8(var Dest: Pointer; Source: Pointer; TypeInfo: Pointer); begin end; { _DynArrayAsg }
procedure dep_00403064(ErrorCode: Byte); begin end;                          { Error }

procedure _CopyArray{ dest, source, typeInfo: Pointer; cnt: Integer };
asm
        { ->    EAX pointer to dest             }
        {       EDX pointer to source           }
        {       ECX pointer to typeInfo         }
        {       [ESP+4] count                   }
        PUSH    EBX
        PUSH    ESI
        PUSH    EDI
        PUSH    EBP

        MOV     EBX,EAX
        MOV     ESI,EDX
        MOV     EDI,ECX
        MOV     EBP,[ESP+4+4*4]

        MOV     CL,[EDI]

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
        MOV     EAX,EBX
        MOV     EDX,[ESI]
        CALL    dep_00405454
        ADD     EBX,4
        ADD     ESI,4
        DEC     EBP
        JNE     @@LString
        JMP     @@exit

@@WString:
        MOV     EAX,EBX
        MOV     EDX,[ESI]
        CALL    dep_00405B84
        ADD     EBX,4
        ADD     ESI,4
        DEC     EBP
        JNE     @@WString
        JMP     @@exit

@@Variant:
        MOV     EAX,EBX
        MOV     EDX,ESI
        CALL    dep_00406470
        ADD     EBX,16
        ADD     ESI,16
        DEC     EBP
        JNE     @@Variant
        JMP     @@exit

@@Array:
        { element type info follows the type name }
        XOR     ECX,ECX
        MOV     CL,[EDI+1]
        LEA     EDI,[EDI+ECX+2]
@@ArrayLoop:
        MOV     EAX,EBX
        MOV     EDX,ESI
        MOV     ECX,[EDI+8]
        PUSH    dword ptr [EDI+4]
        CALL    _CopyArray
        ADD     EBX,[EDI]
        ADD     ESI,[EDI]
        DEC     EBP
        JNE     @@ArrayLoop
        JMP     @@exit

@@Record:
        MOV     EAX,EBX
        MOV     EDX,ESI
        MOV     ECX,EDI
        CALL    dep_00406488
        XOR     EAX,EAX
        MOV     AL,[EDI+1]
        ADD     EBX,[EDI+EAX+2]
        ADD     ESI,[EDI+EAX+2]
        DEC     EBP
        JNE     @@Record
        JMP     @@exit

@@Interface:
        MOV     EAX,EBX
        MOV     EDX,[ESI]
        CALL    dep_00407634
        ADD     EBX,4
        ADD     ESI,4
        DEC     EBP
        JNE     @@Interface
        JMP     @@exit

@@DynArray:
        MOV     EAX,EBX
        MOV     EDX,[ESI]
        MOV     ECX,EDI
        CALL    dep_00406EB8
        ADD     EBX,4
        ADD     ESI,4
        DEC     EBP
        JNE     @@DynArray

@@exit:
        POP     EBP
        POP     EDI
        POP     ESI
        POP     EBX
        RET     4
end;
end.
