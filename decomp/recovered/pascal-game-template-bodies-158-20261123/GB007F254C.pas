unit GB007F254C;
interface
type
TFr = class
  procedure dep_007ED094(V: Integer);
  procedure dep_007ED0A4(V: Integer);
  procedure dep_007ED0B4(V: Integer);
  procedure dep_007ED0C4(V: Integer);
end;
TMg = class
  procedure dep_007ED19C(V: Integer);
  procedure dep_007ED1AC(V: Integer);
  procedure dep_007ED1BC(V: Integer);
  procedure dep_007ED1CC(V: Integer);
end;
TFL = class
  Pad4: Integer; Pad8: Integer; FC: Integer;
  function dep_004C49A8(I: Integer): TFr;
end;
TE = class
  Pad: array[0..$10-5] of Byte;
  F10: Integer;
  F14: Integer;
  Pad18: array[0..$24-$18-1] of Byte;
  F24: TFL;
  Pad28: array[0..$38-$28-1] of Byte;
  F38: TMg;
  F3C: Integer;
  F40: Integer;
  procedure dep_007ED7B0(V: Integer);
  procedure dep_007ED6C8(V: Integer);
  procedure dep_007ED6E4(V: Integer);
  procedure dep_007ED6F4(V: Integer);
end;
TLst = class
  Pad4: Integer; Pad8: Integer; FC: Integer;
  function dep_004C49A8(I: Integer): TE;
end;
TF = class
  PadA0: array[0..$A0-5] of Byte;
  FA0: TLst;
  Pad1: array[0..$179-$A4-1] of Byte;
  F179: Boolean;
  F17A: Boolean;
  Pad2: array[0..$1BC-$17B-1] of Byte;
  F1BC: Boolean;
  Pad3: array[0..$1D0-$1BD-1] of Byte;
  F1D0: Integer;
  function dep_007EF9DC: TE;
  procedure dep_007EF780(V: Integer);
  procedure dep_007EF830(V: Integer);
  procedure dep_007EF91C(V: Integer);
  procedure dep_007EF930(V: Single);
end;
TX007F254C = class
  Pad: array[0..$14-5] of Byte;
  F14: TF;
  Pad2: array[0..$3C-$18-1] of Byte;
  F3C: Integer;
  F40: Integer;
  F44: Integer;
  function dep_007F16C8(const N: AnsiString; var A, B: AnsiString): Integer;
  procedure sub_007F254C(const Name: AnsiString; V: Integer);
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
implementation
procedure TFr.dep_007ED094(V: Integer); begin end;
procedure TFr.dep_007ED0A4(V: Integer); begin end;
procedure TFr.dep_007ED0B4(V: Integer); begin end;
procedure TFr.dep_007ED0C4(V: Integer); begin end;
procedure TMg.dep_007ED19C(V: Integer); begin end;
procedure TMg.dep_007ED1AC(V: Integer); begin end;
procedure TMg.dep_007ED1BC(V: Integer); begin end;
procedure TMg.dep_007ED1CC(V: Integer); begin end;
function TFL.dep_004C49A8(I: Integer): TFr; begin Result := nil; end;
procedure TE.dep_007ED7B0(V: Integer); begin end;
procedure TE.dep_007ED6C8(V: Integer); begin end;
procedure TE.dep_007ED6E4(V: Integer); begin end;
procedure TE.dep_007ED6F4(V: Integer); begin end;
function TLst.dep_004C49A8(I: Integer): TE; begin Result := nil; end;
function TF.dep_007EF9DC: TE; begin Result := nil; end;
procedure TF.dep_007EF780(V: Integer); begin end;
procedure TF.dep_007EF830(V: Integer); begin end;
procedure TF.dep_007EF91C(V: Integer); begin end;
procedure TF.dep_007EF930(V: Single); begin end;
function TX007F254C.dep_007F16C8(const N: AnsiString; var A, B: AnsiString): Integer; begin Result := 0; end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
procedure TX007F254C.sub_007F254C(const Name: AnsiString; V: Integer);
var I: Integer; S1, S2: AnsiString; E: TE; F: TFr;
begin
  while False and (@I = nil) do ;
  if dep_0040BE30(Name, 'Interval') then begin
    if F14.dep_007EF9DC <> nil then F14.dep_007EF9DC.dep_007ED7B0(V)
    else F14.dep_007EF780(V);
  end
  else if dep_0040BE30(Name, 'AnimationIndex') then F14.dep_007EF830(V)
  else if dep_0040BE30(Name, 'PixelRatio') then F14.dep_007EF91C(V)
  else if dep_0040BE30(Name, 'Rotation') then F14.dep_007EF930(V)
  else if dep_0040BE30(Name, 'AnimIndOnly') then F3C := V
  else if dep_0040BE30(Name, 'AnimStartFrame') then F40 := V
  else if dep_0040BE30(Name, 'AnimEndFrame') then F44 := V
  else if dep_0040BE30(Name, 'AxisAlignedX') then F14.F179 := Boolean(V)
  else if dep_0040BE30(Name, 'AxisAlignedY') then F14.F17A := Boolean(V)
  else if dep_0040BE30(Name, 'AxisAlignedToCamDir') then F14.F1BC := Boolean(V)
  else if dep_0040BE30(Name, 'AxisAlignedToCamEul') then F14.F1D0 := V
  else begin
    I := dep_007F16C8(Name, S1, S2);
    if (I >= 0) and (I < F14.FA0.FC) then begin
      E := F14.FA0.dep_004C49A8(I);
      if dep_0040BE30(S1, 'AnimationsCurrentFrame') then E.dep_007ED6C8(V)
      else if dep_0040BE30(S1, 'AnimationsStartFrame') then E.F10 := V
      else if dep_0040BE30(S1, 'AnimationsEndFrame') then E.F14 := V
      else if dep_0040BE30(S1, 'AnimationsFrameWidth') then E.dep_007ED6E4(V)
      else if dep_0040BE30(S1, 'AnimationsFrameHeight') then E.dep_007ED6F4(V)
      else if dep_0040BE30(S1, 'AnimationsInterval') then E.dep_007ED7B0(V)
      else if dep_0040BE30(S1, 'AnimationsMarginsLeft') then E.F38.dep_007ED19C(V)
      else if dep_0040BE30(S1, 'AnimationsMarginsTop') then E.F38.dep_007ED1AC(V)
      else if dep_0040BE30(S1, 'AnimationsMarginsRight') then E.F38.dep_007ED1BC(V)
      else if dep_0040BE30(S1, 'AnimationsMarginsBottom') then E.F38.dep_007ED1CC(V)
      else if dep_0040BE30(S1, 'AnimationsImageWidth') then E.F3C := V
      else if dep_0040BE30(S1, 'AnimationsImageHeight') then E.F40 := V
      else begin
        I := dep_007F16C8(S2, S1, S2);
        if (I >= 0) and (I < E.F24.FC) then begin
          F := E.F24.dep_004C49A8(I);
          if dep_0040BE30(S1, 'AnimationsFramesOffsetX') then F.dep_007ED094(V)
          else if dep_0040BE30(S1, 'AnimationsFramesOffsetY') then F.dep_007ED0A4(V)
          else if dep_0040BE30(S1, 'AnimationsFramesWidth') then F.dep_007ED0B4(V)
          else if dep_0040BE30(S1, 'AnimationsFramesHeight') then F.dep_007ED0C4(V);
        end;
      end;
    end;
  end;
end;
end.
