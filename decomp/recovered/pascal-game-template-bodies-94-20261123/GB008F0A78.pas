unit GB008F0A78;
interface
type
TL = class(TObject)
  procedure dep_0057D1B8;
end;
TK = class(TObject)
  Pad0: array[0..$54-5] of Byte;
  F54: TL;
  procedure dep_00717F94;
end;
TX = class(TObject)
  Pad0: array[0..$2FC-5] of Byte;
  F2FC: TK;
  procedure sub_008F0A78;
end;
implementation
procedure TL.dep_0057D1B8; begin end;
procedure TK.dep_00717F94; begin end;
procedure TX.sub_008F0A78;
begin
  if F2FC <> nil then begin
    F2FC.dep_00717F94;
    F2FC.F54.dep_0057D1B8;
  end;
end;
end.
