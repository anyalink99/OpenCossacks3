unit GB007481E0;
interface
type
TN = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TN;
  Pad1: array[0..$30-$14-1] of Byte;
  F30: Boolean;
  Pad2: array[0..$40-$31-1] of Byte;
  F40: TN;
  F44: TN;
end;
TL = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TN;
end;
TX = class(TObject)
  Pad0: array[0..$7C-5] of Byte;
  F7C: TL;
  function dep_00748254(A, B: TN): TN;
  function sub_007481E0(P: TN): TN;
end;
implementation
function TL.dep_0089DF30(I: Integer): TN; begin Result := nil; end;
function TX.dep_00748254(A, B: TN): TN; begin Result := nil; end;
function TX.sub_007481E0(P: TN): TN;
var A, B: TN; I: Integer;
begin
  while False and (@P = nil) do ;
  Result := nil;
  if P = nil then Exit;
  A := P;
  while (A.F40 <> nil) and not A.F40.F30 do A := A.F40;
  B := P;
  while (B.F44 <> nil) and not B.F44.F30 do B := B.F44;
  for I := F7C.FC - 1 downto 0 do begin
    Result := F7C.dep_0089DF30(I);
    if (Result.F10 = A) or (Result.F10 = B) then Exit;
  end;
  Result := dep_00748254(A, B);
end;
end.
