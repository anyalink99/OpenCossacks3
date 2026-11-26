unit GB005D6F78;
//keep ["TC005D6388"]
interface
type
TC005D6388 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  F10: Integer;
  F14: Byte;
  Pad1: array[0..2] of Byte;
  F18: Integer;
  F1C: Integer;
  F20: Byte;
  F21: Byte;
  Pad2: array[0..1] of Byte;
  F24: Integer;
  F28: Integer;
  F2C: Byte;
  Pad3: array[0..2] of Byte;
  F30: Integer;
  F34: Integer;
end;
TXGroupDataViewerItem = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  F10: Integer;
  F14: Byte;
  Pad1: array[0..2] of Byte;
  F18: Integer;
  F1C: Integer;
  F20: Byte;
  F21: Byte;
  Pad2: array[0..1] of Byte;
  F24: Integer;
  F28: Integer;
  F2C: Byte;
  Pad3: array[0..2] of Byte;
  F30: Integer;
  F34: Integer;
  procedure sub_005D6F78(Source: TObject);
end;
implementation
procedure TXGroupDataViewerItem.sub_005D6F78(Source: TObject);
begin
  if Source is TC005D6388 then
    with TC005D6388(Source) do begin
      Self.FC := FC;
      Self.F10 := F10;
      Self.F14 := F14;
      Self.F18 := F18;
      Self.F1C := F1C;
      Self.F20 := F20;
      Self.F21 := F21;
      Self.F24 := F24;
      Self.F28 := F28;
      Self.F2C := F2C;
      Self.F30 := F30;
      Self.F34 := F34;
    end;
end;
end.