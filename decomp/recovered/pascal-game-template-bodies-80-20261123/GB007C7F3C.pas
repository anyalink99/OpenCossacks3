unit GB007C7F3C;
//M TX.sub_007C7F3C
interface
type
TVec3 = record X, Y, Z: Single; end;
T44 = class(TObject)
  procedure dep_00890D28(var V: TVec3);
  procedure dep_00890D00(const V: TVec3);
end;
TD8 = class(TObject)
  Pad0: array[0..$44-$4-1] of Byte;
  F44: T44;
end;
TCC = class(TObject)
  Pad0: array[0..$9C-$4-1] of Byte;
  F9C: Boolean;
end;
T4C = class(TObject)
  Pad0: array[0..$1A-$4-1] of Byte;
  F1A: Boolean;
  F1B: Boolean;
  Pad1: array[0..$20-$1C-1] of Byte;
  F20: Boolean;
  F21: Boolean;
end;
TC8 = class(TObject)
  Pad0: array[0..$4C-$4-1] of Byte;
  F4C: T4C;
  function dep_00846754(P: T4C): Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$44-$4-1] of Byte;
  F44: T44;
  Pad1: array[0..$A0-$48-1] of Byte;
  FA0: Boolean;
  Pad2: array[0..$C8-$A1-1] of Byte;
  FC8: TC8;
  FCC: TCC;
  Pad3: array[0..$D8-$D0-1] of Byte;
  FD8: TD8;
  Pad4: array[0..$1B2-$DC-1] of Byte;
  F1B2: Word;
  procedure dep_007CBA68(B: Boolean);
  procedure dep_007CAA80(B: Boolean);
  procedure dep_007CEF80(A, B: Boolean);
  procedure dep_007CF914;
  procedure sub_007C7F3C;
end;
implementation
procedure T44.dep_00890D28(var V: TVec3); begin end;
procedure T44.dep_00890D00(const V: TVec3); begin end;
function TC8.dep_00846754(P: T4C): Boolean; begin Result := False; end;
procedure TX.dep_007CBA68(B: Boolean); begin end;
procedure TX.dep_007CAA80(B: Boolean); begin end;
procedure TX.dep_007CEF80(A, B: Boolean); begin end;
procedure TX.dep_007CF914; begin end;
procedure TX.sub_007C7F3C;
var V: TVec3; LD: TD8; LC: TC8; L4: T4C;
begin
  if not FA0 then Exit;
  LD := FD8;
  if LD <> nil then begin
    F44.dep_00890D28(V);
    LD.F44.dep_00890D00(V);
  end;
  if (F1B2 <> 0) and not FCC.F9C then dep_007CBA68(False);
  LC := FC8;
  if not LC.dep_00846754(LC.F4C) then Exit;
  L4 := FC8.F4C;
  if not L4.F1A then Exit;
  if L4.F1B then dep_007CAA80(False);
  if L4.F20 then dep_007CEF80(False, False);
  if L4.F21 then dep_007CF914;
end;
end.
