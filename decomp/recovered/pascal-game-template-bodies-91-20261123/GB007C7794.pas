unit GB007C7794;
interface
type
TA4 = class(TObject)
  Pad: array[0..$B0-4-1] of Byte;
  FB0: Integer;
  FB4: Integer;
  Pad1: array[0..$D0-$B8-1] of Byte;
  FD0: Byte;
  procedure dep_00568820;
  procedure dep_00568904;
end;
T3C = class(TObject)
  Pad: array[0..$11-4-1] of Byte;
  F11: Byte;
  F12: Boolean;
end;
TC8 = class(TObject)
  Pad: array[0..$3C-4-1] of Byte;
  F3C: T3C;
  function dep_00846754(P: T3C): Boolean;
end;
T58 = class(TObject)
  function dep_007C7784: Byte;
end;
TX = class(TObject)
  Pad: array[0..$58-4-1] of Byte;
  F58: T58;
  Pad1: array[0..$A0-$5C-1] of Byte;
  FA0: Boolean;
  Pad2: array[0..$A4-$A1-1] of Byte;
  FA4: TA4;
  Pad3: array[0..$C8-$A8-1] of Byte;
  FC8: TC8;
  function dep_004C9D90: Integer;
  function dep_004C9D70(I: Integer): TX;
  procedure sub_007C7794(A: Byte);
end;
implementation
procedure TA4.dep_00568820; begin end;
procedure TA4.dep_00568904; begin end;
function TC8.dep_00846754(P: T3C): Boolean; begin Result := False; end;
function T58.dep_007C7784: Byte; begin Result := 0; end;
function TX.dep_004C9D90: Integer; begin Result := 0; end;
function TX.dep_004C9D70(I: Integer): TX; begin Result := nil; end;
procedure TX.sub_007C7794(A: Byte);
var I: Integer;
begin
  if A = 0 then
  begin
    FA4.dep_00568820;
    with FA4 do
      if FD0 = 1 then
      begin
        FB4 := FB0;
        dep_00568904;
      end;
  end;
  FA4.FD0 := A;
  with FC8 do
    if not dep_00846754(F3C) then Exit;
  if FA0 then
  begin
    if FC8.F3C.F12 then
      for I := 1 to dep_004C9D90 - 1 do
        dep_004C9D70(I).sub_007C7794(A);
  end
  else
    with FC8.F3C do
    begin
      if (F11 = 0) or (F11 = 2) then
        FA4.FD0 := F58.dep_007C7784;
      if F12 then
        for I := 1 to dep_004C9D90 - 1 do
          dep_004C9D70(I).sub_007C7794(FA4.FD0);
    end;
end;
end.