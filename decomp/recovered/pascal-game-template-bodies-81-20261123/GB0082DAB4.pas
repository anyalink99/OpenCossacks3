unit GB0082DAB4;
//SYM sub_0082DAB4
interface
type
TI = class(TObject) Pad0: array[0..$18-5] of Byte; F18: AnsiString; end;
TP = class(TObject)
  function dep_0082E3DC: Integer;
  function dep_0082E2F4(I: Integer): TI;
end;
function sub_0082DAB4(A: TI; P: TP): Boolean;
implementation
function TP.dep_0082E3DC: Integer; begin Result := 0; end;
function TP.dep_0082E2F4(I: Integer): TI; begin Result := nil; end;
function sub_0082DAB4(A: TI; P: TP): Boolean;
var AA: Pointer absolute A; RA: Boolean absolute Result; I: Integer;
begin
  Result := False;
  if A <> nil then
    for I := 0 to P.dep_0082E3DC - 1 do
      if (P.dep_0082E2F4(I) <> nil) and (P.dep_0082E2F4(I).F18 = A.F18) then begin
        Result := True;
        Exit;
      end;
end;
end.
