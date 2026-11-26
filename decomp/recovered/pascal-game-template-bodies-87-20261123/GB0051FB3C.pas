unit GB0051FB3C;
//binds {"GB0051FB3C.TP.BeforeDestruction": 4212704}
//sym TX.BeforeDestruction
interface
type
TE = (e0,e1,e2,e3,e4,e5,e6,e7,e8,e9,e10,e11,e12,e13,e14,e15,e16,e17,e18,e19,e20,e21,e22,e23,e24,e25,e26,e27,e28,e29,e30,e31);
TS = set of TE;
TY = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3(A: Integer; B: TObject); virtual;
end;
TP = class(TObject)
  procedure BeforeDestruction; override;
end;
TX = class(TP)
  F4: Integer;
  F8: TY;
  FC: Integer;
  F10: TS;
  procedure BeforeDestruction; override;
end;
implementation
procedure TP.BeforeDestruction; begin end;
procedure TY.V0; begin end;
procedure TY.V1; begin end;
procedure TY.V2; begin end;
procedure TY.V3(A: Integer; B: TObject); begin end;
procedure TX.BeforeDestruction;
begin
  F10 := F10 + [e15];
  if F8 <> nil then F8.V3(0, Self);
  inherited BeforeDestruction;
end;
end.
