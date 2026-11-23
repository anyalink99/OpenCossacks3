unit GB008CA048;
interface
type
TV008CA048 = class;
TW008CA048_1 = ^TW008CA048_1R;
TV008CA048 = class(TObject)
  procedure dep_008C9988(P0: TObject);
  procedure sub_008CA048(A: Integer; B: TW008CA048_1);
end;
TW008CA048_1R = record
  F0: Byte;
end;
var dep_009059C4: Integer;
implementation
procedure TV008CA048.dep_008C9988(P0: TObject);
begin end;
procedure TV008CA048.sub_008CA048(A: Integer; B: TW008CA048_1);
begin
  dep_008C9988(Self);
  B.F0 := 2;
  dep_009059C4 := 0;
end;
end.
