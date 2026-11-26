unit GB007397F4;
interface
type
TA = class(TObject)
  destructor dep_0080C564;
end;
TB = class(TObject)
  destructor dep_0073B878;
end;
TC = class(TObject)
  destructor dep_00599854;
end;
TX = class(TObject)
  F4: TObject;
  Pad0: array[0..$20-9] of Byte;
  F20: TA;
  F24: TB;
  F28, F2C, F30, F34, F38: TObject;
  F3C: TC;
  F40: TObject;
  Pad1: array[0..$88-$44-1] of Byte;
  F88: TObject;
  destructor Destroy; override;
end;
implementation
destructor TA.dep_0080C564; begin end;
destructor TB.dep_0073B878; begin end;
destructor TC.dep_00599854; begin end;
destructor TX.Destroy;
begin
  F4.Destroy;
  F20.dep_0080C564;
  F28.Destroy;
  F24.dep_0073B878;
  F2C.Destroy;
  F30.Destroy;
  F34.Destroy;
  F38.Destroy;
  F3C.dep_00599854;
  F40.Destroy;
  F88.Destroy;
  inherited;
end;
end.
