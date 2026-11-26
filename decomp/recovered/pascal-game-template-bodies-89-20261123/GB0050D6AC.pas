unit GB0050D6AC;
//SYM sub_0050D6AC
interface
procedure dep_0040EF78(const DT: TDateTime; var Y, M, D: Word);
function sub_0050D6AC(DT: TDateTime): Word;
implementation
procedure dep_0040EF78(const DT: TDateTime; var Y, M, D: Word); begin end;
function sub_0050D6AC(DT: TDateTime): Word;
var Y, M, D: Word;
begin
  dep_0040EF78(DT, Y, M, D);
  Result := Y;
end;
end.
