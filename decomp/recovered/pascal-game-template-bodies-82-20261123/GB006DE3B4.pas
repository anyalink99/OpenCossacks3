unit GB006DE3B4;
interface
type
TL = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  function dep_004CCCA0(I: Integer): TObject;
end;
TOb = class(TObject)
  function dep_004CC458: Boolean;
  function dep_004CC430: TL;
end;
function dep_006D890C(A: Integer): TOb;
function sub_006DE3B4(A: Integer; I: Integer): TObject; stdcall;
implementation
function TL.dep_004CCCA0(I: Integer): TObject; begin Result := nil; end;
function TOb.dep_004CC458: Boolean; begin Result := False; end;
function TOb.dep_004CC430: TL; begin Result := nil; end;
function dep_006D890C(A: Integer): TOb; begin Result := nil; end;
function sub_006DE3B4(A: Integer; I: Integer): TObject; stdcall;
var O: TOb; T: TObject;
begin
  Result := nil;
  O := dep_006D890C(A);
  if (O <> nil) and O.dep_004CC458 then begin
    if (I >= 0) and (I < O.dep_004CC430.FC) then
      T := O.dep_004CC430.dep_004CCCA0(I)
    else
      T := nil;
    Result := T;
  end;
end;
end.
