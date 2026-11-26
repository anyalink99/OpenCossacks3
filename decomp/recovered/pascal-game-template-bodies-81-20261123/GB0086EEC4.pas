unit GB0086EEC4;
interface
type
TR = class(TObject) public
  F4: Integer; F8: TObject; FC: Integer; F10: Integer;
end;
TG = class(TObject) public
  FPad: array[0..$11B] of Byte; F120: TObject;
end;
TQ = class(TObject)
  function dep_0086E560(P: TObject): TR;
end;
TS = class(TObject) public
  F4: Integer; F8: TObject; FC, F10, F14, F18, F1C, F20, F24: Integer; F28: TQ; F2C: TObject;
  function sub_0086EEC4: Integer;
end;
function dep_007C76A8(O: TObject): TG;
function dep_005515FC(O: TObject; P: TObject): Integer;
implementation
function TQ.dep_0086E560(P: TObject): TR; begin Result := nil; end;
function dep_007C76A8(O: TObject): TG; begin Result := nil; end;
function dep_005515FC(O: TObject; P: TObject): Integer; begin Result := 0; end;
function TS.sub_0086EEC4: Integer;
begin
  Result := F28.dep_0086E560(F2C).F10;
  if Result = -1 then begin
    F28.dep_0086E560(F2C).F10 := dep_005515FC(dep_007C76A8(F8).F120, F28.dep_0086E560(F2C).F8);
    Result := F28.dep_0086E560(F2C).F10;
  end;
end;
end.
