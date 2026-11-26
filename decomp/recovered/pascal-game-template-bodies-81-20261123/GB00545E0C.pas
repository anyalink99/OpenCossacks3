unit GB00545E0C;
interface
type
TD00545BD8 = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: Integer;
  F2C: Integer;
  constructor dep_00545BD8(A, B: Integer);
  procedure dep_00545B88(S: Single);
  procedure dep_00545BB0(S: Single);
end;
TD00545BD8C = class of TD00545BD8;
TL = class(TObject)
  function dep_0089DD90(P: TObject): Integer;
end;
TX = class(TObject)
  F4: TL;
  function dep_00545D64(A, B: Integer; P1, P2: Single): TD00545BD8;
  function sub_00545E0C(A, B: Integer; P1, P2: Single; P3, P4: Integer): TD00545BD8;
end;
var dep_00545980: TD00545BD8C;
implementation
constructor TD00545BD8.dep_00545BD8(A, B: Integer); begin end;
procedure TD00545BD8.dep_00545B88(S: Single); begin end;
procedure TD00545BD8.dep_00545BB0(S: Single); begin end;
function TL.dep_0089DD90(P: TObject): Integer; begin Result := 0; end;
function TX.dep_00545D64(A, B: Integer; P1, P2: Single): TD00545BD8; begin Result := nil; end;
function TX.sub_00545E0C(A, B: Integer; P1, P2: Single; P3, P4: Integer): TD00545BD8;
begin
  Result := dep_00545D64(A, B, P1, P2);
  if Result = nil then begin
    Result := dep_00545980.dep_00545BD8(A, B);
    Result.dep_00545B88(P1);
    Result.dep_00545BB0(P2);
    Result.F28 := P4;
    Result.F2C := P3;
    F4.dep_0089DD90(Result);
  end;
end;
end.
