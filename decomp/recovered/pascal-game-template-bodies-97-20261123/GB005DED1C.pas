unit GB005DED1C;
interface
type TP = class(TObject)
  function dep_004C3618: Boolean;
  function dep_004C32FC(W: Word; B: Boolean): TObject;
end;
TF = class(TObject)
  procedure dep_005DEC00(T: TObject);
end;
TX = class(TObject)
  F4: TF;
  procedure dep_005DED10;
  procedure dep_005DEDB4;
  procedure sub_005DED1C(P: TP);
end;
implementation
function TP.dep_004C3618: Boolean; begin Result := False; end;
function TP.dep_004C32FC(W: Word; B: Boolean): TObject; begin Result := nil; end;
procedure TF.dep_005DEC00(T: TObject); begin end;
procedure TX.dep_005DED10; begin end;
procedure TX.dep_005DEDB4; begin end;
procedure TX.sub_005DED1C(P: TP);
var T: TObject;
begin
  T := nil;
  dep_005DED10;
  if P.dep_004C3618 then begin
    try
      T := P.dep_004C32FC($20, False);
      F4.dep_005DEC00(T);
    finally
      T.Free;
    end;
  end;
  dep_005DEDB4;
end;
end.
