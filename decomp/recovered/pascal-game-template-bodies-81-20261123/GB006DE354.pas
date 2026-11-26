unit GB006DE354;
//SYM sub_006DE354
interface
type
TL = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_004C4BF0(B: Integer): Integer;
  function dep_004CCCA0(I: Integer): Integer;
end;
TY = class(TObject)
  function dep_004CC458: Boolean;
  function dep_004CC430: TL;
end;
function dep_006D890C(A: Integer): TY;
function sub_006DE354(A, B: Integer): Integer; stdcall;
implementation
function TL.dep_004C4BF0(B: Integer): Integer; begin Result := 0; end;
function TL.dep_004CCCA0(I: Integer): Integer; begin Result := 0; end;
function TY.dep_004CC458: Boolean; begin Result := False; end;
function TY.dep_004CC430: TL; begin Result := nil; end;
function dep_006D890C(A: Integer): TY; begin Result := nil; end;
function sub_006DE354(A, B: Integer): Integer; stdcall;
var X: TY; P: Integer;
begin
  Result := 0;
  X := dep_006D890C(A);
  if (X <> nil) and X.dep_004CC458 then begin
    Result := X.dep_004CC430.dep_004C4BF0(B);
    if (Result >= 0) and (Result < X.dep_004CC430.FC) then
      P := X.dep_004CC430.dep_004CCCA0(Result)
    else
      P := 0;
    Result := P;
  end;
end;
end.
