unit GB008CEDE4;
interface
type
TW008CEDE4_0 = ^TW008CEDE4_0R;
TW008CEDE4_0R = record
  F0: Byte;
end;
TV008CEDE4 = class(TObject) procedure sub_008CEDE4(A: Integer; B: TW008CEDE4_0); end;
var dep_00905C31: Byte;
implementation
procedure TV008CEDE4.sub_008CEDE4(A: Integer; B: TW008CEDE4_0);
begin
  B.F0 := 1;
  dep_00905C31 := 1;
end;
end.
