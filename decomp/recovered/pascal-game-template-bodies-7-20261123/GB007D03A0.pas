unit GB007D03A0;
interface
type
TV007D03A0 = class;
TW007D03A0 = class;
TV007D03A0 = class(TObject) Pad0: array[0..195] of Byte; FX: TW007D03A0; function sub_007D03A0: Single; end;
TW007D03A0 = class(TObject) Pad0: array[0..23] of Byte; FY: TW007D03A0; Pad1: array[0..127] of Byte; FV: Single;  end;
implementation
function TV007D03A0.sub_007D03A0: Single;
begin Result := FX.FY.FV; end;
end.
