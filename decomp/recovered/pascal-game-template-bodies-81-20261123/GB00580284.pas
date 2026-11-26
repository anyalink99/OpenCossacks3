unit GB00580284;
{$G+}
interface
uses GC00580284;
type
TP = class(TObject)
  procedure dep_0089667C(var V: TR16; const N: AnsiString; K: Integer);
end;
TT = class(TObject)
  procedure dep_004E9A90(const V: TR16);
end;
TX = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TT;
  F1C: TT;
  function sub_00580284(P: TP): Boolean;
end;
implementation
procedure TP.dep_0089667C(var V: TR16; const N: AnsiString; K: Integer); begin end;
procedure TT.dep_004E9A90(const V: TR16); begin end;
function TX.sub_00580284(P: TP): Boolean;
var V: TR16;
begin
  Result := False;
  if P <> nil then begin
    V := dep_008F4AF4;
    P.dep_0089667C(V, 'fromcolor', 4);
    F18.dep_004E9A90(V);
    V := dep_008F4AF4;
    P.dep_0089667C(V, 'tocolor', 4);
    F1C.dep_004E9A90(V);
    Result := True;
  end;
end;
end.
