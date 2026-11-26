unit GB0073E674;
interface
type
TVec3 = record X, Y, Z: Single; end;
TS = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: TVec3;
  function dep_00745378(B: Boolean): Boolean;
  procedure dep_00745B10(B: Boolean; X, Z: Single);
end;
TP = class(TObject)
  Pad0: array[0..$168-5] of Byte;
  F168: TS;
end;
TX = class(TObject)
  F4: TP;
  F8: Integer;
  FC: Byte;
  Pad0: array[0..$44-$D-1] of Byte;
  F44: TVec3;
  procedure sub_0073E674;
end;
implementation
function TS.dep_00745378(B: Boolean): Boolean; begin Result := False; end;
procedure TS.dep_00745B10(B: Boolean; X, Z: Single); begin end;
procedure TX.sub_0073E674;
begin
  if FC = 7 then begin
    F4.F168.F5C := F44;
    if not F4.F168.dep_00745378(True) then
      F4.F168.dep_00745B10(False, F44.X, F44.Z);
  end;
end;
end.
