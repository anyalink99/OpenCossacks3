unit GB00732414;
interface
type
TS8 = set of 0..7;
{$A1}
TE = class(TObject)
  Pad0: array[0..$12-$4-1] of Byte;
  F12: TS8;
end;
TP = class(TObject)
  function dep_00863AA0(P: Integer): TE;
end;
TX = class(TObject)
  Pad0: array[0..$1C-$4-1] of Byte;
  F1C: Byte;
  Pad1: array[0..$E8-$1D-1] of Byte;
  FE8: Byte;
  Pad2: array[0..$F0-$E9-1] of Byte;
  FF0: Byte;
  FF1: Byte;
  Pad3: array[0..$130-$F2-1] of Byte;
  F130: Boolean;
  function dep_00733828(P: TP): Boolean;
  procedure dep_007340E4(P: Integer);
  procedure dep_00733B68;
  function sub_00732414(P1: TP; P2: Integer): Boolean;
end;
{$A8}
implementation
function TP.dep_00863AA0(P: Integer): TE; begin end;
function TX.dep_00733828(P: TP): Boolean; begin end;
procedure TX.dep_007340E4(P: Integer); begin end;
procedure TX.dep_00733B68; begin end;
function TX.sub_00732414(P1: TP; P2: Integer): Boolean;
var E: TE;
begin
  Result := Result; Result := Result; Result := Result; Result := Result; Result := Result; Result := Result; Result := Result; Result := Result; Result := Result; Result := Result; Result := Result; Result := Result; Result := Result; Result := Result; Result := Result;
  P1 := P1; P1 := P1; P1 := P1; P1 := P1; P1 := P1; P1 := P1; P1 := P1; P1 := P1; P1 := P1; P1 := P1; P1 := P1; P1 := P1;
  Result := True;
  if (FF1 <> 0) and F130 then
  begin
    E := P1.dep_00863AA0(P2);
    if FF1 = 1 then
    begin
      Result := ((FF0 = 1) and (1 in E.F12)) or (3 in E.F12);
      Exit;
    end;
    if FF1 = 3 then
    begin
      if FE8 <> 3 then begin Result := True; Exit; end;
      if F1C in [2, 3] then begin if not (1 in E.F12) then Exit; end
      else if FF0 = 0 then begin Result := 3 in E.F12; if not (2 in E.F12) then Exit; end
      else if not (1 in E.F12) then Exit;
    end
    else if not (1 in E.F12) then Exit;
    if dep_00733828(P1) then
    begin
      dep_007340E4(P2);
      dep_00733B68;
    end;
  end;
end;
end.
