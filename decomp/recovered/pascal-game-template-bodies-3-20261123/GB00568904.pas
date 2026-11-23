unit GB00568904;
interface
type
TV00568904 = class;
TW00568904 = class;
TV00568904 = class(TObject) Pad0: array[0..155] of Byte; FX: TW00568904; Pad1: array[0..15] of Byte; FB: Integer; procedure sub_00568904; end;
TW00568904 = class(TObject) Pad0: array[0..147] of Byte; FO: TObject; Pad1: array[0..83] of Byte; FZ: Integer;  end;
implementation
procedure TV00568904.sub_00568904;
begin if FX.FO = Self then FX.FZ := FB; end;
end.
