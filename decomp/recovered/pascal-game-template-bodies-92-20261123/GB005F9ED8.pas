unit GB005F9ED8;
interface
procedure Outer;
implementation
procedure Outer;
var L1, L2, L3, L4, L5: Boolean;
  procedure dep_005F9CC0(K: Byte);
  begin
    if L1 then dep_005F9CC0(K);
  end;
  procedure sub_005F9ED8;
  begin
    if not L2 then
    begin
      if L3 then dep_005F9CC0($10);
      if L4 then dep_005F9CC0($11);
      if L5 then dep_005F9CC0($12);
      L3 := False;
      L4 := False;
      L5 := False;
    end;
  end;
begin
  L1 := False; L2 := False; L3 := False; L4 := False; L5 := False;
  sub_005F9ED8;
end;
end.
