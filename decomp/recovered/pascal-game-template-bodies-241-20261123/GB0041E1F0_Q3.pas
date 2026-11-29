{$LONGSTRINGS ON}
{$OPTIMIZATION ON}
{$STACKFRAMES OFF}
{$BOOLEVAL OFF}
unit GB0041E1F0_Q3;
interface
uses Windows, Types, SysUtils, VarUtils, Variants;
procedure dep_00419AEC(var V: TVarData);
procedure _VarFromCurr; // var V: Variant; const Value: Currency
implementation
procedure dep_00419AEC(var V: TVarData);
begin
end;
procedure _VarFromCurr; // var V: Variant; const Value: Currency
asm
        PUSH    EAX
        CALL dep_00419AEC
        POP     EAX
        MOV     [EAX].TVarData.VType,varCurrency
        FISTP   [EAX].TVarData.VCurrency
        FWAIT
end;
end.
