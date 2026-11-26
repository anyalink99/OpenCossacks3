unit GB005532AC;
{$G+}
interface
uses GC005532AC;
type
PMat = ^TVec3;
PQ = ^TQ;
{$A1}
TF = class(TObject)
  Pad0: array[0..$10-$4-1] of Byte;
  F10: PMat;
  F14: PMat;
  F18: PQ;
  Pad1: array[0..$20-$1C-1] of Byte;
  F20: Byte;
  function dep_004F8010: Integer;
  procedure dep_004F7FD4;
end;
TXBaseActor = class(TObject)
  Pad0: array[0..$144-$4-1] of Byte;
  F144: TF;
  Pad1: array[0..$150-$148-1] of Byte;
  F150: Integer;
  function GetIdentityTLFFrame: Integer;
end;
{$A8}
procedure dep_004A9C10(var M: TVec3; const S: TVec3);
procedure dep_004AA958(var M: TQ; const S: TQ);
implementation
function TF.dep_004F8010: Integer; begin Result := 0; end;
procedure TF.dep_004F7FD4; begin end;
procedure dep_004A9C10(var M: TVec3; const S: TVec3); begin end;
procedure dep_004AA958(var M: TQ; const S: TQ); begin end;
function TXBaseActor.GetIdentityTLFFrame: Integer;
begin
  if (F144.dep_004F8010 > 0) and (F150 = -1) then
  begin
    F150 := F144.dep_004F8010;
    case F144.F20 of
      0:
        begin
          dep_004A9C10(F144.F10^, dep_008F4A98);
          dep_004A9C10(F144.F14^, dep_008F4A98);
        end;
      1:
        begin
          dep_004A9C10(F144.F10^, dep_008F4A98);
          dep_004AA958(F144.F18^, dep_008F4BC4);
        end;
    end;
    F144.dep_004F7FD4;
  end;
  Result := F150;
end;
end.
