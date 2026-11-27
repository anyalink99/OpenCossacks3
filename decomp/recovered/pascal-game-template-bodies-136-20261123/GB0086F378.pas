unit GB0086F378;
interface
type
TR = class(TObject)
  Pad0: array[0..8-5] of Byte;
  F8: Integer;
end;
TN = class(TObject)
  Pad0: array[0..$51-5] of Byte;
  F51: Boolean;
  function dep_0086E5E4: Integer;
  function dep_0086E560(V: Integer): TR;
end;
TC = class(TObject)
  function dep_0086EB38(V: Integer): TN;
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TC;
  function sub_0086F378(P: TN): TN;
end;
function dep_0086DF8C: Double;
implementation
function TN.dep_0086E5E4: Integer; begin Result := 0; end;
function TN.dep_0086E560(V: Integer): TR; begin Result := nil; end;
function TC.dep_0086EB38(V: Integer): TN; begin Result := nil; end;
function dep_0086DF8C: Double; begin Result := 0; end;
function TX.sub_0086F378(P: TN): TN;
var N: Integer; X: packed record E: Extended; end; R: TR;
begin
  while False and (@N = nil) do ;
  Result := P;
  if (P <> nil) and P.F51 then begin
    N := P.dep_0086E5E4;
    X.E := N - 0.1;
    R := P.dep_0086E560(Trunc(dep_0086DF8C * X.E));
    if R = nil then
      Result := nil
    else
      Result := FC.dep_0086EB38(R.F8);
    if (Result <> nil) and Result.F51 then
      Result := sub_0086F378(Result);
  end;
end;
end.
