unit GB0057208C;
{$G+}
interface
uses GC0057208C;
type
TOb = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: Integer;
end;
TV0057208C = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: TOb;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  F28: array[0..$2F8-$28-1] of Byte;
  F2F8: TRec32;
  F318: TRec16;
  procedure dep_005721CC;
  function sub_0057208C(P: Integer): Boolean;
end;
implementation
procedure TV0057208C.dep_005721CC; begin end;
function TV0057208C.sub_0057208C(P: Integer): Boolean;
begin
  dep_005721CC;
  F10 := P;
  if dep_009037C0(@F10, @F28, 0, 0, dep_00903818) = 0 then
  begin
    F2F8 := dep_0090380C(@F28, -1)^;
    F318 := dep_00903810(@F28, -1)^;
    if F2F8.B = 1 then
      F14 := $1101
    else
      F14 := $1103;
    F1C := dep_009037E4(@F28, -1) * F2F8.B * 2;
    FC.FC := F2F8.B;
    FC.F8 := F2F8.C;
    FC.F10 := 16;
    Result := True;
  end
  else
  begin
    Result := False;
    dep_009037BC(@F28);
    F10 := 0;
  end;
end;
end.
