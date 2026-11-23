unit GB00871E5C;
interface
type
TV00871E5C = class;
TV00871E5C = class(TObject) Pad0: array[0..63] of Byte; FS: AnsiString; FI: Integer; procedure sub_00871E5C(const Value: AnsiString); end;
implementation
procedure TV00871E5C.sub_00871E5C(const Value: AnsiString);
begin FS := Value; FI := -1; end;
end.
