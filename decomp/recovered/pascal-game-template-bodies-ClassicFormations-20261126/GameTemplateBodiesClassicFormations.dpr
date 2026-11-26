library GameTemplateBodiesClassicFormations;
uses
  ClassicDefenceFormation,
  ClassicAttackFormation;
var Keep: array[0..1] of Pointer;
begin
  Keep[0] := @ClassicDefenceFormation.TX.UpdateFormation;
  Keep[1] := @ClassicAttackFormation.TX.UpdateFormation;
end.
