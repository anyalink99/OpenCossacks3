unit GB0050DB08;
interface
var
  dep_008F5CD7: array[0..14] of Byte;
  dep_008F5CE8: array[0..1] of Byte;
  dep_008F5CEC: array[0..17] of Byte;
function sub_0050DB08(A, B, C: Byte): Byte;
implementation
function sub_0050DB08(A, B, C: Byte): Byte;
var I: Integer;
begin
  Result := 0;
  case C of
    0: begin
      if A < 15 then Result := dep_008F5CD7[A];
      if A = 15 then Result := dep_008F5CE8[B mod 2];
    end;
    1: begin
      if A < 15 then Result := dep_008F5CD7[A];
      if A = 15 then
        case B of
          0..$87: Result := dep_008F5CEC[B mod 6];
          $88..$CB: begin I := B mod 4 + 6; Result := dep_008F5CEC[I]; end;
          $CC..$ED: begin I := B mod 4 + 10; Result := dep_008F5CEC[I]; end;
          $EE..$FF: begin I := B mod 4 + 14; Result := dep_008F5CEC[I]; end;
        end;
    end;
  end;
end;
end.
