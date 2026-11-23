unit GB007D032C;
interface
type
TV007D032C = class;
TW007D032C = class;
TV007D032C = class(TObject) Pad0: array[0..195] of Byte; FX: TW007D032C; function sub_007D032C: Single; end;
TW007D032C = class(TObject) Pad0: array[0..23] of Byte; FY: TW007D032C; Pad1: array[0..119] of Byte; FV: Single;  end;
implementation
function TV007D032C.sub_007D032C: Single;
begin Result := FX.FY.FV; end;
end.
