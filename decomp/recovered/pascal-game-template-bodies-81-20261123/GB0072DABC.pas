unit GB0072DABC;
interface
type
TE = record A, B: Integer; end;
TEArr = array[0..0] of TE;
PEArr = ^TEArr;
TR = class(TObject)
  F4: Integer;
  F8: PEArr;
end;
TM = class(TObject)
  function dep_0082E438(B: Integer): Integer;
end;
TQ = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TObject;
end;
TP = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: TQ;
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  Pad1: array[0..$1C-$10-1] of Byte;
  F1C: TP;
  function dep_0072D984(I: Integer): TR;
  procedure sub_0072DABC;
end;
function dep_00576E34(O: TObject): TM;
implementation
function TM.dep_0082E438(B: Integer): Integer; begin Result := 0; end;
function TX.dep_0072D984(I: Integer): TR; begin Result := nil; end;
function dep_00576E34(O: TObject): TM; begin Result := nil; end;
procedure TX.sub_0072DABC;
var I, J: Integer;
begin
  for I := 0 to FC - 1 do
    for J := 0 to dep_0072D984(I).F4 - 1 do
      with dep_0072D984(I).F8^[J] do
        A := dep_00576E34(F1C.F5C.F18).dep_0082E438(B);
end;
end.
