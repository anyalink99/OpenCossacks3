unit GB006563E8;
interface
type
TW5 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  FC: Integer;
end;
TW7 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
  F14: Integer;
end;
TW6 = class(TObject)
  function dep_005515A8(P0: Integer): TW7;
end;
TW4 = class(TObject)
  Pad0: array[0..283] of Byte;
  F120: TW6;
end;
TW3 = class(TObject)
  function dep_0086E560(P0: Integer): TW5;
  function dep_0086E5E4: Integer;
end;
TW2 = class(TObject)
  function dep_0086F740: TW3;
  function dep_0086F750: Integer;
  function dep_0086F760: Integer;
end;
TW1 = class(TObject)
  Pad0: array[0..207] of Byte;
  FD4: TW2;
  function dep_007C770C: Integer;
  function dep_007C76EC: Integer;
  function dep_007C772C: Integer;
  function dep_007C76A8: TW4;
end;
TV = class(TObject)
  function dep_00706090(P0: Integer): TW1;
end;
function dep_00705944: TV;
function sub_006563E8(A: Integer): Integer; stdcall;
implementation
function TW6.dep_005515A8(P0: Integer): TW7; begin Result := nil; end;
function TW3.dep_0086E560(P0: Integer): TW5; begin Result := nil; end;
function TW3.dep_0086E5E4: Integer; begin Result := 0; end;
function TW2.dep_0086F740: TW3; begin Result := nil; end;
function TW2.dep_0086F750: Integer; begin Result := 0; end;
function TW2.dep_0086F760: Integer; begin Result := 0; end;
function TW1.dep_007C770C: Integer; begin Result := 0; end;
function TW1.dep_007C76EC: Integer; begin Result := 0; end;
function TW1.dep_007C772C: Integer; begin Result := 0; end;
function TW1.dep_007C76A8: TW4; begin Result := nil; end;
function TV.dep_00706090(P0: Integer): TW1; begin Result := nil; end;
function dep_00705944: TV; begin Result := nil; end;
function sub_006563E8(A: Integer): Integer; stdcall;
var O: TW1; L: TW3; W: Integer; I: Integer; P: TW7;
begin
  Result := 0;
  O := dep_00705944.dep_00706090(A);
  if (O <> nil) and (O.FD4 <> nil) then begin
    L := O.FD4.dep_0086F740;
    if L <> nil then begin
      W := Abs(O.dep_007C770C - O.dep_007C76EC) * (L.dep_0086E560(O.FD4.dep_0086F750).FC - O.FD4.dep_0086F760 + 1);
      Dec(W, Abs(O.dep_007C772C - O.dep_007C76EC));
      Inc(Result, W);
      for I := O.FD4.dep_0086F750 + 1 to L.dep_0086E5E4 - 1 do begin
        P := O.dep_007C76A8.F120.dep_005515A8(L.dep_0086E560(I).F8);
        if P <> nil then
          Inc(Result, L.dep_0086E560(I).FC * Abs(P.F14 - P.F10));
      end;
    end;
  end;
end;
end.
