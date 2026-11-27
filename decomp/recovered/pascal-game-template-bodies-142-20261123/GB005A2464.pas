unit GB005A2464;
interface
type
TX = class(TObject)
  function dep_005A22A4(K: Word): Boolean;
  function dep_005A2564: Boolean;
  procedure dep_005A24D8;
  procedure sub_005A2464(K: Word);
end;
var dep_009038CC: array[0..255] of Byte;
  dep_009038E0: Byte;
implementation
function TX.dep_005A22A4(K: Word): Boolean; begin Result := False; end;
function TX.dep_005A2564: Boolean; begin Result := False; end;
procedure TX.dep_005A24D8; begin end;
procedure TX.sub_005A2464(K: Word);
begin
  if K = $14 then begin
    if not dep_005A22A4($14) then
      if dep_005A2564 then dep_009038E0 := $80 else dep_009038E0 := $81;
  end else
    dep_009038CC[K and $FF] := $80;
  dep_005A24D8;
end;
end.
