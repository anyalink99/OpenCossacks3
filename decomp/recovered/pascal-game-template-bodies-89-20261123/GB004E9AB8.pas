//@TOSWColor.Assign
//bind GB004E9AB8.TP.Assign=00425698
//keepcls TC004E6CA4
unit GB004E9AB8;
interface
type
TC4 = record A, B, C, D: Single; end;
TC004E6CA4 = class(TObject) end;
TP = class(TObject)
  procedure Assign(Source: TObject); virtual;
end;
TOSWColor = class(TP)
  Pad: array[0..$18-5] of Byte;
  F18: TC4;
  procedure Assign(Source: TObject); override;
end;
implementation
procedure TP.Assign(Source: TObject); begin end;
procedure TOSWColor.Assign(Source: TObject);
begin
  if (Source <> nil) and (Source is TC004E6CA4) then
    F18 := TOSWColor(Source).F18
  else
    inherited Assign(Source);
end;
end.
