unit GB00742010;
interface
type
TQ = class(TObject)
  procedure dep_004CFEDC;
  procedure dep_004CFEE0;
end;
TC0057D4EC = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TObject;
end;
TX = class(TObject)
  F4: Integer;
  procedure dep_00740770(A: TObject);
  procedure M(A: TObject);
end;
function dep_00710070(A: Integer): TQ;
implementation
procedure TQ.dep_004CFEDC; begin end;
procedure TQ.dep_004CFEE0; begin end;
function dep_00710070(A: Integer): TQ; begin Result := nil; end;
procedure TX.dep_00740770(A: TObject); begin end;
procedure TX.M(A: TObject);
var O: TObject;
begin
  dep_00710070(F4).dep_004CFEDC;
  if A is TC0057D4EC then begin
    O := TC0057D4EC(A).FC;
    if O <> nil then dep_00740770(O);
  end;
  dep_00710070(F4).dep_004CFEE0;
end;
end.
