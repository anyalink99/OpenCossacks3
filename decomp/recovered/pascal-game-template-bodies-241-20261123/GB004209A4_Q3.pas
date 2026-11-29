{$LONGSTRINGS ON}
{$OPTIMIZATION ON}
{$STACKFRAMES OFF}
{$BOOLEVAL OFF}
unit GB004209A4_Q3;
interface
uses Windows, Types, SysUtils, VarUtils, Variants;
function dep_0041FC20(const Left, Right: TVarData; const OpCode: TVarOp): TVarCompareResult;
procedure _VarCmpEQ(const Left, Right: TVarData); // result is set in the flags
implementation
function dep_0041FC20(const Left, Right: TVarData; const OpCode: TVarOp): TVarCompareResult;
begin
end;
procedure _VarCmpEQ(const Left, Right: TVarData); // result is set in the flags
asm
        MOV     ECX, opCmpEQ
        CALL    dep_0041FC20
        CMP     AL, crEqual
end;
end.
