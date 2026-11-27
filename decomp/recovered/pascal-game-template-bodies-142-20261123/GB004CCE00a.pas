unit GB004CCE00a;
interface
type
TVec3 = record X, Y, Z: Single; end;
TOo = class(TObject)
  function dep_004CA638(const R: TVec3): Single;
end;
TQ = class(TObject)
  F4: Integer;
  F8: TVec3;
  Pad0: array[0..$105-$14-1] of Byte;
  F105: Boolean;
end;
TV = class(TObject)
  procedure dep_004D2958(O: TOo; B: Boolean; S: Single);
end;
TX = class(TObject)
  F4: TOo;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  function sub_004CCE00(V: TV; Q: TQ): Boolean;
end;
implementation
function TOo.dep_004CA638(const R: TVec3): Single; begin Result := 0; end;
procedure TV.dep_004D2958(O: TOo; B: Boolean; S: Single); begin end;
function TX.sub_004CCE00(V: TV; Q: TQ): Boolean;
var O: TOo;
begin
  if (F10 > 0) and not Q.F105 then begin
    V.dep_004D2958(F4, True, F4.dep_004CA638(Q.F8) + 1);
    Result := False;
  end else
    Result := True;
end;
end.
