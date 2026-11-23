unit GB00871E78;
interface
type
TV00871E78 = class;
TV00871E78 = class(TObject) Pad0: array[0..47] of Byte; FS: AnsiString; FI: Integer; procedure sub_00871E78(const Value: AnsiString); end;
implementation
procedure TV00871E78.sub_00871E78(const Value: AnsiString);
begin FS := Value; FI := -1; end;
end.
