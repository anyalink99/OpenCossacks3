unit GB0077BBA0;
interface
type
TUV = packed record
  U, V: Single;
end;
TRec = packed record
  F0: Integer;
  F4: Byte;
  F25: array[0..3] of TUV;
  Pad: array[0..72-37-1] of Byte;
end;
TArr = array[0..255] of TRec;
PArr = ^TArr;
procedure Outer;
implementation
procedure Outer;
var L: PArr; EU, EV: Single;
  procedure sub_0077BBA0(A, B: Byte; C: Integer; P1, P2: Integer; P3, P4: Single; Rot: Byte; Inv, Flip: Boolean; P8: Byte);
    function dep_0077BB68(K: Byte): Byte;
    begin
      if not Flip then
        Result := (K + Rot) and 3
      else
        Result := 3 - ((K + Rot) and 3);
    end;
  begin
    with L^[A] do
    begin
      F0 := B;
      F4 := P8;
      with F25[dep_0077BB68(0)] do
      begin
        U := P3 / C + EU;
        V := P4 / P1 + EV;
        if Inv then V := 1 - V;
      end;
      with F25[dep_0077BB68(1)] do
      begin
        U := (P2 + P3) / C - EU;
        V := P4 / P1 + EV;
        if Inv then V := 1 - V;
      end;
      with F25[dep_0077BB68(2)] do
      begin
        U := (P2 + P3) / C - EU;
        V := (P2 + P4) / P1 - EV;
        if Inv then V := 1 - V;
      end;
      with F25[dep_0077BB68(3)] do
      begin
        U := P3 / C + EU;
        V := (P2 + P4) / P1 - EV;
        if Inv then V := 1 - V;
      end;
    end;
  end;
begin
  L := nil; EU := 0; EV := 0;
  sub_0077BBA0(0, 0, 0, 0, 0, 0, 0, 0, False, False, 0);
end;
end.
