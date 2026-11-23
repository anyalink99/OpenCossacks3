unit GB007CEB40;
interface
type
TV007CEB40 = class;
TW007CEB40 = class;
TV007CEB40 = class(TObject) Pad0: array[0..147] of Byte; FX: TW007CEB40; Pad1: array[0..3] of Byte; FB: Boolean; Pad2: array[0..222] of Byte; FZ: Pointer; procedure sub_007CEB40; end;
TW007CEB40 = class(TObject) Pad0: array[0..79] of Byte; FY: Pointer;  end;
implementation
procedure TV007CEB40.sub_007CEB40;
begin if FB then FX.FY := nil else FZ := nil; end;
end.
