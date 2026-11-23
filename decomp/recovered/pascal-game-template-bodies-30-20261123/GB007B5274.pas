unit GB007B5274;
{$G+}
interface
uses GC007B5274;
type
TW007B5274_0 = class;
TW007B5274_1 = class;
TV007B5274 = class;
TW007B5274_3 = class;
TW007B5274_0 = class(TObject)
  Pad0: array[0..103] of Byte;
  F6C: TW007B5274_1;
end;
TW007B5274_1 = class(TObject)
  function dep_007328E4(P0: TObject): Boolean;
end;
TV007B5274 = class(TObject)
  Pad0: array[0..375] of Byte;
  F17C: TW007B5274_3;
  procedure sub_007B5274;
end;
TW007B5274_3 = class(TObject)
  procedure dep_004A96C4;
end;
implementation
var
  dep_008FA508: TW007B5274_0 absolute GC007B5274.dep_008FA508;
function TW007B5274_1.dep_007328E4(P0: TObject): Boolean;
begin Result := False; end;
procedure TW007B5274_3.dep_004A96C4;
begin end;
procedure TV007B5274.sub_007B5274;
var L0: TW007B5274_0;
begin
  L0 := dep_008FA508;
  if not L0.F6C.dep_007328E4(Self) then Exit;
  F17C.dep_004A96C4;
end;
end.
