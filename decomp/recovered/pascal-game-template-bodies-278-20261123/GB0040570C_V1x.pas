{$H+,I-,R-,O+,W-}
unit GB0040570C_V1x;
interface
procedure dep_00403104(const Source; var Dest; count : Integer);
procedure dep_00405454(var dest; source: Pointer);
function dep_004054C4(length: Longint): Pointer;
procedure dep_004056C8;
procedure       _LStrCat3{var dest:AnsiString; source1: AnsiString; source2: AnsiString};
implementation
procedure dep_00403104(const Source; var Dest; count : Integer);
begin
end;
procedure dep_00405454(var dest; source: Pointer);
begin
end;
function dep_004054C4(length: Longint): Pointer;
begin
end;
procedure dep_004056C8;
begin
end;

type
  PStrRec = ^StrRec;
  StrRec = packed record
    refCnt: Longint;
    length: Longint;
  end;

const
  skew = SizeOf(StrRec);
  rOff = SizeOf(StrRec); { refCnt offset }
  overHead = SizeOf(StrRec) + 1;
  cNonContinuable = 1;
  cDelphiException = $0EEDFADE;

procedure       _LStrCat3{var dest:AnsiString; source1: AnsiString; source2: AnsiString};
asm
        {     ->EAX = Pointer to dest   }
        {       EDX = source1           }
        {       ECX = source2           }

        TEST    EDX,EDX
        JE      @@assignSource2

        TEST    ECX,ECX
        JE      dep_00405454

        CMP     EDX,[EAX]
        JE      @@appendToDest

        CMP     ECX,[EAX]
        JE      @@theHardWay

        PUSH    EAX
        PUSH    ECX
        CALL    dep_00405454

        POP     EDX
        POP     EAX
        JMP     dep_004056C8

@@theHardWay:

        PUSH    EBX
        PUSH    ESI
        PUSH    EDI

        MOV     EBX,EDX
        MOV     ESI,ECX
        PUSH    EAX

        MOV     EAX,[EBX-skew].StrRec.length
        ADD     EAX,[ESI-skew].StrRec.length
        CALL    dep_004054C4

        MOV     EDI,EAX
        MOV     EDX,EAX
        MOV     EAX,EBX
        MOV     ECX,[EBX-skew].StrRec.length
        CALL    dep_00403104

        MOV     EDX,EDI
        MOV     EAX,ESI
        MOV     ECX,[ESI-skew].StrRec.length
        ADD     EDX,[EBX-skew].StrRec.length
        CALL    dep_00403104

        POP     EAX
        MOV     EDX,EDI
        TEST    EDI,EDI
        JE      @@skip
        DEC     [EDI-skew].StrRec.refCnt    // EDI = local temp str
@@skip:
        CALL    dep_00405454

        POP     EDI
        POP     ESI
        POP     EBX

        JMP     @@exit

@@assignSource2:
        MOV     EDX,ECX
        JMP     dep_00405454

@@appendToDest:
        MOV     EDX,ECX
        JMP     dep_004056C8

@@exit:
end;
end.
