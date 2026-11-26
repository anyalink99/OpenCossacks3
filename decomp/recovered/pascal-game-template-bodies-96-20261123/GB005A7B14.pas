unit GB005A7B14;
interface
type
TP = class(TObject)
  Pad0: array[0..$34-4-1] of Byte;
  F34: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$A8-4-1] of Byte;
  FA8: Integer;
  Pad1: array[0..$278-$AC-1] of Byte;
  F278: TObject;
  Pad2: array[0..$288-$27C-1] of Byte;
  F288: Single;
  function dep_0086A1CC: Boolean;
  procedure sub_005A7B14(P1: TP; P2: TObject; var N: Integer; var X: Single);
end;
var dep_00903F98: Boolean;
implementation
function TX.dep_0086A1CC: Boolean; begin Result := False; end;
procedure TX.sub_005A7B14(P1: TP; P2: TObject; var N: Integer; var X: Single);
begin
  if dep_0086A1CC and (F278 = P2) and (FA8 > 0) then begin
    if dep_00903F98 then X := X - (N + P1.F34);
    if FA8 < X then F288 := FA8 - (X - F288)
    else if X < 0 then F288 := F288 - X;
  end;
end;
end.
