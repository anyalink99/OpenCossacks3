unit GB0058CF98;
interface
type
TM = record A, B, C, D: Integer; end;
TC = class(TObject)
  function dep_00588490: TM;
  function dep_00588638: TM;
end;
TS = class(TObject)
  procedure dep_004E9A90(const M: TM);
end;
TH = class(TObject)
  Pad: array[0..$7] of Byte;
  FC: TS;
  F10: TS;
end;
TK = class(TObject)
  procedure dep_0058B434(P: TObject);
end;
TX = class(TObject)
  Pad: array[0..$B1-5] of Byte;
  FB1: Boolean;
  Pad2: array[0..1] of Byte;
  FB4: TH;
  FB8: TH;
  FBC: Integer;
  FC0: TC;
  FC4: TK;
  procedure dep_004CBB04(P: TObject);
  procedure sub_0058CF98(P: TObject);
end;
implementation
function TC.dep_00588490: TM; begin end;
function TC.dep_00588638: TM; begin end;
procedure TS.dep_004E9A90(const M: TM); begin end;
procedure TK.dep_0058B434(P: TObject); begin end;
procedure TX.dep_004CBB04(P: TObject); begin end;
procedure TX.sub_0058CF98(P: TObject);
var M: TM;
begin
  if FB1 then
  begin
    if FC0 <> nil then
    begin
      M := FC0.dep_00588490;
      FB4.FC.dep_004E9A90(M);
      M := FC0.dep_00588638;
      FB4.F10.dep_004E9A90(M);
      M := FC0.dep_00588490;
      FB8.FC.dep_004E9A90(M);
      M := FC0.dep_00588490;
      FB8.F10.dep_004E9A90(M);
    end;
    FC4.dep_0058B434(P);
    dep_004CBB04(P);
  end;
end;
end.
