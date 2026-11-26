unit GB00770ED4;
//SYM TX.sub_00770ED4
//KEEPC ["TC0086724C"]
interface
type
TC0086724C = class(TObject) Pad0: array[0..$180-5] of Byte; F180: Integer; end;
TG = class(TObject) procedure dep_00863A54(I: Integer); end;
TP = class(TObject) Pad0: array[0..$58-5] of Byte; F58: TObject; end;
TL = class(TObject) Pad0: array[0..7] of Byte; FC: Integer; end;
TX = class(TObject)
  Pad0: array[0..$2C0-5] of Byte;
  F2C0: TG;
  Pad1: array[0..$390-$2C4-1] of Byte;
  F390: Boolean;
  Pad2: array[0..2] of Byte;
  F394: TL;
  procedure dep_0076C95C;
  function sub_00770ED4(P: TP): Boolean;
end;
implementation
procedure TG.dep_00863A54(I: Integer); begin end;
procedure TX.dep_0076C95C; begin end;
function TX.sub_00770ED4(P: TP): Boolean;
var G: TG; C: Integer;
begin
  G := F2C0;
  if (G <> nil) and F390 and (P <> nil) and (P <> nil) and (P.F58 is TC0086724C) and
     (TC0086724C(P.F58).F180 >= 0) then begin
    C := F394.FC;
    C := C; C := C;
    G.dep_00863A54(TC0086724C(P.F58).F180);
    dep_0076C95C;
    Result := C < F394.FC;
  end else
    Result := False;
end;
end.
