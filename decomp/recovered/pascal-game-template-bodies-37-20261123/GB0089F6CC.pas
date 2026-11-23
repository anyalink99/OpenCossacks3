unit GB0089F6CC;
interface
type
TV0089F6CC = class;
TW0089F6CC_1 = class;
TV0089F6CC = class(TObject)
  Pad0: array[0..783] of Byte;
  F314: TW0089F6CC_1;
  procedure dep_0089F468;
  procedure sub_0089F6CC;
end;
TW0089F6CC_1 = class(TObject)
  procedure dep_00865314;
end;
implementation
procedure TV0089F6CC.dep_0089F468;
begin end;
procedure TW0089F6CC_1.dep_00865314;
begin end;
procedure TV0089F6CC.sub_0089F6CC;
begin
  if F314 = nil then Exit;
  F314.dep_00865314;
  dep_0089F468;
end;
end.
