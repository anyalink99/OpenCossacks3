unit GB0050D6F4;
//SYM sub_0050D6F4
interface
procedure dep_0040EF78(const DT: TDateTime; var Y, M, D: Word);
function sub_0050D6F4(DT: TDateTime): Word;
implementation
procedure dep_0040EF78(const DT: TDateTime; var Y, M, D: Word); begin end;
function sub_0050D6F4(DT: TDateTime): Word;
var D, Y, M: Word;
begin
  dep_0040EF78(DT, Y, M, D);
  Result := D;
end;
end.
