// symbol=GB0075D7C0.sub_0075D7C0 keep=@Outer keep_classes=TC00894E68
unit GB0075D7C0;
interface
type
  TF20 = class(TObject)
    function dep_004C3618: Boolean;
    function dep_004C32FC(A, B: Integer): Integer;
  end;
  TObj = class(TObject)
    Pad0: array[0..$20-4-1] of Byte;
    F20: TF20;
  end;
  TC00894E68 = class(TObject)
    constructor dep_008986C0;
    procedure dep_0089917C(N: Integer);
  end;
procedure Outer;
implementation
function TF20.dep_004C3618: Boolean; begin Result := False; end;
function TF20.dep_004C32FC(A, B: Integer): Integer; begin Result := 0; end;
constructor TC00894E68.dep_008986C0; begin end;
procedure TC00894E68.dep_0089917C(N: Integer); begin end;
procedure Outer;
var B: Boolean; O: TObj; N: Integer; L: TC00894E68;
  procedure sub_0075D7C0;
  begin
    if B then
      if O.F20.dep_004C3618 then
      begin
        N := O.F20.dep_004C32FC(0, 0);
        L := TC00894E68.dep_008986C0;
        L.dep_0089917C(N);
      end;
  end;
begin
  sub_0075D7C0;
end;
end.
