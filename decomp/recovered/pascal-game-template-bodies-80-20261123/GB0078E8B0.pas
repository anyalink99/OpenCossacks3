//78E8B0 163 XPlayer.sub_0078E8B0 TX.sub_0078E8B0
unit GB0078E8B0;
interface
type
T6C = class(TObject)
  function dep_007323EC: Boolean;
end;
T34 = class(TObject)
  Pad0: array[0..$6C-$4-1] of Byte;
  F6C: T6C;
end;
T4 = class(TObject)
  Pad0: array[0..$34-$4-1] of Byte;
  F34: T34;
end;
T18 = class(TObject)
  procedure dep_0078DFD4(P: TObject);
end;
{$A1}
TX = class(TObject)
  F4: T4;
  Pad0: array[0..$18-$8-1] of Byte;
  F18: T18;
  F1C: Byte;
  Pad1: array[0..$7D-$1D-1] of Byte;
  F7D: Boolean;
  F7E: Boolean;
  function dep_0078E2F8: Boolean;
  function dep_0078E2EC: Byte;
  procedure dep_0078EAA0(P: TObject);
  procedure dep_0078EB28(P: TObject);
  procedure dep_0078E954(P: TObject);
  procedure sub_0078E8B0(P: TObject);
end;
{$A8}
implementation
function T6C.dep_007323EC: Boolean; begin Result := False; end;
procedure T18.dep_0078DFD4(P: TObject); begin end;
function TX.dep_0078E2F8: Boolean; begin Result := False; end;
function TX.dep_0078E2EC: Byte; begin Result := 0; end;
procedure TX.dep_0078EAA0(P: TObject); begin end;
procedure TX.dep_0078EB28(P: TObject); begin end;
procedure TX.dep_0078E954(P: TObject); begin end;
procedure TX.sub_0078E8B0(P: TObject);
begin
  if dep_0078E2F8 and (F1C <> 0) and (dep_0078E2EC <> 0) then
  begin
    if (F4.F34.F6C.dep_007323EC or F7D) and ((dep_0078E2EC <> 1) or F7E) and
      ((F1C = 1) or (F1C = 2)) then
    begin
      dep_0078EAA0(P);
      dep_0078EB28(P);
    end;
    dep_0078E954(P);
    F18.dep_0078DFD4(P);
  end
  else if dep_0078E2F8 and (dep_0078E2EC <> 0) then
    dep_0078E954(P);
end;
end.
