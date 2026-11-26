unit GB005F2A70;
interface
uses GC005F2A70;
type
PVec3 = ^TVec3;
{$A1}
T38 = class(TObject)
  function dep_00890D28: TVec3;
  procedure dep_00890D00(const V: TVec3);
end;
TC007AF5E8 = class(TObject)
  Pad0: array[0..$38-$4-1] of Byte;
  F38: T38;
  Pad1: array[0..$48-$3C-1] of Byte;
  F48: TVec3;
  procedure dep_007B39F0;
end;
TC007C3160 = class(TObject)
  Pad0: array[0..$44-$4-1] of Byte;
  F44: T38;
  procedure dep_007CA574(const V: TVec3);
end;
TL = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TObject;
end;
{$A8}
procedure dep_004A21B4(var V: TVec3; const S: TVec3);
function dep_004A2338(const A, B: TVec3): TVec3;
function dep_004A2504(const A, B: TVec3): TVec3;
procedure dep_004A35D4(var V: TVec3; F: Single);
procedure sub_005F2A70(L: TL; const P: TVec3);
implementation
function T38.dep_00890D28: TVec3; begin end;
procedure T38.dep_00890D00(const V: TVec3); begin end;
procedure TC007AF5E8.dep_007B39F0; begin end;
procedure TC007C3160.dep_007CA574(const V: TVec3); begin end;
function TL.dep_0089DF30(I: Integer): TObject; begin Result := nil; end;
procedure dep_004A21B4(var V: TVec3; const S: TVec3); begin end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
procedure dep_004A35D4(var V: TVec3; F: Single); begin end;
procedure sub_005F2A70(L: TL; const P: TVec3);
var
  NA, NB: Integer;
  SB, SA: TVec3;
  I: Integer;
  O: TObject;
begin
  if L = nil then Exit;
  if L.FC <= 0 then Exit;
  NA := 0;
  NB := 0;
  dep_004A21B4(SA, dep_008F4A98);
  dep_004A21B4(SB, dep_008F4A98);
  for I := 0 to L.FC - 1 do
  begin
    O := L.dep_0089DF30(I);
    if O is TC007AF5E8 then
    begin
      Inc(NA);
      TC007AF5E8(O).dep_007B39F0;
      SA := dep_004A2338(TC007AF5E8(O).F48, SA);
    end
    else if O is TC007C3160 then
    begin
      Inc(NB);
      SB := dep_004A2338(TC007C3160(O).F44.dep_00890D28, SB);
    end;
  end;
  if NA > 0 then dep_004A35D4(SA, 1 / NA);
  if NB > 0 then dep_004A35D4(SB, 1 / NB);
  for I := 0 to L.FC - 1 do
  begin
    O := L.dep_0089DF30(I);
    if O is TC007AF5E8 then
      TC007AF5E8(O).F38.dep_00890D00(dep_004A2338(P, dep_004A2504(TC007AF5E8(O).F48, SA)))
    else if O is TC007C3160 then
      TC007C3160(O).dep_007CA574(dep_004A2338(P, dep_004A2504(TC007C3160(O).F44.dep_00890D28, SB)));
  end;
end;
end.
