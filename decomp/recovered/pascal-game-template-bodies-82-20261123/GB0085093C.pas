unit GB0085093C;
interface
type
TA = class(TObject)
  Pad0: array[0..$38-5] of Byte;
  F38: Pointer;
end;
TP = class(TObject)
  Pad0: array[0..$390-5] of Byte;
  F390: Pointer;
  procedure dep_0085070C(Q: Pointer);
end;
TX = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TA;
  function dep_00850934(P: TP): Integer;
  function dep_008508EC(Q: Pointer): Integer;
  procedure dep_00424BA4(P: TP);
  function sub_0085093C(P: TP): Boolean;
end;
implementation
procedure TP.dep_0085070C(Q: Pointer); begin end;
function TX.dep_00850934(P: TP): Integer; begin Result := 0; end;
function TX.dep_008508EC(Q: Pointer): Integer; begin Result := 0; end;
procedure TX.dep_00424BA4(P: TP); begin end;
function TX.sub_0085093C(P: TP): Boolean;
begin
  Result := False;
  if (dep_00850934(P) < 0) and (dep_008508EC(P.F390) < 0) then begin
    dep_00424BA4(P);
    P.dep_0085070C(F1C.F38);
    Result := True;
  end;
end;
end.
