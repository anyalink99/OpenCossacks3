unit GB0079BE00;
interface
type
TV0079BE00 = class;
TW0079BE00_1 = class;
TW0079BE00_2 = class;
TV0079BE00 = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: TW0079BE00_1;
  function sub_0079BE00(A: Integer): Integer;
end;
TW0079BE00_1 = class(TObject)
  function dep_0079AF6C: Integer;
  function dep_0079AF38(P0: Integer): TW0079BE00_2;
end;
TW0079BE00_2 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Integer;
end;
implementation
function TW0079BE00_1.dep_0079AF6C: Integer;
begin Result := 0; end;
function TW0079BE00_1.dep_0079AF38(P0: Integer): TW0079BE00_2;
begin Result := nil; end;
function TV0079BE00.sub_0079BE00(A: Integer): Integer;
var L0: Integer; I1: Integer;
begin
  Result := -1;
  L0 := F34.dep_0079AF6C;
  for I1 := 0 to (L0 - 1) do begin
if A = F34.dep_0079AF38(I1).F1C then begin
Result := I1;
Break;
end;
end;
end;
end.
