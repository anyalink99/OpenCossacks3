unit GB007CDAF8;
interface
type
TV007CDAF8 = class;
TW007CDAF8 = class;
TV007CDAF8 = class(TObject) Pad0: array[0..147] of Byte; FX: TW007CDAF8; Pad1: array[0..3] of Byte; FB: Boolean; Pad2: array[0..198] of Byte; FA: Integer; FC: Integer; procedure sub_007CDAF8(V: Single); end;
TW007CDAF8 = class(TObject)  procedure dep_0081FF38(V: Single); end;
implementation
procedure TW007CDAF8.dep_0081FF38(V: Single);
begin end;
procedure TV007CDAF8.sub_007CDAF8(V: Single);
begin FA := -1; FC := -1; if FB then FX.dep_0081FF38(V); end;
end.
