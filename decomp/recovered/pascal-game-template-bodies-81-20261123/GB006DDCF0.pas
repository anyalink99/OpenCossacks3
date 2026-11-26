unit GB006DDCF0;
interface
type
TL = class(TObject)
  Pad: array[0..$C-4-1] of Byte;
  FC: Integer;
  function dep_004C4BF0(P: Pointer): Integer;
  function dep_004CC8BC(I: Integer): Integer;
end;
TX = class(TObject)
  function dep_004CC40C: Boolean;
  function dep_004CC3E4: TL;
end;
function dep_006D890C(A: Integer): TX;
function sub_006DDCF0(A: Integer; P: Pointer): Integer; stdcall;
implementation
function TL.dep_004C4BF0(P: Pointer): Integer; begin Result := 0; end;
function TL.dep_004CC8BC(I: Integer): Integer; begin Result := 0; end;
function TX.dep_004CC40C: Boolean; begin Result := False; end;
function TX.dep_004CC3E4: TL; begin Result := nil; end;
function dep_006D890C(A: Integer): TX; begin Result := nil; end;
function sub_006DDCF0(A: Integer; P: Pointer): Integer; stdcall;
var X: TX; I, R: Integer;
begin
  X := X; X := X; X := X;
  I := 0;
  X := dep_006D890C(A);
  if (X <> nil) and X.dep_004CC40C then
  begin
    I := X.dep_004CC3E4.dep_004C4BF0(P);
    if (I >= 0) and (I < X.dep_004CC3E4.FC) then
      R := X.dep_004CC3E4.dep_004CC8BC(I)
    else
      R := 0;
    I := R;
  end;
  Result := I;
end;
end.
