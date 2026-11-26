unit GB0050AD44;
interface
type
TV = class(TObject)
  Pad0: array[0..$38-5] of Byte;
  F38: Double;
  Pad1: array[0..$58-$40-1] of Byte;
  F58: Double;
  Pad2: array[0..$B8-$60-1] of Byte;
  FB8: Double;
  procedure dep_0050ACA8(B: Boolean);
  function dep_0050B644: Double;
  procedure SetTimeMultiplier(const Value: Double);
end;
implementation
procedure TV.dep_0050ACA8(B: Boolean); begin end;
function TV.dep_0050B644: Double; begin Result := 0; end;
procedure TV.SetTimeMultiplier(const Value: Double);
var L: Double;
begin
  if Value <> F38 then begin
    if Value = 0 then begin
      if F38 <> 0 then FB8 := F38;
      dep_0050ACA8(False);
    end else begin
      L := dep_0050B644;
      if F38 = 0 then begin
        F38 := Value;
        dep_0050ACA8(True);
        F58 := L - (L - F58) * FB8 / Value;
      end else
        F58 := L - (L - F58) * F38 / Value;
    end;
    F38 := Value;
  end;
end;
end.
