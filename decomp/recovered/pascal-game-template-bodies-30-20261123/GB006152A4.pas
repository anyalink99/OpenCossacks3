unit GB006152A4;
{$G+}
interface
uses GC006152A4;
type
TV006152A4 = class;
TW006152A4_1 = class;
TW006152A4_2 = class;
TW006152A4_3 = class;
TV006152A4 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Integer;
  function dep_006150DC: Integer;
  procedure sub_006152A4;
end;
TW006152A4_1 = class(TObject)
  Pad0: array[0..695] of Byte;
  F2BC: TW006152A4_2;
end;
TW006152A4_2 = class(TObject)
  procedure dep_00774644(P0: Integer);
end;
TW006152A4_3 = class(TObject)

end;
function dep_00710248(P0: TObject): TW006152A4_1;
implementation
var
  dep_008FA508: TW006152A4_3 absolute GC006152A4.dep_008FA508;
function TV006152A4.dep_006150DC: Integer;
begin Result := 0; end;
procedure TW006152A4_2.dep_00774644(P0: Integer);
begin end;
function dep_00710248(P0: TObject): TW006152A4_1;
begin Result := nil; end;
procedure TV006152A4.sub_006152A4;
begin
  if dep_006150DC <> 0 then begin
dep_00710248(dep_008FA508).F2BC.dep_00774644(F18);
end;
  F18 := -1;
end;
end.
