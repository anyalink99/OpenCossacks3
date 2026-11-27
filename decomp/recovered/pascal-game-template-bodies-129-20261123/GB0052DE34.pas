unit GB0052DE34;
interface
type
TOb = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Byte;
  Pad1: array[0..$14-$11-1] of Byte;
  F14: Integer;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  function V5(A: Integer): Boolean; virtual;
end;
TR12 = record Ofs: Integer; Z: Integer; Obj: TOb; end;
TA12 = array[0..100000] of TR12;
PA12 = ^TA12;
TR16 = record Ofs: Integer; Kind: Byte; Size: Byte; Z: Word; Target: TOb; Val: Integer; end;
TA16 = array[0..100000] of TR16;
PA16 = ^TA16;
TX = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: PA16;
  F20: Integer;
  F24: PA12;
  F28: Integer;
  procedure dep_0052DFE4(A: Integer);
  function sub_0052DE34: Boolean;
end;
function dep_00517EC0(B: Byte): Integer;
implementation
procedure TOb.V0; begin end; procedure TOb.V1; begin end; procedure TOb.V2; begin end; procedure TOb.V3; begin end; procedure TOb.V4; begin end;
function TOb.V5(A: Integer): Boolean; begin Result := False; end;
procedure TX.dep_0052DFE4(A: Integer); begin end;
function dep_00517EC0(B: Byte): Integer; begin Result := 0; end;
function TX.sub_0052DE34: Boolean;
var I: Integer; O: TOb; D: Integer;
begin
  Result := False;
  dep_0052DFE4(F18);
  for I := F28 - 1 downto 0 do
    with F24^[I] do
      if not Obj.V5(Ofs + Self.F10) then Exit;
  for I := F20 - 1 downto 0 do
    with F1C^[I] do
    begin
      case Kind of
        2..3:
          begin
            if dep_00517EC0(Size) + Ofs > Self.F18 then Exit;
            O := Target;
            if O = nil then Exit;
            if (O.F10 and 2) = 0 then Exit;
            if Kind = 2 then
              D := O.F14 - (Self.F10 + Ofs) - dep_00517EC0(Size)
            else
              D := O.F14;
            if Size >= 1 then PByte(Self.F10 + Ofs)^ := PByte(Integer(@D) + 0)^;
            if Size >= 2 then PByte(Self.F10 + Ofs + 1)^ := PByte(Integer(@D) + 1)^;
            if Size >= 3 then
            begin
              PByte(Self.F10 + Ofs + 2)^ := PByte(Integer(@D) + 2)^;
              PByte(Self.F10 + Ofs + 3)^ := PByte(Integer(@D) + 3)^;
            end;
            Continue;
          end;
      end;
      if Kind in [1] then
          begin
            if Ofs + dep_00517EC0(Size) > Self.F18 then Exit;
            D := Val - (Self.F10 + Ofs) - dep_00517EC0(Size);
            if Size >= 1 then PByte(Self.F10 + Ofs)^ := PByte(Integer(@D) + 0)^;
            if Size >= 2 then PByte(Self.F10 + Ofs + 1)^ := PByte(Integer(@D) + 1)^;
            if Size >= 3 then
            begin
              PByte(Self.F10 + Ofs + 2)^ := PByte(Integer(@D) + 2)^;
              PByte(Self.F10 + Ofs + 3)^ := PByte(Integer(@D) + 3)^;
            end;
          end;
    end;
  Result := True;
end;
end.
