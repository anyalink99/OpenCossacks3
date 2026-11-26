unit GB0087E5D8;
interface
type
TW = class(TObject)
  procedure dep_008970B0(const A, B: AnsiString);
end;
TX = class(TObject)
  Pad0: array[0..$3C-5] of Byte;
  F3C: AnsiString;
  function sub_0087E5D8(P: TW): Boolean;
end;
implementation
procedure TW.dep_008970B0(const A, B: AnsiString); begin end;
function TX.sub_0087E5D8(P: TW): Boolean;
begin
  Result := False;
  if P <> nil then begin
    P.dep_008970B0('MaxPoints', F3C);
    Result := True;
  end;
end;
end.
