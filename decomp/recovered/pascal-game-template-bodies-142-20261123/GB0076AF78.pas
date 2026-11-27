unit GB0076AF78;
interface
type
TR = record A, B: Integer; end;
TI = class(TObject)
  procedure v0; virtual;
  procedure v4; virtual;
  procedure v8; virtual;
  procedure vC; virtual;
end;
TL = class(TObject)
  F4: Integer;
  F8: Pointer;
  FC: Integer;
  function dep_0089DF30(I: Integer): TI;
end;
TX = class(TObject)
  Pad0: array[0..$280-5] of Byte;
  F280: TL;
  Pad1: array[0..$290-$284-1] of Byte;
  F290: array of TR;
  procedure sub_0076AF78;
end;
implementation
procedure TI.v0; begin end; procedure TI.v4; begin end; procedure TI.v8; begin end; procedure TI.vC; begin end;
function TL.dep_0089DF30(I: Integer): TI; begin Result := nil; end;
procedure TX.sub_0076AF78;
var I: Integer;
begin
  SetLength(F290, 0);
  for I := F280.FC - 1 downto 0 do
    F280.dep_0089DF30(I).vC;
end;
end.
