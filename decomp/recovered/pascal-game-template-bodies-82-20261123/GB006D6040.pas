unit GB006D6040;
interface
type
TR = class(TObject)
end;
TL = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_004C4C38(A: Integer; C: TClass): Integer;
  function dep_004CCCA0(I: Integer): TR;
end;
TP = class(TObject)
  function dep_004CC458: Boolean;
  function dep_004CC430: TL;
end;
TX = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Integer;
  function sub_006D6040(P: TP): TR;
end;
var
  dep_006C8930: TClass;
implementation
function TL.dep_004C4C38(A: Integer; C: TClass): Integer; begin Result := 0; end;
function TL.dep_004CCCA0(I: Integer): TR; begin Result := nil; end;
function TP.dep_004CC458: Boolean; begin Result := False; end;
function TP.dep_004CC430: TL; begin Result := nil; end;
function TX.sub_006D6040(P: TP): TR;
var I: Integer;
begin
  if (P <> nil) and P.dep_004CC458 then begin
    I := P.dep_004CC430.dep_004C4C38(F10, dep_006C8930);
    if (I >= 0) and (I < P.dep_004CC430.FC) then
      Result := P.dep_004CC430.dep_004CCCA0(I)
    else
      Result := nil;
  end else
    Result := nil;
end;
end.
