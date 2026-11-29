{$LONGSTRINGS ON}
{$OPTIMIZATION ON}
{$STACKFRAMES OFF}
{$BOOLEVAL OFF}
unit GB0041E1DC_Q3;
interface
uses Windows, Types, SysUtils, VarUtils, Variants;
procedure dep_00419AEC(var V: TVarData);
procedure _VarFromTDateTime; // var V: Variant; const Value: TDateTime
implementation
procedure dep_00419AEC(var V: TVarData);
begin
end;
procedure _VarFromTDateTime; // var V: Variant; const Value: TDateTime
asm
        PUSH    EAX
        CALL dep_00419AEC
        POP     EAX
        MOV     [EAX].TVarData.VType,varDate
        FSTP    [EAX].TVarData.VDouble
        FWAIT
end;
end.
