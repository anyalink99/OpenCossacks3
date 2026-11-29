{$LONGSTRINGS ON}
{$OPTIMIZATION ON}
{$STACKFRAMES OFF}
{$BOOLEVAL OFF}
unit GB0041BC14_Q3;
interface
uses Windows, Types, SysUtils, VarUtils, Variants;
function dep_0041B8CC(const V: TVarData): Boolean;
function _VarToBool(const V: TVarData): LongBool;
implementation
function dep_0041B8CC(const V: TVarData): Boolean;
begin
end;
function _VarToBool(const V: TVarData): LongBool;
asm
  CALL dep_0041B8CC
  NEG   AL
  SBB   EAX,EAX
  NEG   EAX
end;
end.
