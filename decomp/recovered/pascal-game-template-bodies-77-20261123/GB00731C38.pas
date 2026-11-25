unit GB00731C38;
interface
type
TQ = class(TObject)
  F4: Integer;
  F8: Integer;
  function dep_004AA618(I: Integer): Integer;
end;
TE = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: TQ;
end;
TV00731C38 = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  function dep_00731B48(I: Integer): TE;
  function sub_00731C38(V: Integer): Integer;
end;
function dep_00403A0C(N: Integer): Integer;
implementation
function TQ.dep_004AA618(I: Integer): Integer; begin Result := 0; end;
function TV00731C38.dep_00731B48(I: Integer): TE; begin Result := nil; end;
function dep_00403A0C(N: Integer): Integer; begin Result := 0; end;
function TV00731C38.sub_00731C38(V: Integer): Integer;
var N, K, R, I, J: Integer;
begin
  N := 0;
  for I := 0 to FC - 1 do
    for J := 0 to dep_00731B48(I).FC.F8 - 1 do
      if dep_00731B48(I).FC.dep_004AA618(J) = V then
      begin
        Inc(N);
        Break;
      end;
  if N = 0 then
  begin
    Result := 0;
    Exit;
  end;
  R := dep_00403A0C(N);
  if R = 0 then
  begin
    Result := 0;
    Exit;
  end;
  K := 0;
  for I := 0 to FC - 1 do
    for J := 0 to dep_00731B48(I).FC.F8 - 1 do
      if dep_00731B48(I).FC.dep_004AA618(J) = V then
      begin
        Inc(K);
        if K = R then
        begin
          Result := I;
          Exit;
        end;
        Break;
      end;
end;
end.
