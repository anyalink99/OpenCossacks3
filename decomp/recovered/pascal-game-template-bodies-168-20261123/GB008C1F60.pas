unit GB008C1F60;
{$G+}
interface
uses SysUtils, GC008C1F60;
type
TX = class(TObject)
  function dep_008C2068(O: TObject; const Mask: string): string;
  function sub_008C1F60(O: TObject; Def: Double): Double;
end;
implementation
function TX.dep_008C2068(O: TObject; const Mask: string): string; begin Result := ''; end;
function TX.sub_008C1F60(O: TObject; Def: Double): Double;
var
  S: string;
begin
  S := dep_008C2068(O, '*');
  S := StringReplace(S, '.', dep_008FF8AB, [rfReplaceAll, rfIgnoreCase]);
  S := StringReplace(S, ',', dep_008FF8AB, [rfReplaceAll, rfIgnoreCase]);
  Result := StrToFloatDef(S, Def);
end;
end.
