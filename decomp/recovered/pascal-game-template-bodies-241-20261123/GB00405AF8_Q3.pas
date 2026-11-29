{$H+,I-,R-,O+,W-}
unit GB00405AF8_Q3;
interface
type
  StrRec = packed record
    refCnt: Longint;
    length: Longint;
  end;
const
  skew = SizeOf(StrRec);
function dep_00403DEC(var t: TTextRec; cnt: Longint): Pointer;
function dep_00403D98(var t: TTextRec; const b; cnt : Longint): Pointer;
function _WriteLString(var t: TTextRec; const s: AnsiString; width: Longint): Pointer;
implementation
function dep_00403DEC(var t: TTextRec; cnt: Longint): Pointer;
begin
end;
function dep_00403D98(var t: TTextRec; const b; cnt : Longint): Pointer;
begin
end;
function _WriteLString(var t: TTextRec; const s: AnsiString; width: Longint): Pointer;

asm
        { ->    EAX     Pointer to text record  }
        {       EDX     Pointer to AnsiString   }
        {       ECX     Field width             }

        PUSH    EBX

        MOV     EBX,EDX

        MOV     EDX,ECX
        XOR     ECX,ECX
        TEST    EBX,EBX
        JE      @@skip
        MOV     ECX,[EBX-skew].StrRec.length
        SUB     EDX,ECX
@@skip:
        PUSH    ECX
        CALL dep_00403DEC
        POP     ECX

        MOV     EDX,EBX
        POP     EBX
        JMP dep_00403D98
end;
end.
