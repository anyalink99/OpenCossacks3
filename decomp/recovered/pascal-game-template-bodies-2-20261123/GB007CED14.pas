unit GB007CED14;
interface
type
TV007CED14 = class;
TW007CED14 = class;
TV007CED14 = class(TObject) Pad0: array[0..147] of Byte; FX: TW007CED14; Pad1: array[0..3] of Byte; FB: Boolean; Pad2: array[0..226] of Byte; FZ: Pointer; procedure sub_007CED14; end;
TW007CED14 = class(TObject) Pad0: array[0..87] of Byte; FY: Pointer;  end;
implementation
procedure TV007CED14.sub_007CED14;
begin if FB then FX.FY := nil else FZ := nil; end;
end.
