unit GB007C4EEC;
//sym TX.sub_007C4EEC
interface
type
TP = class(TObject)
  F4: Integer;
  F8: Double;
end;
TL = class(TObject)
  Pad0: array[0..$FF-5] of Byte;
  FFF: Byte;
  procedure dep_007D316C(D: Double);
  procedure dep_007D47A8(D: Double);
  procedure dep_007D496C(D: Double);
end;
TX = class(TObject)
  Pad0: array[0..$CC-5] of Byte;
  FCC: TL;
  Pad1: array[0..$148-$D0-1] of Byte;
  F148: Double;
  procedure sub_007C4EEC(P: TP; B: Byte);
end;
var dep_008FA5D8: TL;
implementation
procedure TL.dep_007D316C(D: Double); begin end;
procedure TL.dep_007D47A8(D: Double); begin end;
procedure TL.dep_007D496C(D: Double); begin end;
procedure TX.sub_007C4EEC(P: TP; B: Byte);
var D: Double; L: TL;
begin
  L := FCC;
  if L <> dep_008FA5D8 then begin
    L.FFF := B;
    D := P.F8 - F148;
    L.dep_007D316C(D);
    FCC.dep_007D47A8(D);
    FCC.dep_007D496C(D);
  end;
end;
end.
