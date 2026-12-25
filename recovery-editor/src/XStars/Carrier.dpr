library Carrier;

uses
  XStars;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXStars;
    1: Result := @TXStars.SaveToFile;
    2: Result := @TXStars.SaveToStream;
  end;
end;

exports
  Keep;

begin
end.
