library Carrier;

uses
  XFont;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXFontItem;
    1: Result := TXFontCollection;
    2: Result := @TXFontItem.ReloadFont;
    3: Result := @TXFontItem.SaveTostuct;
    4: Result := @TXFontCollection.SaveToFile;
    5: Result := @TXFontCollection.SaveToStream;
    6: Result := @TXFontCollection.ReloadFonts;
  end;
end;

exports
  Keep;

begin
end.
