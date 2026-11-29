{$H+,I-,R-,O+,W-}
unit GB004056C0_Q3;
interface
type
  StrRec = packed record
    refCnt: Longint;
    length: Longint;
  end;
const
  skew = SizeOf(StrRec);
function _LStrLen(const s: AnsiString): Longint;
implementation
function _LStrLen(const s: AnsiString): Longint;

asm
        { ->    EAX str }

        TEST    EAX,EAX
        JE      @@done
        MOV     EAX,[EAX-skew].StrRec.length;
@@done:
end;
end.
