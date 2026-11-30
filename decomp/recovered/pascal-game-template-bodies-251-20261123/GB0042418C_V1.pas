{$R-,T-,X+,H+,B-}
unit GB0042418C_V1;
interface
uses Windows, SysUtils, Types, RTLConsts, TypInfo, Classes;
type
  PFieldClassTable = ^TFieldClassTable;
  TFieldClassTable = packed record
    Count: Smallint;
    Classes: array[0..8191] of ^TPersistentClass;
  end;
function GetFieldClassTable(AClass: TClass): PFieldClassTable; assembler;
implementation
function GetFieldClassTable(AClass: TClass): PFieldClassTable; assembler;
asm
        MOV     EAX,[EAX].vmtFieldTable
        OR      EAX,EAX
        JE      @@1
        MOV     EAX,[EAX+2].Integer
@@1:
end;
end.
