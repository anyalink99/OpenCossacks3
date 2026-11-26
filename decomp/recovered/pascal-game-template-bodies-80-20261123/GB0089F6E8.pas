unit GB0089F6E8;
interface
type
TEv = procedure(Sender: TObject) of object;
{$A1}
TD0042861C = class(TObject)
  F4: Integer;
  constructor dep_0042861C(A: TObject);
end;
TD0042861CC = class of TD0042861C;
TN = class(TObject)
  procedure dep_00898270(A: Integer; B: Integer);
end;
TD008986C0 = class(TObject)
  constructor dep_008986C0;
  function dep_00899DBC(A, B, C, D: Integer): TN;
  procedure dep_00899ADC(S: TD0042861C);
end;
TD008986C0C = class of TD008986C0;
TF = class(TObject)
  Pad0: array[0..$318-$4-1] of Byte;
  F318: TEv;
  procedure dep_0089EDDC(A: Integer);
  procedure dep_00479174;
end;
TG = class(TObject)
  function dep_00866120: Integer;
end;
TAIXVarsEditor = class(TObject)
  Pad0: array[0..$314-$4-1] of Byte;
  F314: TG;
  procedure dep_0089F340(Sender: TObject);
  procedure ButtonDataClick(Sender: TObject);
end;
{$A8}
var dep_00422D78: TD0042861CC;
    dep_00894E68: TD008986C0C;
function dep_0089ED84: TF;
implementation
constructor TD0042861C.dep_0042861C(A: TObject); begin end;
procedure TN.dep_00898270(A: Integer; B: Integer); begin end;
constructor TD008986C0.dep_008986C0; begin end;
function TD008986C0.dep_00899DBC(A, B, C, D: Integer): TN; begin Result := nil; end;
procedure TD008986C0.dep_00899ADC(S: TD0042861C); begin end;
procedure TF.dep_0089EDDC(A: Integer); begin end;
procedure TF.dep_00479174; begin end;
function TG.dep_00866120: Integer; begin Result := 0; end;
procedure TAIXVarsEditor.dep_0089F340(Sender: TObject); begin end;
function dep_0089ED84: TF; begin Result := nil; end;
procedure TAIXVarsEditor.ButtonDataClick(Sender: TObject);
var S: TD0042861C; L: TD008986C0; N: TN;
begin
  if F314 <> nil then
  begin
    S := dep_00422D78.dep_0042861C(nil);
    L := dep_00894E68.dep_008986C0;
    N := L.dep_00899DBC(0, 0, 0, 0);
    N.dep_00898270(F314.dep_00866120, 0);
    L.dep_00899ADC(S);
    dep_0089ED84.dep_0089EDDC(S.F4);
    dep_0089ED84.F318 := dep_0089F340;
    dep_0089ED84.dep_00479174;
    L.Free;
    S.Free;
  end;
end;
end.
