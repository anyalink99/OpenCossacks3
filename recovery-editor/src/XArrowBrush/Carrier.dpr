library Carrier;

uses
  XArrowBrush;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXArrowBrush;
    1: Result := @TXArrowBrush.SaveToFile;
    2: Result := @TXArrowBrush.SaveToStruct;
  end;
end;

exports
  Keep;

begin
end.
