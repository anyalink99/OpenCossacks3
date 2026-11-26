unit GB007A5B38;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
T44 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Single;
  F20: Single;
  F24: Single;
  procedure dep_00890D34(A: Integer; B: Single);
end;
TB4 = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: T44;
end;
TV007A5B38 = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: T44;
  Pad1: array[0..107] of Byte;
  FB4: TB4;
  Pad2: array[0..91] of Byte;
  F114: Boolean;
  Pad3: array[0..179] of Byte;
  F1C9: Boolean;
  F1CA: Boolean;
  F1CB: Boolean;
  function dep_007AF50C(A, B: Single): Single;
  function dep_004CA428: TVec4;
  procedure dep_004CA444(var V: TVec4);
  procedure M;
end;
implementation
procedure T44.dep_00890D34(A: Integer; B: Single); begin end;
function TV007A5B38.dep_007AF50C(A, B: Single): Single; begin Result := 0; end;
function TV007A5B38.dep_004CA428: TVec4; begin end;
procedure TV007A5B38.dep_004CA444(var V: TVec4); begin end;
procedure TV007A5B38.M;
var V: Single; R2: TVec4;
begin
  if not F1C9 and not F1CA and not F1CB and not F114 then
  begin
    V := dep_007AF50C(FB4.F44.F1C + F44.F1C, FB4.F44.F24 + F44.F24);
    FB4.F44.dep_00890D34(1, V);
    if dep_004CA428.Y < V + 1 then
    begin
      R2 := dep_004CA428;
      R2.Y := V + 1;
      dep_004CA444(R2);
    end;
  end;
end;
end.
