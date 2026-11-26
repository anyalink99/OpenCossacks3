unit GB007D4D78;
{$G+}
interface
uses GC007D4D78;
type
PVec3 = ^TVec3;
TI = class(TObject)
  F4: TVec3;
end;
TL = class(TObject)
  function dep_0089DF30(I: Integer): TI;
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TL;
  Pad1: array[0..$44-$10-1] of Byte;
  F44: Integer;
  procedure sub_007D4D78(var R: TVec3);
end;
procedure dep_004A2504(const A, B: TVec3; var R: TVec3);
procedure dep_004A328C(var R: TVec3);
implementation
function TL.dep_0089DF30(I: Integer): TI; begin Result := nil; end;
procedure dep_004A2504(const A, B: TVec3; var R: TVec3); begin end;
procedure dep_004A328C(var R: TVec3); begin end;
procedure TX.sub_007D4D78(var R: TVec3);
begin
  if F44 > 0 then begin
    dep_004A2504(FC.dep_0089DF30(F44).F4, FC.dep_0089DF30(F44 - 1).F4, R);
    R.Y := 0;
    dep_004A328C(R);
  end else
    R := dep_008F4A68;
end;
end.
