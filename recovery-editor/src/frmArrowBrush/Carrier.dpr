library Carrier;

uses
  frmArrowBrush;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormArrowBrush;
    1: Result := @frmArrowBrush.FormArrowBrush;
    2: Result := @TFormArrowBrush.SetArrowBrush;
    3: Result := @TFormArrowBrush.DisableArrowBrush;
    4: Result := @TFormArrowBrush.EnableArrowBrush;
  end;
end;

exports
  Keep;

begin
end.
