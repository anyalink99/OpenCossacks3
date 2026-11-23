unit GB007C7CE4;
interface
type
TV007C7CE4 = class;
TW007C7CE4 = class;
TV007C7CE4 = class(TObject) Pad0: array[0..159] of Byte; FX: TW007C7CE4; procedure dep_007C7CF8; procedure sub_007C7CE4(V: Integer); end;
TW007C7CE4 = class(TObject) Pad0: array[0..239] of Byte; FY: Integer;  end;
implementation
procedure TV007C7CE4.dep_007C7CF8;
begin end;
procedure TV007C7CE4.sub_007C7CE4(V: Integer);
begin FX.FY := V; dep_007C7CF8; end;
end.
