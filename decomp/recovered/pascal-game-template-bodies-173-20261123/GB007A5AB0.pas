unit GB007A5AB0;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TP = class(TObject)
  Pad: array[0..$1C-4-1] of Byte;
  F1C: Single;
  F20: Single;
  F24: Single;
end;
TQ = class(TObject)
  Pad: array[0..$44-4-1] of Byte;
  F44: TP;
end;
TX = class(TObject)
  Pad: array[0..$44-4-1] of Byte;
  F44: TP;
  Pad2: array[0..$B4-$48-1] of Byte;
  FB4: TQ;
  function dep_007AF50C(A, B: Single): Single;
  function dep_004CA428: TVec4;
  procedure dep_004CA444(const V: TVec4);
  procedure sub_007A5AB0;
end;
implementation
function TX.dep_007AF50C(A, B: Single): Single; begin Result := 0; end;
function TX.dep_004CA428: TVec4; begin end;
procedure TX.dep_004CA444(const V: TVec4); begin end;
procedure TX.sub_007A5AB0;
var S: Single; R: TVec4;
begin
  S := dep_007AF50C(FB4.F44.F1C + F44.F1C, FB4.F44.F24 + F44.F24);
  if dep_004CA428.Y < S + 1 then
  begin
    R := dep_004CA428;
    R.Y := S + 1;
    dep_004CA444(R);
  end;
end;
end.
