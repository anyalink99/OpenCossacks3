unit GB007F3254;
interface
type
TLst = class(TObject)
  Pad0: array[0..$C-5] of Byte; FC: Integer;
  procedure dep_004C4B00;
  function dep_004C49A8(I: Integer): Pointer;
  procedure dep_007ED8A8;
  procedure dep_007ED114;
end;
TSub = class(TObject) end;
TAnim = class(TObject)
  Pad0: array[0..$24-5] of Byte; F24: TLst; Pad1: array[0..$34-$28-1] of Byte; F34: Byte;
  procedure dep_007ED714(const S: string);
  procedure dep_007ED704(I: Integer);
end;
TSpr = class(TObject)
  Pad0: array[0..$A0-5] of Byte; FA0: TLst; Pad1: array[0..$BA-$A4-1] of Byte; FBA: Byte;
  procedure dep_007EF89C(I: Integer);
end;
TFXB = class(TObject)
  procedure V00; virtual;
  procedure V01; virtual;
  procedure V02; virtual;
  procedure V03; virtual;
  procedure V04; virtual;
  procedure V05; virtual;
  procedure V06; virtual;
  procedure V07; virtual;
  procedure V08; virtual;
  procedure V09; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  procedure V17(const Name: string; Value: string); virtual;
end;
TOSWBAnimatedSpriteFX = class(TFXB)
  Pad0: array[0..$14-5] of Byte; F14: TSpr; Pad1: array[0..$20-$18-1] of Byte; F20, F24, F28, F2C: string;
  Pad2: array[0..$38-$30-1] of Byte; F38: string;
  function dep_007F16C8(const S: string; var A, B: string): Integer;
  procedure V17(const Name: string; Value: string); override;
end;
var dep_008FA5F0: array[0..1] of string; dep_008FA5F8: array[0..5] of string;
function dep_0040BE30(const A, B: string): Boolean;
function dep_00895358(const A: array of string; const S: string; D: Integer): Integer;
implementation
procedure TLst.dep_004C4B00; begin end;
function TLst.dep_004C49A8(I: Integer): Pointer; begin Result := nil; end;
procedure TLst.dep_007ED8A8; begin end;
procedure TLst.dep_007ED114; begin end;
procedure TAnim.dep_007ED714(const S: string); begin end;
procedure TAnim.dep_007ED704(I: Integer); begin end;
procedure TSpr.dep_007EF89C(I: Integer); begin end;
procedure TFXB.V00; begin end;
procedure TFXB.V01; begin end;
procedure TFXB.V02; begin end;
procedure TFXB.V03; begin end;
procedure TFXB.V04; begin end;
procedure TFXB.V05; begin end;
procedure TFXB.V06; begin end;
procedure TFXB.V07; begin end;
procedure TFXB.V08; begin end;
procedure TFXB.V09; begin end;
procedure TFXB.V10; begin end;
procedure TFXB.V11; begin end;
procedure TFXB.V12; begin end;
procedure TFXB.V13; begin end;
procedure TFXB.V14; begin end;
procedure TFXB.V15; begin end;
procedure TFXB.V16; begin end;
procedure TFXB.V17(const Name: string; Value: string); begin end;
function TOSWBAnimatedSpriteFX.dep_007F16C8(const S: string; var A, B: string): Integer; begin Result := 0; end;
function dep_0040BE30(const A, B: string): Boolean; begin Result := False; end;
function dep_00895358(const A: array of string; const S: string; D: Integer): Integer; begin Result := 0; end;
procedure TOSWBAnimatedSpriteFX.V17(const Name: string; Value: string);
var Prop, Rest: string; I: Integer; It: TAnim; Sub: TSub;
begin
  if dep_0040BE30(Name, 'AnimationMode') then F14.dep_007EF89C(dep_00895358(dep_008FA5F8, Value, F14.FBA))
  else if dep_0040BE30(Name, 'OnFrameState') then F24 := Value
  else if dep_0040BE30(Name, 'OnEndFrameState') then F28 := Value
  else if dep_0040BE30(Name, 'OnStartFrameState') then F2C := Value
  else if dep_0040BE30(Name, 'OnEndTimeState') then F20 := Value
  else if dep_0040BE30(Name, 'AnimationsAdd') then F14.FA0.dep_007ED8A8
  else if dep_0040BE30(Name, 'AnimationsClear') then F14.FA0.dep_004C4B00
  else if dep_0040BE30(Name, 'AnimNameOnly') then F38 := Value
  else begin
    I := dep_007F16C8(Name, Prop, Rest);
    if (I >= 0) and (I < F14.FA0.FC) then begin
      It := F14.FA0.dep_004C49A8(I);
      if dep_0040BE30(Prop, 'LibMaterialName') then It.dep_007ED714(Value)
      else if dep_0040BE30(Prop, 'AnimationsDimensions') then It.dep_007ED704(dep_00895358(dep_008FA5F0, Value, It.F34))
      else if dep_0040BE30(Prop, 'AnimationsDelete') then It.Free
      else if dep_0040BE30(Prop, 'AnimationsFramesAdd') then It.F24.dep_007ED114
      else if dep_0040BE30(Prop, 'AnimationsFramesClear') then It.F24.dep_004C4B00
      else begin
        I := dep_007F16C8(Rest, Prop, Rest);
        if (I >= 0) and (I < It.F24.FC) then begin
          Sub := It.F24.dep_004C49A8(I);
          if dep_0040BE30(Prop, 'AnimationsFramesDelete') then Sub.Free;
        end;
      end;
    end;
  end;
end;
end.
