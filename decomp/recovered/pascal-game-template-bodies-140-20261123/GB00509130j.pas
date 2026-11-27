unit GB00509130j;
interface
type
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: AnsiString;
  F10: Integer;
  F14: Integer;
end;
function dep_00509114(A: TX): Boolean;
function dep_0040BD8C(const A: AnsiString; B: Integer): Integer;
function sub_00509130(A, B: TX): Integer;
implementation
function dep_00509114(A: TX): Boolean; begin Result := False; end;
function dep_0040BD8C(const A: AnsiString; B: Integer): Integer; begin Result := 0; end;
function sub_00509130(A, B: TX): Integer;
var BA, BB: Boolean;
begin
  B := B;
  BA := dep_00509114(A);
  BB := dep_00509114(B);
  if BA = BB then begin
    Result := dep_0040BD8C(A.FC, Integer(B.FC) * 1);
    if Result = 0 then Result := A.F14 - B.F14;
  end else if BA then Result := -1 else Result := 1;
end;
end.
