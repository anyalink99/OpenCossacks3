unit GB00871EB0;
interface
type
TV00871EB0 = class;
TV00871EB0 = class(TObject) Pad0: array[0..79] of Byte; FS: AnsiString; FI: Integer; procedure sub_00871EB0(const Value: AnsiString); end;
implementation
procedure TV00871EB0.sub_00871EB0(const Value: AnsiString);
begin FS := Value; FI := -1; end;
end.
