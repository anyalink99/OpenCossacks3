unit GB0073F868;
interface
type
TVec3 = record X, Y, Z: Single; end;
TA = class(TObject)
  procedure dep_00890D00(const V: TVec3);
  function dep_00890D28: TVec3;
end;
TOb = class(TObject)
  Pad0: array[0..$B0-4-1] of Byte;
  FB0: TA;
  FB4: TA;
  Pad1: array[0..$F8-$B8-1] of Byte;
  FF8: TA;
  FFC: TA;
end;
TF8 = class(TObject)
  function dep_005F2C64: TVec3;
end;
TF0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TF8;
end;
TX = class(TObject)
  Pad0: array[0..$78-4-1] of Byte;
  F78: TVec3;
  F84: TVec3;
  Pad1: array[0..$F0-$90-1] of Byte;
  FF0: TF0;
  function dep_00740724: TOb;
  procedure sub_0073F868;
end;
implementation
procedure TA.dep_00890D00(const V: TVec3); begin end;
function TA.dep_00890D28: TVec3; begin end;
function TF8.dep_005F2C64: TVec3; begin end;
function TX.dep_00740724: TOb; begin end;
procedure TX.sub_0073F868;
begin
  if dep_00740724 <> nil then
  begin
    dep_00740724.FB0.dep_00890D00(F78);
    dep_00740724.FB4.dep_00890D00(F84);
    dep_00740724.FF8.dep_00890D00(FF0.F8.dep_005F2C64);
    dep_00740724.FFC.dep_00890D00(dep_00740724.FB0.dep_00890D28);
  end;
end;
end.
