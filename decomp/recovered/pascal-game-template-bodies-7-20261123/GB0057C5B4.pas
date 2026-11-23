unit GB0057C5B4;
interface
type
TV0057C5B4 = class;
TW0057C5B4 = class;
TV0057C5B4 = class(TObject) Pad0: array[0..43] of Byte; FA: TW0057C5B4; Pad1: array[0..7] of Byte; FMode: Byte; Pad2: array[0..6] of Byte; FH: Integer; function sub_0057C5B4: Integer; end;
TW0057C5B4 = class(TObject)  function dep_0057BBD4: Integer; end;
implementation
function TW0057C5B4.dep_0057BBD4: Integer;
begin Result := 0; end;
function TV0057C5B4.sub_0057C5B4: Integer;
begin if FMode = 2 then Result := FA.dep_0057BBD4 else Result := FH; end;
end.
