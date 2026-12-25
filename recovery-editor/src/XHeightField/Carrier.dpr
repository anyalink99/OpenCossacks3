library Carrier;

uses
  XHeightField;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXHeightField;
    1: Result := @TXHeightField.GetNoCachedTileBlock;
    2: Result := @TXHeightField.IsCachedInfo;
  end;
end;

exports
  Keep;

begin
end.
