unit GB005B4458;
interface
type TS = class(TObject)
  function dep_005ABF38(Buf: Pointer; N: Integer): Integer;
end;
TX = class(TObject)
  F4: Integer;
  F8: PInteger;
  FC: Integer;
  F10: Integer;
  function dep_005B3E48: Boolean;
  procedure dep_005B48B4;
  function dep_005B3E30: Integer;
  procedure dep_005B4334(N: Integer);
  function sub_005B4458(P: TS): Boolean;
end;
procedure dep_008CE250(B: Boolean; X: Integer);
implementation
function TS.dep_005ABF38(Buf: Pointer; N: Integer): Integer; begin Result := 0; end;
function TX.dep_005B3E48: Boolean; begin Result := False; end;
procedure TX.dep_005B48B4; begin end;
function TX.dep_005B3E30: Integer; begin Result := 0; end;
procedure TX.dep_005B4334(N: Integer); begin end;
procedure dep_008CE250(B: Boolean; X: Integer); begin end;
function TX.sub_005B4458(P: TS): Boolean;
var W: Integer;
begin
  Result := False;
  try
    if dep_005B3E48 then dep_005B48B4;
    if FC < $E then begin
      W := P.dep_005ABF38(@PChar(F8)[FC], $E - FC);
      if W > 0 then Inc(FC, W);
      if FC = $E then begin
        F10 := 0;
        if dep_005B3E30 < 0 then F8^ := 0;
        dep_005B4334(dep_005B3E30);
      end;
    end;
    if FC >= $E then begin
      dep_008CE250(dep_005B3E30 >= FC - $E, 0);
      W := P.dep_005ABF38(@PChar(F8)[FC], dep_005B3E30 + $E - FC);
      if W > 0 then Inc(FC, W);
    end;
    Result := dep_005B3E48;
  except
  end;
end;
end.
