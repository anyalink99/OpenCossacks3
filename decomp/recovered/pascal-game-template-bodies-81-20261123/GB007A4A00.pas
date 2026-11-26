unit GB007A4A00;
//sym TX.sub_007A4A00
//keep ["TC007A256C"]
interface
type
TS = set of (s0, s1, s2, s3, s4, s5, s6, s7);
TQ = class(TObject)
  Pad0: array[0..$12-5] of Byte;
  F12: TS;
end;
TR = class(TObject)
  F4: Integer;
  F8: Pointer;
end;
TP = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TR;
end;
TC007A256C = class(TObject) end;
TEv = procedure(Sender: TObject) of object;
TO1 = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: TEv;
end;
TL = class(TObject)
  procedure dep_007A430C(P: TP);
  procedure dep_007A2720(D: Double);
end;
TX = class(TObject)
  F4: Integer;
  F8: TO1;
  FC: Integer;
  F10: Boolean;
  Pad0: array[0..$18-$11-1] of Byte;
  F18: Double;
  function dep_007A4AEC(C: TClass): TL;
  procedure sub_007A4A00(P: TP);
end;
implementation
procedure TL.dep_007A430C(P: TP); begin end;
procedure TL.dep_007A2720(D: Double); begin end;
function TX.dep_007A4AEC(C: TClass): TL; begin Result := nil; end;
procedure TX.sub_007A4A00(P: TP);
var L: TL;
begin
  if (F10 = False) and (P.F18.F8 <> nil) and (s0 in TQ(P.F18.F8).F12) then begin
    F10 := True;
    L := dep_007A4AEC(TC007A256C);
    L.dep_007A430C(P);
    L.dep_007A2720(F18);
    F18 := 0;
    with F8 do
      if Assigned(F20) then F20(Self);
  end;
end;
end.
