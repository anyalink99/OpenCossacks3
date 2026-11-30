unit GB00417600_OUT2;

interface

procedure dep_004175D4(const S: string);
function StrToInt32_JOH_IA32(const S: string): Integer;

implementation

{ Raises EConvertError (SInvalidInteger) for S. }
procedure dep_004175D4(const S: string);
begin
end;

{ Hand-written FastCode StrToInt kernel (IA32): leading blanks, an optional
  sign, decimal digits or a hexadecimal number ('$', 'x' or '0x' prefix).
  Registers: EDX walks S, EAX accumulates, EBX holds the sign (bit 31) or the
  "digits seen" flag (BL), EDI = Ord('0'), ESI = 9.  Any invalid character or
  an overflow restores the registers and raises through dep_004175D4(S). }
function StrToInt32_JOH_IA32(const S: string): Integer;
asm
        TEST    EAX, EAX
        JE      @@Raise                 { empty string }
        PUSH    EAX                     { keep S for the error }
        PUSH    EBX
        PUSH    EDI
        PUSH    ESI
        MOV     EDX, EAX
        XOR     EBX, EBX
        XOR     EAX, EAX
        MOV     EDI, '0'
        MOV     ESI, 9
@@SkipBlanks:
        MOVZX   ECX, BYTE PTR [EDX]
        INC     EDX
        CMP     CL, ' '
        JE      @@SkipBlanks
        CMP     ECX, EDI
        JLE     @@SignOrZero            { '$', '+', '-', '0' or invalid }
        TEST    CL, $87
        JE      @@CheckX                { 'x' or 'X' }
@@FirstDigit:
        SUB     ECX, EDI
        CMP     ECX, ESI
        JA      @@NotDigit
        MOV     EAX, ECX
        MOVZX   ECX, BYTE PTR [EDX]     { digits 2..9: cannot overflow }
        SUB     ECX, EDI
        CMP     ECX, ESI
        JA      @@EndOfDigits
        LEA     EAX, [EAX+EAX*4]
        LEA     EAX, [ECX+EAX*2]
        MOVZX   ECX, BYTE PTR [EDX+1]
        SUB     ECX, EDI
        CMP     ECX, ESI
        JA      @@EndOfDigits
        LEA     EAX, [EAX+EAX*4]
        LEA     EAX, [ECX+EAX*2]
        MOVZX   ECX, BYTE PTR [EDX+2]
        SUB     ECX, EDI
        CMP     ECX, ESI
        JA      @@EndOfDigits
        LEA     EAX, [EAX+EAX*4]
        LEA     EAX, [ECX+EAX*2]
        MOVZX   ECX, BYTE PTR [EDX+3]
        SUB     ECX, EDI
        CMP     ECX, ESI
        JA      @@EndOfDigits
        LEA     EAX, [EAX+EAX*4]
        LEA     EAX, [ECX+EAX*2]
        MOVZX   ECX, BYTE PTR [EDX+4]
        SUB     ECX, EDI
        CMP     ECX, ESI
        JA      @@EndOfDigits
        LEA     EAX, [EAX+EAX*4]
        LEA     EAX, [ECX+EAX*2]
        MOVZX   ECX, BYTE PTR [EDX+5]
        SUB     ECX, EDI
        CMP     ECX, ESI
        JA      @@EndOfDigits
        LEA     EAX, [EAX+EAX*4]
        LEA     EAX, [ECX+EAX*2]
        MOVZX   ECX, BYTE PTR [EDX+6]
        SUB     ECX, EDI
        CMP     ECX, ESI
        JA      @@EndOfDigits
        LEA     EAX, [EAX+EAX*4]
        LEA     EAX, [ECX+EAX*2]
        MOVZX   ECX, BYTE PTR [EDX+7]
        SUB     ECX, EDI
        CMP     ECX, ESI
        JA      @@EndOfDigits
        LEA     EAX, [EAX+EAX*4]
        LEA     EAX, [ECX+EAX*2]
@@DigitLoop:                            { further digits: check for overflow }
        MOVZX   ECX, BYTE PTR [EDX+8]
        SUB     ECX, EDI
        CMP     ECX, ESI
        JA      @@CheckLimit
        CMP     EAX, $0CCCCCCC          { High(Integer) div 10 }
        JA      @@Fail
        INC     EDX
        LEA     EAX, [EAX+EAX*4]
        LEA     EAX, [ECX+EAX*2]
        JMP     @@DigitLoop
@@NotDigit:
        TEST    BL, BL                  { a lone '0' before? }
        JE      @@Fail
@@EndOfDigits:
        ADD     ECX, EDI                { only the terminator may follow }
        JNE     @@Fail
        SAR     EBX, 31                 { apply the sign }
        XOR     EAX, EBX
        SUB     EAX, EBX
        POP     ESI
        POP     EDI
        POP     EBX
        POP     ECX
        RET
@@CheckLimit:
        CMP     EAX, $80000000
        JB      @@EndOfDigits
        JNE     @@Fail
        TEST    EBX, EBX                { -2147483648 only }
        JS      @@EndOfDigits
@@Fail:
        POP     ESI
        POP     EDI
        POP     EBX
        POP     EAX
@@Raise:
        JMP     dep_004175D4
