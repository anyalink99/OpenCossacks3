unit GB007D02B8;
interface
type
TV007D02B8 = class;
TW007D02B8 = class;
TV007D02B8 = class(TObject) Pad0: array[0..195] of Byte; FX: TW007D02B8; function sub_007D02B8: Single; end;
TW007D02B8 = class(TObject) Pad0: array[0..23] of Byte; FY: TW007D02B8; Pad1: array[0..111] of Byte; FV: Single;  end;
implementation
function TV007D02B8.sub_007D02B8: Single;
begin Result := FX.FY.FV; end;
end.
