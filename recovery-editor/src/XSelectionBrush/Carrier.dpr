library Carrier;

uses
  XSelectionBrush;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXSelectionBrush;
    1: Result := @TXSelectionBrush.SaveToFile;
    2: Result := @TXSelectionBrush.SaveToStruct;
  end;
end;

exports
  Keep;

begin
end.
