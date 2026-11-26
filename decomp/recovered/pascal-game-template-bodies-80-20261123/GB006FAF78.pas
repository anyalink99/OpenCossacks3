//6FAF78 143 XDScriptSteamAPP.sub_006FAF78 sub_006FAF78
unit GB006FAF78;
interface
type
TR = class(TObject) end;
TQ = class(TObject)
  Pad0: array[0..$2CC-$4-1] of Byte;
  F2CC: TObject;
  F2D0, F2D4, F2D8, F2DC, F2E0: AnsiString;
end;
function dep_00703BE8: Boolean;
function dep_00703BFC: TQ;
function dep_00705944: TR;
function dep_00706000(R: TR; const S: AnsiString): TObject;
procedure sub_006FAF78(A, B, C: Integer; const S4, S5, S6, S7, S8, S9: AnsiString);
implementation
function dep_00703BE8: Boolean; begin Result := False; end;
function dep_00703BFC: TQ; begin Result := nil; end;
function dep_00705944: TR; begin Result := nil; end;
function dep_00706000(R: TR; const S: AnsiString): TObject; begin Result := nil; end;
procedure sub_006FAF78(A, B, C: Integer; const S4, S5, S6, S7, S8, S9: AnsiString);
var O: TObject;
begin
  if dep_00703BE8 and (dep_00703BFC <> nil) then
  begin
    O := dep_00706000(dep_00705944, S9);
    dep_00703BFC.F2CC := O;
    dep_00703BFC.F2D0 := S8;
    dep_00703BFC.F2D4 := S7;
    dep_00703BFC.F2D8 := S6;
    dep_00703BFC.F2DC := S5;
    dep_00703BFC.F2E0 := S4;
  end;
end;
end.
