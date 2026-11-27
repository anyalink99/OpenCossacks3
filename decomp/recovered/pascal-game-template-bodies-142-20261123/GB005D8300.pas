unit GB005D8300;
interface
type
TSet = set of 0..7;
TP005D8300 = class(TObject)
  constructor Create(AOwner: TObject);
end;
TC0089D1DC = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Boolean;
  constructor dep_0089DD0C;
end;
TC005D65F0 = class(TObject)
  constructor dep_005D7024(AOwner: TObject);
end;
TC005D6810 = class(TObject)
  constructor dep_005D76BC(AOwner: TObject);
end;
TC005D6E4C = class(TObject)
  constructor dep_005D901C(AOwner: TObject);
end;
TV005D8300 = class(TP005D8300)
  Pad0: array[0..$3C-5] of Byte;
  F3C: TSet;
  Pad1: array[0..$A0-$3D-1] of Byte;
  FA0: TC0089D1DC;
  FA4: TC005D65F0;
  FA8: TC005D65F0;
  FAC: TC005D65F0;
  Pad2: array[0..3] of Byte;
  FB4: TC005D6810;
  FB8: TC005D6E4C;
  constructor Create(AOwner: TObject);
end;
implementation
constructor TP005D8300.Create(AOwner: TObject); begin end;
constructor TC0089D1DC.dep_0089DD0C; begin end;
constructor TC005D65F0.dep_005D7024(AOwner: TObject); begin end;
constructor TC005D6810.dep_005D76BC(AOwner: TObject); begin end;
constructor TC005D6E4C.dep_005D901C(AOwner: TObject); begin end;
constructor TV005D8300.Create(AOwner: TObject);
begin
  inherited Create(AOwner);
  FA0 := TC0089D1DC.dep_0089DD0C;
  FA0.F18 := False;
  FA4 := TC005D65F0.dep_005D7024(Self);
  FA8 := TC005D65F0.dep_005D7024(Self);
  FAC := TC005D65F0.dep_005D7024(Self);
  FB4 := TC005D6810.dep_005D76BC(Self);
  FB8 := TC005D6E4C.dep_005D901C(Self);
  F3C := [0, 2, 3];
end;
end.
