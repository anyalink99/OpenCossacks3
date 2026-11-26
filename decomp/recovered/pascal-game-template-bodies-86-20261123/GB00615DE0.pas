unit GB00615DE0;
interface
type
TVec3 = record X, Y, Z: Single; end;
TS = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Single; F20: Single; F24: Single;
end;
TQ = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TS; F48: TS;
end;
TQ2 = class(TObject)
  function dep_007CC45C: TVec3;
end;
TL = class(TObject)
  procedure dep_00776464(A, B: Single);
  procedure dep_00776478(A, B: Single);
end;
TX = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: Boolean; F29: Boolean; Pad2A: array[$2A..$2B] of Byte;
  F2C: Single; F30: Single; F34: Single; F38: Boolean;
  function dep_006150DC: TL;
  function dep_0061535C: TL;
  function dep_004CC5C8: TQ;
  procedure sub_00615DE0(P: Boolean);
end;
implementation
function TQ2.dep_007CC45C: TVec3; begin end;
procedure TL.dep_00776464(A, B: Single); begin end;
procedure TL.dep_00776478(A, B: Single); begin end;
function TX.dep_006150DC: TL; begin Result := nil; end;
function TX.dep_0061535C: TL; begin Result := nil; end;
function TX.dep_004CC5C8: TQ; begin Result := nil; end;
procedure TX.sub_00615DE0(P: Boolean);
var L: TL; O: TQ;
begin
  L := dep_006150DC;
{$B+}
  if (L = nil) and P then
{$B-}
    L := dep_0061535C;
  if L <> nil then begin
    O := dep_004CC5C8;
    L.dep_00776464(O.F44.F1C, O.F44.F24);
    if F28 then begin
      if F38 then begin
        L.dep_00776478(TQ2(O).dep_007CC45C.X, TQ2(O).dep_007CC45C.Z);
      end else
        L.dep_00776478(O.F48.F1C, O.F48.F24);
    end else if F29 then
      L.dep_00776478(F2C, F34);
  end;
end;
end.
