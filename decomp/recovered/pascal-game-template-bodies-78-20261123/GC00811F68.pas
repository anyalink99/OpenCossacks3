unit GC00811F68;
interface
type
T44 = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: Single;
end;
TE = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: T44;
  function dep_0085135C: Single;
  function dep_0073B660: Single;
  function dep_0073B5E8(X, Z: Single): Boolean;
end;
TL = class(TObject)
  function dep_0073B8DC: Integer;
  function dep_0073B9F8(I: Integer): TE;
end;
T5C = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: TL;
end;
TG = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: T5C;
end;
var dep_008FA508: TG;
implementation
function TE.dep_0085135C: Single; begin Result := 0; end;
function TE.dep_0073B660: Single; begin Result := 0; end;
function TE.dep_0073B5E8(X, Z: Single): Boolean; begin Result := False; end;
function TL.dep_0073B8DC: Integer; begin Result := 0; end;
function TL.dep_0073B9F8(I: Integer): TE; begin Result := nil; end;
end.
