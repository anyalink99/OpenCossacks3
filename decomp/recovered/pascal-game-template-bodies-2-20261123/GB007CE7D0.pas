unit GB007CE7D0;
interface
type
TV007CE7D0 = class;
TW007CE7D0 = class;
TV007CE7D0 = class(TObject) Pad0: array[0..147] of Byte; FX: TW007CE7D0; Pad1: array[0..3] of Byte; FB: Boolean; Pad2: array[0..226] of Byte; FZ: Pointer; function sub_007CE7D0: Boolean; end;
TW007CE7D0 = class(TObject) Pad0: array[0..87] of Byte; FY: Pointer;  end;
implementation
function TV007CE7D0.sub_007CE7D0: Boolean;
begin if FB then Result := FX.FY <> nil else Result := FZ <> nil; end;
end.
