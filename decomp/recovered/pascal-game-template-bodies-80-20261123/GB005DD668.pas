//5DD668 147 XCollisionTags.sub_005DD668 TX.sub_005DD668
unit GB005DD668;
interface
type
TN = class(TObject)
  procedure dep_00895F10(var V: Single; const N: AnsiString);
  procedure dep_00895E58(var V: Integer; const N: AnsiString);
end;
TD008986C0 = class(TObject)
  constructor dep_008986C0;
  procedure dep_0089917C(P: TObject);
  function dep_0089909C: Integer;
  function dep_008990A4(I: Integer): TN;
end;
TD008986C0C = class of TD008986C0;
TQ = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: Single;
  F10: Single;
  F14: Integer;
end;
TX = class(TObject)
  function dep_005DD4FC: TQ;
  procedure sub_005DD668(P: TObject);
end;
var dep_00894E68: TD008986C0C;
implementation
procedure TN.dep_00895F10(var V: Single; const N: AnsiString); begin end;
procedure TN.dep_00895E58(var V: Integer; const N: AnsiString); begin end;
constructor TD008986C0.dep_008986C0; begin end;
procedure TD008986C0.dep_0089917C(P: TObject); begin end;
function TD008986C0.dep_0089909C: Integer; begin Result := 0; end;
function TD008986C0.dep_008990A4(I: Integer): TN; begin Result := nil; end;
function TX.dep_005DD4FC: TQ; begin Result := nil; end;
procedure TX.sub_005DD668(P: TObject);
var L: TD008986C0; I: Integer; N: TN; Q: TQ;
begin
  L := dep_00894E68.dep_008986C0;
  L.dep_0089917C(P);
  for I := 0 to L.dep_0089909C - 1 do
  begin
    Q := dep_005DD4FC;
    N := L.dep_008990A4(I);
    N.dep_00895F10(Q.FC, 'StartAngle');
    N.dep_00895F10(Q.F10, 'EndAngle');
    N.dep_00895E58(Q.F14, 'Tag');
  end;
  L.Free;
end;
end.
