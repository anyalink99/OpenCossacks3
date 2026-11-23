unit GB007CE7AC;
interface
type
TV007CE7AC = class;
TW007CE7AC = class;
TV007CE7AC = class(TObject) Pad0: array[0..147] of Byte; FX: TW007CE7AC; Pad1: array[0..3] of Byte; FB: Boolean; Pad2: array[0..222] of Byte; FZ: Pointer; function sub_007CE7AC: Boolean; end;
TW007CE7AC = class(TObject) Pad0: array[0..79] of Byte; FY: Pointer;  end;
implementation
function TV007CE7AC.sub_007CE7AC: Boolean;
begin if FB then Result := FX.FY <> nil else Result := FZ <> nil; end;
end.
