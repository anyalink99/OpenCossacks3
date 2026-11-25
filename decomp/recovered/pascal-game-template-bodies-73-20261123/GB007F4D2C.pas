unit GB007F4D2C;
interface
type
TL = class;
TItem = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: TL;
  F28: AnsiString;
  Pad1: array[0..$34-$2C-1] of Byte;
  F34: Byte;
end;
TL = class(TObject)
  F4, F8, FC: Integer;
  function dep_004C49A8(I: Integer): TItem;
  procedure dep_004C4B00;
  procedure dep_007ED114;
  function dep_007ED8A8: TObject;
end;
TOwn = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: TL;
  Pad1: array[0..$BA-$A4-1] of Byte;
  FBA: Byte;
end;
TV = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: TOwn;
  Pad1: array[0..7] of Byte;
  F20, F24, F28, F2C: AnsiString;
  Pad2: array[0..7] of Byte;
  F38: AnsiString;
  function dep_007F16C8(const Name: AnsiString; var S1, S2: AnsiString): Integer;
  function sub_007F4D2C(const Name: AnsiString): AnsiString;
end;
var
  dep_008FA5F0: array[0..1] of AnsiString;
  dep_008FA5F8: array[0..1] of AnsiString;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
implementation
procedure TL.dep_007ED114; begin end;
function TL.dep_004C49A8(I: Integer): TItem; begin Result := nil; end;
procedure TL.dep_004C4B00; begin end;
function TL.dep_007ED8A8: TObject; begin Result := nil; end;
function TV.dep_007F16C8(const Name: AnsiString; var S1, S2: AnsiString): Integer; begin Result := 0; end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
function TV.sub_007F4D2C(const Name: AnsiString): AnsiString;
var I: Integer; S1, S2: AnsiString; O: TItem;
begin
  Result := '';
  if dep_0040BE30(Name, 'AnimationMode') then Result := dep_008FA5F8[F14.FBA]
  else if dep_0040BE30(Name, 'OnFrameState') then Result := F24
  else if dep_0040BE30(Name, 'OnEndFrameState') then Result := F28
  else if dep_0040BE30(Name, 'OnStartFrameState') then Result := F2C
  else if dep_0040BE30(Name, 'OnEndTimeState') then Result := F20
  else if dep_0040BE30(Name, 'AnimationsAdd') then F14.FA0.dep_007ED8A8
  else if dep_0040BE30(Name, 'AnimationsClear') then F14.FA0.dep_004C4B00
  else if dep_0040BE30(Name, 'AnimNameOnly') then Result := F38
  else begin
    I := dep_007F16C8(Name, S1, S2);
    if (I >= 0) and (I < F14.FA0.FC) then begin
      O := F14.FA0.dep_004C49A8(I);
      if dep_0040BE30(S1, 'LibMaterialName') then Result := O.F28
      else if dep_0040BE30(S1, 'AnimationsDimensions') then Result := dep_008FA5F0[O.F34]
      else if dep_0040BE30(S1, 'AnimationsDelete') then O.Free
      else if dep_0040BE30(S1, 'AnimationsFramesAdd') then O.F24.dep_007ED114
      else if dep_0040BE30(S1, 'AnimationsFramesClear') then O.F24.dep_004C4B00
      else begin
        I := dep_007F16C8(S2, S1, S2);
        if (I >= 0) and (I < O.F24.FC) then begin
          Self := TV(O.F24.dep_004C49A8(I));
          if dep_0040BE30(S1, 'AnimationsFramesDelete') then Free;
        end;
      end;
    end;
  end;
end;
end.
