unit GB005E4B60;
interface
type
TS = class(TObject)
  function dep_00872DBC: Double;
end;
TF = class(TObject)
  Pad0: array[0..$74-5] of Byte;
  F74: Byte;
end;
TX = class(TObject)
  F4: TF;
  Pad8: array[0..$74-9] of Byte;
  F74: TObject;
  F78: Integer;
  Pad7C: Integer;
  F80: Double;
  procedure dep_005E2AE0(O: TObject; P: Pointer; N: Integer);
  procedure sub_005E4B60(var DT: Double);
end;
implementation
function TS.dep_00872DBC: Double; begin Result := 0; end;
procedure TX.dep_005E2AE0(O: TObject; P: Pointer; N: Integer); begin end;
function dep_00872CE4: TS; begin Result := nil; end;
procedure TX.sub_005E4B60(var DT: Double);
begin
  if (F78 > 0) and (F74 <> nil) and (dep_00872CE4 <> nil) and (F4.F74 = 2) then begin
    F80 := F80 + dep_00872CE4.dep_00872DBC * (DT * 1000) / F78;
    if F80 > 1.0 then begin
      dep_005E2AE0(F74, nil, 7);
      F80 := Frac(F80);
    end;
  end;
end;
end.