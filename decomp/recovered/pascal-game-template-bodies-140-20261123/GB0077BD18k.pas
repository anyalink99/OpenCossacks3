unit GB0077BD18k;
interface
procedure Outer;
implementation
procedure Outer;
var L: Pointer;
  procedure Mid(A, B: Byte; C: Integer; P1, P2: Integer; P3, P4: Single; Rot: Byte; Inv, Flip: Boolean; P8: Byte);
    function sub_0077BD18(K: Byte): Byte;
    begin
      if not Flip then
        Result := (K + Rot) mod 4
      else
        Result := 3 - ((K + Rot) mod 4);
    end;
  begin
    L := Pointer(sub_0077BD18(0));
  end;
begin
  L := nil;
  Mid(0, 0, 0, 0, 0, 0, 0, 0, False, False, 0);
end;
end.
