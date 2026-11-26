unit GB0081F0EC;
interface
type
TR = record A, B, C, D: Single; end;
TF = class(TObject)
  procedure dep_004CA428(var R: TR);
  function dep_004CA5E0(var R: TR): Single;
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TF;
  function dep_0081F8A4: Single;
  function sub_0081F0EC(B: TX): Boolean;
end;
implementation
procedure TF.dep_004CA428(var R: TR); begin end;
function TF.dep_004CA5E0(var R: TR): Single; begin Result := 0; end;
function TX.dep_0081F8A4: Single; begin Result := 0; end;
function TX.sub_0081F0EC(B: TX): Boolean;
var R: TR;
begin
  B.FC.dep_004CA428(R);
  Result := Sqr(dep_0081F8A4 + B.dep_0081F8A4) >= FC.dep_004CA5E0(R);
end;
end.
