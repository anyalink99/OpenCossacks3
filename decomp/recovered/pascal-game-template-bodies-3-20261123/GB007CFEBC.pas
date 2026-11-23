unit GB007CFEBC;
interface
type
TV007CFEBC = class;
TW007CFEBC = class;
TV007CFEBC = class(TObject) Pad0: array[0..147] of Byte; FX: TW007CFEBC; Pad1: array[0..3] of Byte; FB: Boolean; procedure sub_007CFEBC(V: Integer); end;
TW007CFEBC = class(TObject) Pad0: array[0..115] of Byte; FY: Integer;  end;
implementation
procedure TV007CFEBC.sub_007CFEBC(V: Integer);
begin if FB then FX.FY := V; end;
end.
