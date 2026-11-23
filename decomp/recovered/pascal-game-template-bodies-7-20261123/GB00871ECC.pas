unit GB00871ECC;
interface
type
TV00871ECC = class;
TV00871ECC = class(TObject) Pad0: array[0..87] of Byte; FS: AnsiString; FI: Integer; procedure sub_00871ECC(const Value: AnsiString); end;
implementation
procedure TV00871ECC.sub_00871ECC(const Value: AnsiString);
begin FS := Value; FI := -1; end;
end.
