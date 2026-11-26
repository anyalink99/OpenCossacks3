unit GB0072344C;
interface
type
TQ = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Integer;
  F20: Integer;
end;
TB = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TQ;
  Pad1: array[0..$3C-$10-1] of Byte;
  F3C: Boolean;
  F3D: Boolean;
  Pad2: array[0..1] of Byte;
  F40: Boolean;
end;
TP = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: Integer;
  F24: Integer;
  procedure Outer;
end;
function dep_004A6B30(V, Lo, Hi: Single): Boolean;
implementation
function dep_004A6B30(V, Lo, Hi: Single): Boolean; begin Result := False; end;
procedure TP.Outer;
var PX, PW, PH: Integer;
  function sub_0072344C(X, Y, P3, P4: Integer; B: TB): Boolean;
  var X0, X1, Y0, Y1: Single;
  begin
    Result := False;
    if (X > F20) or (Y > F24) then Exit;
    X0 := X div 2;
    Y0 := Y div 2;
    X1 := F20 - X div 2;
    Y1 := F24 - Y div 2;
    if X0 > X1 then Exit;
    if Y0 > Y1 then Exit;
    if not dep_004A6B30(P3, X0, X1) then Exit;
    if not dep_004A6B30(P4, Y0, Y1) then Exit;
    if B.F3C and B.F3D then
    begin
      Result := True;
      Exit;
    end;
    if B.F3C then
    begin
      if B.F40 then
        Result := dep_004A6B30(P3, PX, PX + PW) and dep_004A6B30(P4, PX, PX + PH)
      else
        Result := dep_004A6B30(P3, PX + B.FC.F1C div 2, PX + PW - B.FC.F1C div 2)
          and dep_004A6B30(P4, PX + B.FC.F20 div 2, PX + PH - B.FC.F20 div 2);
      Exit;
    end;
    if B.F3D then
      if not (dep_004A6B30(P3, PX - X div 2, PX + PW + X div 2)
        and dep_004A6B30(P4, PX - Y div 2, PX + PH + Y div 2)) then
        Result := True;
  end;
begin
  PX := 0; PW := 0; PH := 0;
  sub_0072344C(0, 0, 0, 0, nil);
end;
end.
