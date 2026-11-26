//@sub_0050D768
unit GB0050D768;
interface
function dep_0040EC90(const DT: Double; var Y, M, D, W: Word): Boolean;
function sub_0050D768(DT: Double): Word;
implementation
function dep_0040EC90(const DT: Double; var Y, M, D, W: Word): Boolean; begin Result := False; end;
function sub_0050D768(DT: Double): Word;
var D, Y, M, W: Word;
begin
  dep_0040EC90(DT, Y, M, D, W);
  Result := D;
end;
end.
