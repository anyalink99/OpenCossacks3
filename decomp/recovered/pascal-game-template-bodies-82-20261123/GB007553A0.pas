unit GB007553A0;
interface
type
TQ = class(TObject)
  F4: Integer;
  function dep_0059B8FC(X, Y: Integer): Single;
end;
TT = class(TObject)
  F4: Integer;
  F8: Integer;
end;
TE8 = class(TObject)
  Pad0: array[0..$A8-5] of Byte;
  FA8, FAC, FB0, FB4, FB8, FBC, FC0, FC4: TQ;
end;
T10 = class(TObject)
  Pad0: array[0..$C8-5] of Byte;
  FC8: TT;
  Pad1: array[0..$E8-$CC-1] of Byte;
  FE8: TE8;
end;
T4 = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: T10;
end;
TV007553A0 = class(TObject)
  F4: T4;
  function sub_007553A0(X, Y: Integer): Single;
end;
function dep_0082EDCC(T: TT; X, Y: Integer): Single;
implementation
function TQ.dep_0059B8FC(X, Y: Integer): Single; begin Result := 0; end;
function dep_0082EDCC(T: TT; X, Y: Integer): Single; begin Result := 0; end;
function TV007553A0.sub_007553A0(X, Y: Integer): Single;
var
  O: Integer;
  HH: Integer;
  HW: Integer;
begin
  HW := F4.F10.FC8.F8 div 2;
  HH := F4.F10.FC8.F4 div 2;
  O := F4.F10.FE8.FB4.F4;
  if X < -HW then
  begin
    if Y < -HH then
      Result := F4.F10.FE8.FA8.dep_0059B8FC(HW + (X + O), HH + (Y + O))
    else if Y <= HH then
      Result := F4.F10.FE8.FAC.dep_0059B8FC(HW + (X + O), Y + HH)
    else
      Result := F4.F10.FE8.FB0.dep_0059B8FC(HW + (X + O), Y - HH);
  end
  else if X <= HW then
  begin
    if Y < -HH then
      Result := F4.F10.FE8.FB4.dep_0059B8FC(X + HW, HH + (Y + O))
    else if Y <= HH then
      Result := dep_0082EDCC(TT(Pointer(F4.F10.FC8)), Y + HH, HW - X)
    else
      Result := F4.F10.FE8.FB8.dep_0059B8FC(X + HW, Y - HH);
  end
  else
  begin
    if Y < -HH then
      Result := F4.F10.FE8.FBC.dep_0059B8FC(X - HW, HH + (Y + O))
    else if Y <= HH then
      Result := F4.F10.FE8.FC0.dep_0059B8FC(X - HW, Y + HH)
    else
      Result := F4.F10.FE8.FC4.dep_0059B8FC(X - HW, Y - HH);
  end;
end;
end.
