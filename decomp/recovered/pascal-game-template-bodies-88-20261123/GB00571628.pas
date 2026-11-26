unit GB00571628;
interface
type
TALSi = procedure(S, P, V: Integer); cdecl;
PALSi = ^Integer;
TF18 = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: Integer;
end;
TQ = class(TObject)
  Pad0: array[0..$334-5] of Byte;
  F334: Boolean;
end;
TR = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TQ;
end;
TP = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TF18;
  F1C: Integer;
end;
TX = class(TObject)
  procedure sub_00571628(P: TP);
end;
var dep_008FC4F8: PALSi;
function dep_00516F2C(P: TP): Boolean;
function dep_00516FA4(P: TP): TR;
implementation
function dep_00516F2C(P: TP): Boolean; begin Result := False; end;
function dep_00516FA4(P: TP): TR; begin Result := nil; end;
procedure TX.sub_00571628(P: TP);
begin
  if dep_00516F2C(P) then begin
    TALSi(dep_008FC4F8^ + 0)(P.F1C, $1007, 0);
    dep_00516FA4(P).FC.F334 := P.F18.F44 > 1;
  end else
    TALSi(dep_008FC4F8^ + 0)(P.F1C, $1007, Ord(P.F18.F44 > 1));
end;
end.
