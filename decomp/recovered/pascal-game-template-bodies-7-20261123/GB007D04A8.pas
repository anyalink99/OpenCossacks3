unit GB007D04A8;
interface
type
TV007D04A8 = class;
TW007D04A8 = class;
TV007D04A8 = class(TObject) Pad0: array[0..195] of Byte; FX: TW007D04A8; function sub_007D04A8: Single; end;
TW007D04A8 = class(TObject) Pad0: array[0..23] of Byte; FY: TW007D04A8; Pad1: array[0..143] of Byte; FV: Single;  end;
implementation
function TV007D04A8.sub_007D04A8: Single;
begin Result := FX.FY.FV; end;
end.
