unit GB007D051C;
interface
type
TV007D051C = class;
TW007D051C = class;
TV007D051C = class(TObject) Pad0: array[0..195] of Byte; FX: TW007D051C; function sub_007D051C: Single; end;
TW007D051C = class(TObject) Pad0: array[0..23] of Byte; FY: TW007D051C; Pad1: array[0..151] of Byte; FV: Single;  end;
implementation
function TV007D051C.sub_007D051C: Single;
begin Result := FX.FY.FV; end;
end.
