unit GB0085B054;
interface
type
TOb = class(TObject)
  Pad0: array[0..$80-5] of Byte;
  F80: Byte;
  F81: Byte;
  Pad1: array[0..1] of Byte;
  F84: Integer;
end;
procedure Outer(V: Integer; O: TOb);
implementation
procedure Outer(V: Integer; O: TOb);
  procedure sub_0085B054;
  begin
    if V = -1 then
    begin
      O.F81 := 1;
      O.F84 := V;
      Exit;
    end;
    if V = -7 then
    begin
      O.F81 := 2;
      O.F84 := V;
    end
    else if V = -3 then
    begin
      O.F81 := 0;
      O.F84 := V;
    end
    else if V = -4 then
    begin
      O.F81 := 3;
      O.F84 := V;
    end
    else if V = -5 then
    begin
      O.F81 := 4;
      O.F84 := V;
    end
    else if V = -6 then
    begin
      O.F81 := 5;
      O.F84 := V;
    end
    else if V = -2 then
    begin
      O.F80 := 0;
      O.F84 := V;
    end;
  end;
begin
  sub_0085B054;
end;
end.
