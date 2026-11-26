unit GB0088A394;
//sym TX.sub_0088A394
interface
type
TVec3 = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
TP = class(TObject)
  function dep_00890D28: TVec3;
end;
TM = class(TObject)
  procedure dep_004CA538(const V: TVec3; var R: TVec4);
  function dep_004CA428: TVec4;
end;
TX = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TP;
  Pad1: array[0..$31-$20-1] of Byte;
  F31: Byte;
  function dep_004CC5C8: TM;
  procedure sub_0088A394(var R: TVec4);
end;
procedure dep_004A21A0(var R: TVec4; const V: TVec4);
procedure dep_004A23F8(var R: TVec4; const V: TVec3);
implementation
function TP.dep_00890D28: TVec3; begin end;
procedure TM.dep_004CA538(const V: TVec3; var R: TVec4); begin end;
function TM.dep_004CA428: TVec4; begin end;
function TX.dep_004CC5C8: TM; begin Result := nil; end;
procedure dep_004A21A0(var R: TVec4; const V: TVec4); begin end;
procedure dep_004A23F8(var R: TVec4; const V: TVec3); begin end;
procedure TX.sub_0088A394(var R: TVec4);
begin
  if F31 = 1 then
    dep_004CC5C8.dep_004CA538(F1C.dep_00890D28, R)
  else begin
    dep_004A21A0(R, dep_004CC5C8.dep_004CA428);
    dep_004A23F8(R, F1C.dep_00890D28);
  end;
end;
end.
