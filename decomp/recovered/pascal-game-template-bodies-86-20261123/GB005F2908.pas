unit GB005F2908;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TN = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TVec4;
  procedure dep_00890CD0(const V: TVec4);
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Single;
  F10: TN;
  procedure sub_005F2908(const P: TVec4; D: Double);
end;
function dep_004A2888(const A, B: TVec4; S, T: Single): TVec4;
implementation
procedure TN.dep_00890CD0(const V: TVec4); begin end;
function dep_004A2888(const A, B: TVec4; S, T: Single): TVec4; begin end;
procedure TX.sub_005F2908(const P: TVec4; D: Double);

begin
  if FC <> 0 then begin
    F10.dep_00890CD0(dep_004A2888(F10.F1C, P, 1, D / FC));
  end;
end;
end.
