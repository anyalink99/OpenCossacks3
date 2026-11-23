unit GB007D0414;
interface
type
TV007D0414 = class;
TW007D0414 = class;
TV007D0414 = class(TObject) Pad0: array[0..195] of Byte; FX: TW007D0414; function sub_007D0414: Single; end;
TW007D0414 = class(TObject) Pad0: array[0..23] of Byte; FY: TW007D0414; Pad1: array[0..135] of Byte; FV: Single;  end;
implementation
function TV007D0414.sub_007D0414: Single;
begin Result := FX.FY.FV; end;
end.
