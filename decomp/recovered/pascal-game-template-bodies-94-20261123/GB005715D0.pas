unit GB005715D0;
interface
type
TCP1 = procedure(P: Integer); cdecl;
TCP2 = procedure(N: Integer; P: Pointer); cdecl;
PCP = ^Integer;
TS = class(TObject)
  procedure dep_00572288(H: Integer);
end;
TQ = class(TObject)
  F4, F8: Integer;
  FC: TS;
end;
TB = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Integer;
  function dep_00516F2C: Boolean;
  function dep_00516FA4: TQ;
end;
TX = class(TObject)
  procedure dep_00515C98(P: TB);
  procedure sub_005715D0(P: TB);
end;
var
  dep_008FBFC8: PCP;
  dep_008FC1BC: PCP;
implementation
procedure TS.dep_00572288(H: Integer); begin end;
function TB.dep_00516F2C: Boolean; begin Result := False; end;
function TB.dep_00516FA4: TQ; begin Result := nil; end;
procedure TX.dep_00515C98(P: TB); begin end;
procedure TX.sub_005715D0(P: TB);
begin
  if P.F1C <> 0 then begin
    if P.dep_00516F2C then
      P.dep_00516FA4.FC.dep_00572288(P.F1C)
    else begin
      TCP1(dep_008FBFC8^ + 0)(P.F1C);
      TCP2(dep_008FC1BC^ + 0)(1, @P.F1C);
    end;
    dep_00515C98(P);
  end;
end;
end.
