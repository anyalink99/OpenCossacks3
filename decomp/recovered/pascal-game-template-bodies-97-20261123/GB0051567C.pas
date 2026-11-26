unit GB0051567C;
interface
type TX = class(TObject)
  F4: Boolean;
  Pad0: array[0..$4C-6] of Byte;
  F4C: Integer;
  function V0: Boolean; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure dep_005166C4;
  procedure sub_0051567C(B: Boolean);
end;
var dep_00902F38: TX;

implementation
procedure TX.dep_005166C4; begin end;
procedure TX.sub_0051567C(B: Boolean);
begin
  if F4 <> B then
  begin
    if B then
    begin
      F4C := 0;
      if dep_00902F38 <> nil then dep_00902F38.sub_0051567C(False);
      if V0 then
      begin
        F4 := True;
        dep_00902F38 := Self;
      end;
    end
    else
    begin
      try
        dep_005166C4;
        V1;
      finally
        F4 := B;
        dep_00902F38 := nil;
      end;
    end;
  end;
end;
end.
