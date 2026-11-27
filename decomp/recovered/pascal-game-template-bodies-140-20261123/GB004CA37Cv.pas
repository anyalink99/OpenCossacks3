unit GB004CA37Cv;
interface
type
TR = record A, B, C, D: Integer; end;
TY = class(TObject) procedure dep_004CA4D8(const V: TR; var T: TR); end;
TZ = class(TObject) procedure dep_00890CD0(const V: TR); end;
TX = class(TObject)
  Pad: array[4..$47] of Byte;
  F48: TZ;
  F4C: TZ;
  Pad2: array[$50..$57] of Byte;
  F58: TY;
  procedure sub_004CA37C(const V: TR);
end;
implementation
procedure TY.dep_004CA4D8(const V: TR; var T: TR); begin end;
procedure TZ.dep_00890CD0(const V: TR); begin end;
procedure TX.sub_004CA37C(const V: TR);
var T: TR; L: TY; DP: Pointer; S: TX;
begin
  L := F58;
  repeat
  DP := @V;
  S := Self;
  if L <> nil then begin
    L.dep_004CA4D8(V, T);
    F48.dep_00890CD0(T);
  end else
    F48.dep_00890CD0(V);
  until True;
end;
end.
