unit GB007CA4E4;
interface
type
TV007CA4E4 = class;
TW007CA4E4 = class;
TV007CA4E4 = class(TObject) Pad0: array[0..195] of Byte; FX: TW007CA4E4; procedure sub_007CA4E4; end;
TW007CA4E4 = class(TObject) Pad0: array[0..11] of Byte; FZ: TW007CA4E4; Pad1: array[0..19] of Byte; FY: TW007CA4E4; procedure dep_00863A54; end;
implementation
procedure TW007CA4E4.dep_00863A54;
begin end;
procedure TV007CA4E4.sub_007CA4E4;
begin FX.FY.FZ.dep_00863A54; end;
end.
