//799C1C 974 @TS.sub_00799C1C TS.sub_00799C1C
unit GB00799C1C;
interface
type
TIt = class
  Pad: array[0..$17] of Byte;
  F1C: Integer;
  Pad2: array[0..$108-$20-1] of Byte;
  F108: Integer;
end;
TL = class
  function dep_0079AF6C: Integer;
  function dep_0079AF38(I: Integer): TIt;
  procedure dep_0079AF04(I, J: Integer);
end;
TS = class
  Pad: array[0..$37] of Byte;
  F3C: TObject;
  procedure sub_00799C1C(L: TL);
end;
var dep_00791A10, dep_00791A88, dep_00791918, dep_00791994, dep_00791B00, dep_00791B80, dep_00791C00, dep_00791C80: TClass;
implementation
function TL.dep_0079AF6C: Integer; begin Result := 0; end;
function TL.dep_0079AF38(I: Integer): TIt; begin Result := nil; end;
procedure TL.dep_0079AF04(I, J: Integer); begin end;
procedure TS.sub_00799C1C(L: TL);
var A, B, Lo, Hi, Last: Integer; Flag: Boolean; I, J, K, N: Integer;
  procedure dep_00799A64;
  begin
    if (L <> nil) and (A = B) then begin Lo := 0; Hi := 0; end;
  end;
begin
  if (F3C is dep_00791A10) or (F3C is dep_00791A88) then
  begin
    if F3C is dep_00791A10 then
    begin
      A := 2; B := 0; K := 1;
    end
    else
    begin
      A := 1; B := 0; K := 2;
    end;
    for I := 0 to L.dep_0079AF6C - 1 do
      if L.dep_0079AF38(I).F1C = A then
        L.dep_0079AF38(I).F108 := 0
      else if L.dep_0079AF38(I).F1C = B then
        L.dep_0079AF38(I).F108 := 1
      else if L.dep_0079AF38(I).F1C = K then
        L.dep_0079AF38(I).F108 := 2
      else
        L.dep_0079AF38(I).F108 := 3;
  end
  else if (F3C is dep_00791918) or (F3C is dep_00791994) then
  begin
    if F3C is dep_00791918 then
    begin
      A := 2; B := 0;
    end
    else
    begin
      A := 0; B := 2;
    end;
    dep_00799A64;
    if Hi > -1 then
    begin
      Last := L.dep_0079AF6C - 1;
      for I := Lo to Hi do
        if L.dep_0079AF38(I).F1C <> 1 then
        begin
          Flag := True;
          for J := I + 1 to Hi do
            if L.dep_0079AF38(J).F1C = 1 then
            begin
              Flag := False;
              L.dep_0079AF04(I, J);
              Break;
            end;
          if Flag then
          begin
            Last := I;
            Break;
          end;
        end;
      Last := Last - Lo - 1;
      for I := Last div 2 + 1 to Last do
      begin
        J := Lo + I;
        N := Hi - (I - Last div 2 - 1);
        L.dep_0079AF04(J, N);
      end;
    end;
  end
  else if (F3C is dep_00791B00) or (F3C is dep_00791B80) then
  begin
    if F3C is dep_00791B00 then
    begin
      A := 2; B := 0;
    end
    else
    begin
      A := 0; B := 2;
    end;
    dep_00799A64;
    for I := Lo to Hi do
      if L.dep_0079AF38(I).F1C <> 1 then
      begin
        Flag := True;
        for J := I + 1 to Hi do
          if L.dep_0079AF38(J).F1C = 1 then
          begin
            Flag := False;
            L.dep_0079AF04(I, J);
            Break;
          end;
        if Flag then Break;
      end;
  end
  else if (F3C is dep_00791C00) or (F3C is dep_00791C80) then
  begin
    if F3C is dep_00791C00 then
    begin
      A := 2; B := 0;
    end
    else
    begin
      A := 0; B := 2;
    end;
    dep_00799A64;
    for I := Hi downto Lo do
      if L.dep_0079AF38(I).F1C <> 1 then
      begin
        Flag := True;
        for J := I - 1 downto Lo do
          if L.dep_0079AF38(J).F1C = 1 then
          begin
            Flag := False;
            L.dep_0079AF04(I, J);
            Break;
          end;
        if Flag then Break;
      end;
  end;
end;
end.
