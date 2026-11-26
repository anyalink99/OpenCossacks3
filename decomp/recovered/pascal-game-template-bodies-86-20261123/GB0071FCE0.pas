unit GB0071FCE0;
interface
type
TObj = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: Single;
end;
TObjArr = array of TObj;
TSingleArr = array of Single;
TX = class(TObject)
  Pad0: array[0..$8C-5] of Byte;
  F8C: array of TObjArr;
  Pad1: array[0..$9C-$90-1] of Byte;
  F9C: array of TSingleArr;
  FA0: array of TSingleArr;
  procedure dep_0071E200(I, J: Integer; var A, B: Integer);
  function dep_007281BC: Single;
  procedure sub_0071FCE0(W, H: Integer);
end;
function dep_004A6D10(A, B: Integer): Integer;
implementation
procedure TX.dep_0071E200(I, J: Integer; var A, B: Integer); begin end;
function TX.dep_007281BC: Single; begin Result := 0; end;
function dep_004A6D10(A, B: Integer): Integer; begin Result := 0; end;
procedure TX.sub_0071FCE0(W, H: Integer);
var A, B, NJ, NI, I, J: Integer;
begin
  NI := dep_004A6D10(High(F9C), W);
  NJ := dep_004A6D10(High(F9C[0]), H);
  for I := 0 to NI - 1 do
    for J := 0 to NJ - 1 do begin
      dep_0071E200(I, J, A, B);
      F9C[I][J] := (dep_007281BC - 0.5) * F8C[A][B].F24;
      FA0[I][J] := (dep_007281BC - 0.5) * F8C[A][B].F24;
    end;
end;
end.
