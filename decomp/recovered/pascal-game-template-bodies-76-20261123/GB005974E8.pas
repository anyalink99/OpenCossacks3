unit GB005974E8;
interface
type
TKey = record T: Single; V: array[0..1] of Integer; end;
TKeyArr = array[0..1000] of TKey;
PKeyArr = ^TKeyArr;
TKeys = class(TObject)
  F4: Integer;
  F8: Integer;
  Pad0: array[0..$24-$C-1] of Byte;
  F24: PKeyArr;
  procedure dep_004A96C4;
  procedure dep_004AA7AC(T: Single);
end;
procedure sub_005974E8(A, B, R: TKeys);
implementation
procedure TKeys.dep_004A96C4; begin end;
procedure TKeys.dep_004AA7AC(T: Single); begin end;
procedure sub_005974E8(A, B, R: TKeys);
var PA, PB: PKeyArr; I, J, K: Integer;
begin
  if (A <> nil) and (B <> nil) and (R <> nil) then
  begin
    R.dep_004A96C4;
    PA := A.F24;
    PB := B.F24;
    if (A.F8 > 0) and (B.F8 > 0) then
    begin
      I := 0;
      J := 0;
      while (I < A.F8) and (J < B.F8) do
      begin
        if (I < A.F8) and (J < B.F8) then if PA^[I].T < PB^[J].T then
        begin
          R.dep_004AA7AC(PA^[I].T);
          Inc(I);
        end;
        if (J < B.F8) and (I < A.F8) then if PA^[I].T > PB^[J].T then
        begin
          R.dep_004AA7AC(PB^[J].T);
          Inc(J);
        end;
        if (J < B.F8) and (I < A.F8) then if PA^[I].T = PB^[J].T then
        begin
          R.dep_004AA7AC(PB^[J].T);
          Inc(I);
          Inc(J);
        end;
      end;
    end
    else if (A.F8 > 0) and (B.F8 = 0) then
    begin
      for K := 0 to B.F8 - 1 do R.dep_004AA7AC(PB^[K].T);
    end
    else if (A.F8 = 0) and (B.F8 > 0) then
      for K := 0 to B.F8 - 1 do R.dep_004AA7AC(PB^[K].T);
  end;
end;
end.
