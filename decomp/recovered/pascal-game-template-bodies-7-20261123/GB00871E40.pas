unit GB00871E40;
interface
type
TV00871E40 = class;
TV00871E40 = class(TObject) Pad0: array[0..71] of Byte; FS: AnsiString; FI: Integer; procedure sub_00871E40(const Value: AnsiString); end;
implementation
procedure TV00871E40.sub_00871E40(const Value: AnsiString);
begin FS := Value; FI := -1; end;
end.
