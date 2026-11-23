unit GB00871E24;
interface
type
TV00871E24 = class;
TV00871E24 = class(TObject) Pad0: array[0..39] of Byte; FS: AnsiString; FI: Integer; procedure sub_00871E24(const Value: AnsiString); end;
implementation
procedure TV00871E24.sub_00871E24(const Value: AnsiString);
begin FS := Value; FI := -1; end;
end.
