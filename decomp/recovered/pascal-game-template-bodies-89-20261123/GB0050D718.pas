//@sub_0050D718
unit GB0050D718;
interface
function dep_0040EC90(const DT: Double; var Y, M, D, W: Word): Boolean;
function sub_0050D718(DT: Double): Word;
implementation
function dep_0040EC90(const DT: Double; var Y, M, D, W: Word): Boolean; begin Result := False; end;
function sub_0050D718(DT: Double): Word;
var Y, M, D, W: Word;
begin
  dep_0040EC90(DT, Y, M, D, W);
  Result := Y;
end;
end.
