//@TS.sub_00622194
unit GB00622194;
interface
type
TM = record D: array[0..15] of Single; end;
TP = class(TObject)
  procedure dep_004CC268(var M: TM);
end;
TQ = class(TObject)
  procedure dep_004AA38C(const M: TM);
end;
TL = class(TObject)
  procedure dep_0089DD90(P: Pointer);
end;
TS = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: TL;
  F10: TQ;
  F14: Integer;
  F18: Integer;
  procedure sub_00622194(P: TP);
end;
implementation
procedure TP.dep_004CC268(var M: TM); begin end;
procedure TQ.dep_004AA38C(const M: TM); begin end;
procedure TL.dep_0089DD90(P: Pointer); begin end;
procedure TS.sub_00622194(P: TP);
var M: TM;
begin
  FC.dep_0089DD90(P);
  P.dep_004CC268(M);
  F10.dep_004AA38C(M);
  F18 := -1;
end;
end.
