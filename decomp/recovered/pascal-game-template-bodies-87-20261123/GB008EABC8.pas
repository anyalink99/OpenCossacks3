unit GB008EABC8;
interface
type
TY = class(TObject)
  function dep_008959F8(const S: AnsiString): TY;
end;
TX = class(TObject)
  Pad0: array[0..$368-5] of Byte;
  F368: TObject;
  Pad1: array[0..3] of Byte;
  F370: Boolean;
  procedure dep_008EA7C0(Y: TY);
  procedure dep_008EA4C0;
  procedure sub_008EABC8;
end;
function dep_008E9020(O: TObject): TY;
implementation
function TY.dep_008959F8(const S: AnsiString): TY; begin Result := nil; end;
procedure TX.dep_008EA7C0(Y: TY); begin end;
procedure TX.dep_008EA4C0; begin end;
function dep_008E9020(O: TObject): TY; begin Result := nil; end;
procedure TX.sub_008EABC8;
begin
  dep_008EA7C0(dep_008E9020(F368).dep_008959F8('SpeedButtonUltra'));
  dep_008EA4C0;
  F370 := True;
end;
end.
