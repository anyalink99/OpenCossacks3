unit GB006CDFC0;
{$G+}
interface
uses GC006CDFC0;
type
TW2 = class(TObject)
  function dep_00872DBC: Single;
end;
TW1 = class(TObject)
  Pad0: array[0..$74-5] of Byte;
  F74: Single;
  F78: Single;
  F7C: Single;
end;
TV006CDFC0 = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Single;
  F14: Single;
  Pad1: array[0..$2C-$18-1] of Byte;
  F2C: Boolean;
  Pad2: array[0..$34-$2D-1] of Byte;
  F34: TVec;
  F40: TVec;
  F4C: Single;
  F50: Single;
  function dep_006D2B5C: Integer;
  function dep_006CD708: TW1;
  function dep_006CD744: TW1;
  procedure dep_006CD560;
  procedure sub_006CDFC0(var DT: Double);
end;
function dep_00872CE4: TW2;
function dep_004A3858(const A, B: TVec): Boolean;
function dep_004A2338(const A, B: TVec): TVec;
function dep_004A6A20(const A: TVec): TVec;
implementation
function TW2.dep_00872DBC: Single; begin Result := 0; end;
function TV006CDFC0.dep_006D2B5C: Integer; begin Result := 0; end;
function TV006CDFC0.dep_006CD708: TW1; begin Result := nil; end;
function TV006CDFC0.dep_006CD744: TW1; begin Result := nil; end;
procedure TV006CDFC0.dep_006CD560; begin end;
function dep_00872CE4: TW2; begin Result := nil; end;
function dep_004A3858(const A, B: TVec): Boolean; begin Result := False; end;
function dep_004A2338(const A, B: TVec): TVec; begin end;
function dep_004A6A20(const A: TVec): TVec; begin end;
procedure TV006CDFC0.sub_006CDFC0(var DT: Double);
var Ok: Boolean; A, B: TW1;
begin
  if F2C then begin
    if dep_006D2B5C > 0 then begin
      A := dep_006CD708;
      B := dep_006CD744;
      Ok := (dep_006D2B5C > 1) and (A <> nil) and (B <> nil) and (A <> B);
      if F10 < 1 then
        if Ok and (A.F74 > 0) then F10 := F10 + dep_00872CE4.dep_00872DBC * DT / A.F74
        else F10 := 1;
      if F10 >= 1 then begin
        if Ok and (A.F7C > 0) then F14 := F14 + dep_00872CE4.dep_00872DBC * DT / A.F7C
        else F14 := 1;
        if F14 >= 1 then begin
          dep_006CD560;
          F10 := 0;
          F14 := 0;
        end;
      end;
    end;
    if not dep_004A3858(dep_008F4A98, F34) then begin
      if F4C > 0 then F50 := F50 + dep_00872CE4.dep_00872DBC * DT / F4C
      else F50 := 1;
      if F50 >= 1 then begin
        F40 := dep_004A2338(F40, F34);
        F40 := dep_004A6A20(F40);
        F50 := 0;
      end;
    end;
  end;
end;
end.
