unit GB007B59C0;
interface
type
TR = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$10C-5] of Byte;
  F10C: TR;
  function dep_007B55D0(P1, P2: Integer; A2: Single): Integer;
  function sub_007B59C0(P1, P2: Integer; A1: Integer; A2: Single): Integer;
end;
implementation
function TX.dep_007B55D0(P1, P2: Integer; A2: Single): Integer; begin Result := 0; end;
function TX.sub_007B59C0(P1, P2: Integer; A1: Integer; A2: Single): Integer;
var S: Integer;
begin
  with F10C do begin
    S := F14;
    F14 := A1;
  end;
  S := S;
  Result := dep_007B55D0(P1, P2, A2);
  F10C.F14 := S;
end;
end.
