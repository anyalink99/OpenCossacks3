unit GB00883DE4;
interface
type
TVec3 = record X, Y, Z: Single; end;
T44 = class(TObject)
  procedure dep_0088448C(I: Integer);
  procedure dep_008844CC;
end;
{$A1}
TQ = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: Integer;
  F10: Integer;
  Pad1: array[0..$18-$14-1] of Byte;
  F18: TVec3;
  F24: Single;
  F28: Single;
  Pad2: array[0..$3C-$2C-1] of Byte;
  F3C: Single;
  F40: Single;
  F44: T44;
end;
TX = class(TObject)
  Pad0: array[0..$6C-$4-1] of Byte;
  F6C: Single;
  F70: Single;
  F74: Single;
  F78: Integer;
  F7C: Integer;
  F80: TVec3;
  Pad1: array[0..$CC-$8C-1] of Byte;
  FCC: Single;
  FD0: Single;
  Pad2: array[0..$D8-$D4-1] of Byte;
  FD8: TVec3;
  FE4: Integer;
  FE8: Single;
  FEC: Single;
  procedure sub_00883DE4(P: TQ);
end;
{$A8}
function dep_004A368C(const A: TVec3; S: Single): TVec3;
function dep_004A2338(const A, B: TVec3): TVec3;
implementation
procedure T44.dep_0088448C(I: Integer); begin end;
procedure T44.dep_008844CC; begin end;
function dep_004A368C(const A: TVec3; S: Single): TVec3; begin end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
procedure TX.sub_00883DE4(P: TQ);
begin
  if P <> nil then
  begin
    P.FC := F78;
    P.F10 := F7C;
    P.F18 := dep_004A2338(F80, dep_004A368C(FD8, Random));
    P.F40 := Random * FCC + F6C;
    P.F3C := Random * FD0 + F74;
    P.F24 := Random * FE8;
    P.F28 := Random * FEC;
    P.F44.dep_0088448C(FE4);
    P.F44.dep_008844CC;
  end;
end;
end.
