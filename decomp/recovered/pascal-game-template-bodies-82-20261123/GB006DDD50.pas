unit GB006DDD50;
interface
type
TL = class(TObject)
  Pad: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_004CC8BC(I: Integer): Pointer;
end;
TOb = class(TObject)
  function dep_004CC40C: Boolean;
  function dep_004CC3E4: TL;
end;
function dep_006D890C(A: Integer): TOb;
function sub_006DDD50(A1, A2: Integer): Pointer; stdcall;
implementation
function TL.dep_004CC8BC(I: Integer): Pointer; begin Result := nil; end;
function TOb.dep_004CC40C: Boolean; begin Result := False; end;
function TOb.dep_004CC3E4: TL; begin Result := nil; end;
function dep_006D890C(A: Integer): TOb; begin Result := nil; end;
function sub_006DDD50(A1, A2: Integer): Pointer; stdcall;
var O: TOb; T: Pointer;
begin
  Result := nil;
  O := dep_006D890C(A1);
  if (O <> nil) and O.dep_004CC40C then begin
    if (A2 >= 0) and (A2 < O.dep_004CC3E4.FC) then T := O.dep_004CC3E4.dep_004CC8BC(A2)
    else T := nil;
    Result := T;
  end;
end;
end.
