library Carrier;

uses
  XStretchBrush;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXStretchBrush;
    1: Result := @TXStretchBrush.GetDrawArrow;
    2: Result := @TXStretchBrush.SaveToFile;
    3: Result := @TXStretchBrush.SaveToStruct;
  end;
end;

exports
  Keep;

begin
end.
