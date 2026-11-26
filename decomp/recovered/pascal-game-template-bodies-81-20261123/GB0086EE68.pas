unit GB0086EE68;
//SYM TX.sub_0086EE68
interface
type
TE = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  Pad1: array[0..3] of Byte;
  F10: Integer;
end;
TR = class(TObject) function dep_005515FC(V: Integer): Integer; end;
TQ = class(TObject) Pad0: array[0..$120-5] of Byte; F120: TR; end;
TW = class(TObject) function dep_007C76A8: TQ; end;
TL = class(TObject) function dep_0086E560(K: Integer): TE; end;
TX = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW;
  Pad1: array[0..3] of Byte;
  F10: TL;
  F14: Integer;
  function sub_0086EE68: Integer;
end;
implementation
function TR.dep_005515FC(V: Integer): Integer; begin Result := 0; end;
function TW.dep_007C76A8: TQ; begin Result := nil; end;
function TL.dep_0086E560(K: Integer): TE; begin Result := nil; end;
function TX.sub_0086EE68: Integer;
var V: Integer; W: Cardinal;
begin
  W := F10.dep_0086E560(F14).F10;
  if W = $FFFFFFFF then begin
    V := F8.dep_007C76A8.F120.dep_005515FC(F10.dep_0086E560(F14).F8);
    F10.dep_0086E560(F14).F10 := V;
    W := F10.dep_0086E560(F14).F10;
  end;
  Result := W;
end;
end.
