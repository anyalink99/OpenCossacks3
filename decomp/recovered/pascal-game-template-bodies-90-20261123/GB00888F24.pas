unit GB00888F24;
interface
type
TY = class(TObject)
  Pad0: Integer;
  F8: Integer;
  procedure dep_0089E058;
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TY;
  F10: Integer;
  procedure M;
end;
implementation
procedure TY.dep_0089E058; begin end;
procedure TX.M;
begin
  FC.dep_0089E058;
  F10 := FC.F8;
end;
end.
