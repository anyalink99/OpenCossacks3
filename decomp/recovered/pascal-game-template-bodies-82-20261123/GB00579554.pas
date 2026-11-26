unit GB00579554;
{$G+}
interface
uses GC00579554;
procedure sub_00579554(B: Byte);
implementation
procedure sub_00579554(B: Byte);
var X: Integer;
begin
  if dep_00901BF3 then begin
    X := dep_00902168;
    case B of
      0: if X <> 1 then dep_00902164(1);
      1: if X <> 0 then dep_00902164(0);
    end;
  end;
end;
end.
