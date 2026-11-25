unit GB005F2C64;
{$G+}
interface
uses GC005F2C64;
type
TE = class(TObject)
  function dep_00890D28: TVec3;
end;
TC007AF5E8 = class(TObject)
  Pad0: array[0..$48-$4-1] of Byte;
  F48: TVec3;
  procedure dep_007B39F0;
end;
TC007C3160 = class(TObject)
  Pad0: array[0..$44-$4-1] of Byte;
  F44: TE;
end;
TL = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  function dep_0089DF30(I: Integer): TObject;
end;
procedure sub_005F2C64(L: TL; var V: TVec3);
procedure dep_004A21B4(var R: TVec3; const A: TVec3);
function dep_004A2338(const A, B: TVec3): TVec3;
procedure dep_004A35D4(var V: TVec3; S: Single);
implementation
function TE.dep_00890D28: TVec3; begin end;
procedure TC007AF5E8.dep_007B39F0; begin end;
function TL.dep_0089DF30(I: Integer): TObject; begin Result := nil; end;
procedure dep_004A21B4(var R: TVec3; const A: TVec3); begin end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
procedure dep_004A35D4(var V: TVec3; S: Single); begin end;
procedure sub_005F2C64(L: TL; var V: TVec3);
var I: Integer;
  X: TObject;
begin
  dep_004A21B4(V, dep_008F4A98);
  if L <> nil then
  begin
    for I := 0 to L.FC - 1 do
    begin
      X := L.dep_0089DF30(I);
      if X is TC007AF5E8 then
      begin
        TC007AF5E8(X).dep_007B39F0;
        V := dep_004A2338(TC007AF5E8(X).F48, V);
      end
      else if X is TC007C3160 then
        V := dep_004A2338(TC007C3160(X).F44.dep_00890D28, V);
    end;
    if L.FC > 0 then
      dep_004A35D4(V, 1 / L.FC);
  end;
end;
end.
