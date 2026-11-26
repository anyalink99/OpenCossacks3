unit GB006195DC;
interface
type
TT = record D0, D8: Double; end;
TC = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Pointer;
  function dep_00863B54: Integer;
  procedure dep_00863AF4(I: Integer);
  procedure dep_008639CC;
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TC;
  F10: Integer;
  F14: Integer;
  F18: Single;
  F1C: Boolean;
  F1D: Boolean;
  Pad1E: Word;
  F20: Double;
  function dep_004CC5C8: Pointer;
  procedure sub_006195DC(var T: TT);
end;
procedure dep_00872CE4;
function dep_00872DBC: Double;
function dep_004A69FC(S: Single): Single;
implementation
function TC.dep_00863B54: Integer; begin Result := 0; end;
procedure TC.dep_00863AF4(I: Integer); begin end;
procedure TC.dep_008639CC; begin end;
function TX.dep_004CC5C8: Pointer; begin Result := nil; end;
procedure dep_00872CE4; begin end;
function dep_00872DBC: Double; begin Result := 0; end;
function dep_004A69FC(S: Single): Single; begin Result := 0; end;
procedure TX.sub_006195DC(var T: TT);
var L: Single; O: TC;
begin
  if (T.D8 > F20) and (FC <> nil) and (F14 > 0) and F1D and (F10 >= 0) and (FC.dep_00863B54 > F10) then begin
    dep_00872CE4;
    F18 := F18 + dep_00872DBC * (T.D0 * 1000) / F14;
    if F18 > 1 then begin
      L := dep_004A69FC(F18);
      O := FC;
      O.dep_00863AF4(F10);
      O.F10 := dep_004CC5C8;
      O.dep_008639CC;
      F18 := L;
    end;
    F20 := T.D8;
  end;
end;
end.
