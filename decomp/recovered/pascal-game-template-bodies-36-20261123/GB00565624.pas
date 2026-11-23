unit GB00565624;
interface
type
TV00565624 = class;
TW00565624_1 = class;
TW00565624_2 = class;
TV00565624 = class(TObject)
  Pad0: array[0..339] of Byte;
  F158: TW00565624_2;
  Pad1: array[0..19] of Byte;
  F170: Integer;
  function dep_0056554C: Integer;
  procedure sub_00565624;
end;
TW00565624_1 = class(TObject)

end;
TW00565624_2 = class(TObject)
  function dep_0089DF30(P0: Integer): TW00565624_1;
  procedure dep_0089DE54(P0: Integer);
end;
implementation
function TV00565624.dep_0056554C: Integer;
begin Result := 0; end;
function TW00565624_2.dep_0089DF30(P0: Integer): TW00565624_1;
begin Result := nil; end;
procedure TW00565624_2.dep_0089DE54(P0: Integer);
begin end;
procedure TV00565624.sub_00565624;
var L0: Integer; I1: Integer;
begin
  L0 := dep_0056554C;
  for I1 := (L0 - 1) downto 0 do begin
F158.dep_0089DF30(I1).Destroy;
F158.dep_0089DE54(I1);
end;
  F170 := 0;
end;
end.
