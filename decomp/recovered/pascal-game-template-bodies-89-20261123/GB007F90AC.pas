unit GB007F90AC;
interface
type
TW = class(TObject)
  procedure dep_008971C4(const A, B: AnsiString);
end;
TX = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: Byte;
  function sub_007F90AC(P: TW): Boolean;
end;
var dep_008FA61C: array[Byte] of AnsiString;
implementation
procedure TW.dep_008971C4(const A, B: AnsiString); begin end;
function TX.sub_007F90AC(P: TW): Boolean;
begin
  Result := False;
  if P <> nil then begin
    P.dep_008971C4('Sorting', dep_008FA61C[F50]);
    Result := True;
  end;
end;
end.
