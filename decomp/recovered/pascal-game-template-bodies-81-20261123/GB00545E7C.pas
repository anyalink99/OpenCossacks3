unit GB00545E7C;
interface
type
TX = class(TObject) public
  FPad: array[0..$1B] of Byte; F20, F24, F28, F2C: Integer;
  procedure dep_00545B88(S: Single);
  procedure dep_00545BB0(S: Single);
end;
TD00545BD8 = class(TX) constructor dep_00545BD8(A, B: Integer); end;
TD00545BD8C = class of TD00545BD8;
TL = class(TObject)
  procedure dep_0089DD90(O: TObject);
end;
TS = class(TObject) public
  F4: TL;
  function dep_00545D64(A, B: Integer; S1, S2: Single): TX;
  function sub_00545E7C(A, B: Integer; S1, S2: Single; S3, S4, S5, S6: Integer): TX;
end;
var dep_00545980: TD00545BD8C;
implementation
procedure TX.dep_00545B88(S: Single); begin end;
procedure TX.dep_00545BB0(S: Single); begin end;
constructor TD00545BD8.dep_00545BD8(A, B: Integer); begin end;
procedure TL.dep_0089DD90(O: TObject); begin end;
function TS.dep_00545D64(A, B: Integer; S1, S2: Single): TX; begin Result := nil; end;
function TS.sub_00545E7C(A, B: Integer; S1, S2: Single; S3, S4, S5, S6: Integer): TX;
begin
  Result := dep_00545D64(A, B, S1, S2);
  if Result = nil then begin
    Result := dep_00545980.dep_00545BD8(A, B);
    Result.dep_00545B88(S1);
    Result.dep_00545BB0(S2);
    Result.F20 := S3;
    Result.F24 := S4;
    Result.F28 := S6;
    Result.F2C := S5;
    F4.dep_0089DD90(Result);
  end;
end;
end.
