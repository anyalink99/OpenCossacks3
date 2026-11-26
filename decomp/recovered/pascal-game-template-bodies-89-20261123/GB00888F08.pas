unit GB00888F08;
interface
type
TP = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Integer;
end;
TL = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  function dep_0089DD90(O: TObject): Integer;
end;
TX = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  FC: TL;
  F10: Integer;
  function sub_00888F08(P: TP): Integer;
end;
implementation
function TL.dep_0089DD90(O: TObject): Integer; begin Result := 0; end;
function TX.sub_00888F08(P: TP): Integer;
begin
  P.F10 := F8;
  Result := FC.dep_0089DD90(P);
  F10 := FC.F8;
end;
end.
