unit GB00871E94;
interface
type
TV00871E94 = class;
TV00871E94 = class(TObject) Pad0: array[0..55] of Byte; FS: AnsiString; FI: Integer; procedure sub_00871E94(const Value: AnsiString); end;
implementation
procedure TV00871E94.sub_00871E94(const Value: AnsiString);
begin FS := Value; FI := -1; end;
end.