@@SignOrZero:
        CMP     CL, '$'
        JE      @@Hex
        CMP     CL, '-'
        JE      @@Minus
        CMP     CL, '+'
        JE      @@Sign
        CMP     ECX, EDI
        JNE     @@Fail
        MOVZX   ECX, BYTE PTR [EDX]     { leading '0' }
        MOV     BL, 1
        INC     EDX
        JMP     @@CheckX
@@Minus:
        MOV     EBX, $80000000
@@Sign:
        MOVZX   ECX, BYTE PTR [EDX]
        INC     EDX
        CMP     CL, '$'
        JE      @@Hex
        CMP     ECX, EDI
        JNE     @@AfterZero
        MOVZX   ECX, BYTE PTR [EDX]     { signed leading '0' }
        INC     EBX
        INC     EDX
@@AfterZero:
        TEST    CL, $87
        JNE     @@FirstDigit
@@CheckX:
        OR      CL, $20
        CMP     CL, 'x'
        MOVZX   ECX, BYTE PTR [EDX-1]
        JNE     @@FirstDigit
        MOV     BL, 0
@@Hex:                                  { hexadecimal digits }
        MOVZX   ECX, BYTE PTR [EDX]
        INC     EDX
        SUB     ECX, EDI
        CMP     ECX, ESI
        JBE     @@Hex1
        CMP     CL, 'z' - '0'
        JA      @@NotDigit
        OR      CL, $20
        SUB     CL, 'a' - '0' - 10
        CMP     CL, 15
        JA      @@Fail
@@Hex1:
        MOV     EAX, ECX
        MOVZX   ECX, BYTE PTR [EDX]     { digits 2..8: cannot overflow }
        INC     EDX
        SUB     ECX, EDI
        CMP     ECX, ESI
        JBE     @@Hex2
        CMP     CL, 'z' - '0'
        JA      @@EndOfDigits
        OR      CL, $20
        SUB     CL, 'a' - '0' - 10
        CMP     CL, 15
        JA      @@Fail
@@Hex2:
        SHL     EAX, 4
        ADD     EAX, ECX
        MOVZX   ECX, BYTE PTR [EDX]
        INC     EDX
        SUB     ECX, EDI
        CMP     ECX, ESI
        JBE     @@Hex3
        CMP     CL, 'z' - '0'
        JA      @@EndOfDigits
        OR      CL, $20
        SUB     CL, 'a' - '0' - 10
        CMP     CL, 15
        JA      @@Fail
@@Hex3:
        SHL     EAX, 4
        ADD     EAX, ECX
        MOVZX   ECX, BYTE PTR [EDX]
        INC     EDX
        SUB     ECX, EDI
        CMP     ECX, ESI
        JBE     @@Hex4
        CMP     CL, 'z' - '0'
        JA      @@EndOfDigits
        OR      CL, $20
        SUB     CL, 'a' - '0' - 10
        CMP     CL, 15
        JA      @@Fail
@@Hex4:
        SHL     EAX, 4
        ADD     EAX, ECX
        MOVZX   ECX, BYTE PTR [EDX]
        INC     EDX
        SUB     ECX, EDI
        CMP     ECX, ESI
        JBE     @@Hex5
        CMP     CL, 'z' - '0'
        JA      @@EndOfDigits
        OR      CL, $20
        SUB     CL, 'a' - '0' - 10
        CMP     CL, 15
        JA      @@Fail
@@Hex5:
        SHL     EAX, 4
        ADD     EAX, ECX
        MOVZX   ECX, BYTE PTR [EDX]
        INC     EDX
        SUB     ECX, EDI
        CMP     ECX, ESI
        JBE     @@Hex6
        CMP     CL, 'z' - '0'
        JA      @@EndOfDigits
        OR      CL, $20
        SUB     CL, 'a' - '0' - 10
        CMP     CL, 15
        JA      @@Fail
@@Hex6:
        SHL     EAX, 4
        ADD     EAX, ECX
        MOVZX   ECX, BYTE PTR [EDX]
        INC     EDX
        SUB     ECX, EDI
        CMP     ECX, ESI
        JBE     @@Hex7
        CMP     CL, 'z' - '0'
        JA      @@EndOfDigits
        OR      CL, $20
        SUB     CL, 'a' - '0' - 10
        CMP     CL, 15
        JA      @@Fail
@@Hex7:
        SHL     EAX, 4
        ADD     EAX, ECX
        MOVZX   ECX, BYTE PTR [EDX]
        INC     EDX
        SUB     ECX, EDI
        CMP     ECX, ESI
        JBE     @@Hex8
        CMP     CL, 'z' - '0'
        JA      @@EndOfDigits
        OR      CL, $20
        SUB     CL, 'a' - '0' - 10
        CMP     CL, 15
        JA      @@Fail
@@Hex8:
        SHL     EAX, 4
        ADD     EAX, ECX
@@HexLoop:                              { further hex digits: check for overflow }
        MOVZX   ECX, BYTE PTR [EDX]
        SUB     ECX, EDI
        CMP     ECX, ESI
        JBE     @@HexCheck
        CMP     CL, 'z' - '0'
        JA      @@EndOfDigits
        OR      CL, $20
        SUB     CL, 'a' - '0' - 10
        CMP     CL, 15
        JA      @@Fail
@@HexCheck:
        CMP     EAX, $0FFFFFFF
        JA      @@Fail
        SHL     EAX, 4
        ADD     EAX, ECX
        INC     EDX
        JMP     @@HexLoop
end;

end.
