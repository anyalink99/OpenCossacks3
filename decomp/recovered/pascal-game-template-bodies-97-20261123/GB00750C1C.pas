unit GB00750C1C;
interface
type TP = class(TObject)
  function dep_004C3618: Boolean;
  function dep_004C32FC(W: Word; B: Boolean): TObject;
end;
TX = class(TObject)
  procedure dep_00750C70(O: TObject; B: Boolean);
  procedure sub_00750C1C(P: TP);
end;
implementation
function TP.dep_004C3618: Boolean; begin Result := False; end;
function TP.dep_004C32FC(W: Word; B: Boolean): TObject; begin Result := nil; end;
procedure TX.dep_00750C70(O: TObject; B: Boolean); begin end;
procedure TX.sub_00750C1C(P: TP);
var T: TObject;
begin
  if P.dep_004C3618 then begin
    T := P.dep_004C32FC($20, False);
    try
      dep_00750C70(T, True);
    finally
    end;
  end;
end;
end.
