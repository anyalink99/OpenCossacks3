unit GB00812CCC;
interface
type
TUV = packed record
  U, V: Single;
end;
TRec = packed record
  Pad0: array[0..$24] of Byte;
  F25: array[0..3] of TUV;
  Pad: array[0..72-$45-1] of Byte;
end;
TArr = array[0..255] of TRec;
PArr = ^TArr;
procedure Outer;
implementation
procedure Outer;
var L: PArr; EU, EV: Single;
  procedure sub_00812CCC(A, B: Byte; C: Integer; P1, P2: Integer; P3, P4: Single; Rot: Byte; Inv, Flip: Boolean; P8: Byte);
    function dep_00812C94(K: Byte): Byte;
    begin
      if not Flip then
        Result := (K + Rot) and 3
      else
        Result := 3 - ((K + Rot) and 3);
    end;
  begin
    with L^[A] do
    begin
      with F25[dep_00812C94(0)] do
      begin
        U := P3 / C + EU;
        V := P4 / P1 + EV;
        if Inv then V := 1 - V;
      end;
      with F25[dep_00812C94(1)] do
      begin
        U := (P2 + P3) / C - EU;
        V := P4 / P1 + EV;
        if Inv then V := 1 - V;
      end;
      with F25[dep_00812C94(2)] do
      begin
        U := (P2 + P3) / C - EU;
        V := (P2 + P4) / P1 - EV;
        if Inv then V := 1 - V;
      end;
      with F25[dep_00812C94(3)] do
      begin
        U := P3 / C + EU;
        V := (P2 + P4) / P1 - EV;
        if Inv then V := 1 - V;
      end;
    end;
  end;
begin
  L := nil; EU := 0; EV := 0;
  sub_00812CCC(0, 0, 0, 0, 0, 0, 0, 0, False, False, 0);
end;
end.
