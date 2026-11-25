unit GB007D2678;
{$G+}
interface
uses GC007D2678;
type
TW44 = class(TObject)
  function dep_00890D28: TVec3;
end;
TW8 = class(TObject)
  Pad0: array[0..$3F] of Byte;
  F44: TW44;
  function dep_007CC45C: TVec3;
end;
TV007D2678 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW8;
  Pad1: array[0..$6B] of Byte;
  F78: TW8;
  Pad2: array[0..3] of Byte;
  F80: TVec3;
  F8C: TVec3;
  function sub_007D2678(Mode: Byte): Boolean;
end;
function dep_004A2520(const A, B: TVec3): TVec3;
function dep_0050FD4C(const A, B: TVec3): Boolean;
function dep_004A2A60(const A, B: TVec3): TVec3;
implementation
function dep_004A2520(const A, B: TVec3): TVec3;
begin end;
function dep_0050FD4C(const A, B: TVec3): Boolean;
begin Result := False; end;
function dep_004A2A60(const A, B: TVec3): TVec3;
begin end;
function TW44.dep_00890D28: TVec3;
begin end;
function TW8.dep_007CC45C: TVec3;
begin end;
function TV007D2678.sub_007D2678(Mode: Byte): Boolean;
var V0, V1: TVec3; O: TW8;
begin
  V0 := F8.dep_007CC45C;
  case Mode of
    1: begin
      O := F78;
      if O <> nil then begin
        V0 := dep_004A2520(O.F44.dep_00890D28, F8.F44.dep_00890D28);
        V0.Y := 0;
      end;
    end;
    2: begin
      V0 := dep_004A2520(F8C, F8.F44.dep_00890D28);
      V0.Y := 0;
    end;
    3: begin
      V0 := F80;
      V0.Y := 0;
    end;
  end;
  V1 := F8.dep_007CC45C;
  if dep_0050FD4C(V0, dep_008F4A98) then V0 := V1;
  Result := dep_004A2A60(V0, V1).Y < 0;
end;
end.
