//5111A0 422 @Outer
unit GB005111A0;
interface
type
TVec2 = packed record
  X, Y: Single;
end;
TEv = procedure(var Z: Single; X, Y: Single) of object;
TItem = class
  procedure dep_00890E94(I: Integer; V: Single);
end;
TE0 = class
  function dep_00890F54: TItem;
end;
TA0 = class
  Pad: array[0..$DB] of Byte;
  FE0: TE0;
end;
TL = class
  Pad: array[0..$9B] of Byte;
  FA0: TA0;
  Pad2: array[0..$D4-$A4-1] of Byte;
  FD4: Single;
end;
var dep_008FC430: ^Single;
procedure Outer;
implementation
procedure TItem.dep_00890E94(I: Integer; V: Single); begin end;
function TE0.dep_00890F54: TItem; begin Result := nil; end;
function dep_0050FC84(const A, B: TVec2): TVec2; begin Result := A; end;
function dep_0050FCF4(const A: TVec2): Single; begin Result := 0; end;
function dep_0050FCBC(const A: TVec2; S: Single): TVec2; begin Result := A; end;
function dep_0050FC54(const A, B: TVec2): TVec2; begin Result := A; end;
procedure Outer;
var Z: Single; L: TL; Ev: TEv; Item: TItem;
  procedure sub_005111A0(const A, B: TVec2);
  var D, P: TVec2; Step, Len, T: Single;
  begin
    D := dep_0050FC84(B, A);
    Len := dep_0050FCF4(D);
    if Len > 1E-5 then
    begin
      Len := Sqrt(Len);
      D := dep_0050FCBC(D, 1 / Len);
      if L.FD4 > dep_008FC430^ then
        Step := L.FD4
      else
        Step := Len;
      P := A;
      T := 0;
      while T < Len do
      begin
        Ev(Z, P.X, P.Y);
        Item := L.FA0.FE0.dep_00890F54;
        Item.dep_00890E94(0, P.X);
        Item.dep_00890E94(1, P.Y);
        Item.dep_00890E94(2, Z);
        T := T + Step;
        P := dep_0050FC54(A, dep_0050FCBC(D, T));
      end;
    end
    else
    begin
      Ev(Z, A.X, A.Y);
      Item := L.FA0.FE0.dep_00890F54;
      Item.dep_00890E94(0, A.X);
      Item.dep_00890E94(1, A.Y);
      Item.dep_00890E94(2, Z);
    end;
  end;
var V: TVec2;
begin
  Z := 0; L := nil; Ev := nil; Item := nil;
  sub_005111A0(V, V);
end;
end.
