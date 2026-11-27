unit GB007F3FF8;
interface
type
TL = class
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_004C49A8(I: Integer): Pointer;
end;
TSub = class
  Pad0: array[0..$C-5] of Byte;
  FC: Integer; F10: Integer; F14: Integer; F18: Integer;
end;
TQ = class
  F4: Integer; F8: Integer; FC: Integer; F10: Integer; F14: Integer;
end;
TItem = class
  Pad0: array[0..$C-5] of Byte;
  FC: Integer; F10: Integer; F14: Integer; F18: Integer; F1C: Integer; F20: Integer; F24: TL;
  Pad1: array[0..$38-$28-1] of Byte;
  F38: TQ; F3C: Integer; F40: Integer;
end;
TCur = class
  Pad0: array[0..$20-5] of Byte;
  F20: Integer;
end;
TF14 = class
  Pad0: array[0..$A0-5] of Byte;
  FA0: TL; Pad1: Integer; FA8: Integer; FAC: Integer; FB0: Integer; FB4: Single;
  Pad2: array[0..$179-$B8-1] of Byte;
  F179: Byte; F17A: Byte;
  Pad3: array[0..$1BC-$17B-1] of Byte;
  F1BC: Byte;
  Pad4: array[0..$1D0-$1BD-1] of Byte;
  F1D0: Integer;
  function dep_007EF9DC: TCur;
end;
TX007F3FF8 = class
  Pad0: array[0..$14-5] of Byte;
  F14: TF14;
  Pad1: array[0..$3C-$18-1] of Byte;
  F3C: Integer; F40: Integer; F44: Integer;
  function dep_007F16C8(const Name: string; var A, B: string): Integer;
  function sub_007F3FF8(const Name: string): Integer;
end;
function dep_0040BE30(const S1, S2: string): Boolean;
function dep_004A6A5C(X: Single): Integer;
implementation
function dep_0040BE30(const S1, S2: string): Boolean; begin Result := False; end;
function dep_004A6A5C(X: Single): Integer; begin Result := 0; end;
function TL.dep_004C49A8(I: Integer): Pointer; begin Result := nil; end;
function TF14.dep_007EF9DC: TCur; begin Result := nil; end;
function TX007F3FF8.dep_007F16C8(const Name: string; var A, B: string): Integer; begin Result := 0; end;
function TX007F3FF8.sub_007F3FF8(const Name: string): Integer;
var I: Integer; S1, S2: string; It: TItem; Sb: TSub;
begin
  Result := 0;
  if dep_0040BE30(Name, 'Interval') then begin
    if F14.dep_007EF9DC <> nil then Result := F14.dep_007EF9DC.F20
    else Result := F14.FAC;
  end
  else if dep_0040BE30(Name, 'AnimationIndex') then Result := F14.FA8
  else if dep_0040BE30(Name, 'PixelRatio') then Result := F14.FB0
  else if dep_0040BE30(Name, 'Rotation') then Result := dep_004A6A5C(F14.FB4)
  else if dep_0040BE30(Name, 'AnimationsCount') then Result := F14.FA0.FC
  else if dep_0040BE30(Name, 'AnimIndOnly') then Result := F3C
  else if dep_0040BE30(Name, 'AnimStartFrame') then Result := F40
  else if dep_0040BE30(Name, 'AnimEndFrame') then Result := F44
  else if dep_0040BE30(Name, 'AxisAlignedX') then Result := F14.F179
  else if dep_0040BE30(Name, 'AxisAlignedY') then Result := F14.F17A
  else if dep_0040BE30(Name, 'AxisAlignedToCamDir') then Result := F14.F1BC
  else if dep_0040BE30(Name, 'AxisAlignedToCamEul') then Result := F14.F1D0
  else begin
    I := dep_007F16C8(Name, S1, S2);
    if (I >= 0) and (I < F14.FA0.FC) then begin
      It := TItem(F14.FA0.dep_004C49A8(I));
      if dep_0040BE30(S1, 'AnimationsCurrentFrame') then Result := It.FC
      else if dep_0040BE30(S1, 'AnimationsStartFrame') then Result := It.F10
      else if dep_0040BE30(S1, 'AnimationsEndFrame') then Result := It.F14
      else if dep_0040BE30(S1, 'AnimationsFrameWidth') then Result := It.F18
      else if dep_0040BE30(S1, 'AnimationsFrameHeight') then Result := It.F1C
      else if dep_0040BE30(S1, 'AnimationsInterval') then Result := It.F20
      else if dep_0040BE30(S1, 'AnimationsMarginsLeft') then Result := It.F38.F8
      else if dep_0040BE30(S1, 'AnimationsMarginsTop') then Result := It.F38.FC
      else if dep_0040BE30(S1, 'AnimationsMarginsRight') then Result := It.F38.F10
      else if dep_0040BE30(S1, 'AnimationsMarginsBottom') then Result := It.F38.F14
      else if dep_0040BE30(S1, 'AnimationsImageWidth') then Result := It.F3C
      else if dep_0040BE30(S1, 'AnimationsImageHeight') then Result := It.F40
      else if dep_0040BE30(S1, 'AnimationsFramesCount') then Result := It.F24.FC
      else begin
        I := dep_007F16C8(S2, S1, S2);
        if (I >= 0) and (I < It.F24.FC) then begin
          Sb := TSub(It.F24.dep_004C49A8(I));
          if dep_0040BE30(S1, 'AnimationsFramesOffsetX') then Result := Sb.FC
          else if dep_0040BE30(S1, 'AnimationsFramesOffsetY') then Result := Sb.F10
          else if dep_0040BE30(S1, 'AnimationsFramesWidth') then Result := Sb.F14
          else if dep_0040BE30(S1, 'AnimationsFramesHeight') then Result := Sb.F18;
        end;
      end;
    end;
  end;
end;
end.
