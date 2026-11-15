unit LifeFrames;
interface
uses Classes, SysUtils;
type
 TLifeFeature = (lf0, lf1, lf2, lf3, lf4, lf5, lf6, lf7, lf8, lf9, lf10, lf11, lf12, lf13, lf14, lf15);
 TLifeFeatures = set of TLifeFeature;
 TLifeOption = (lo0,lo1,lo2,lo3,lo4,lo5,lo6,lo7);
 TLifeOptions = set of TLifeOption;
 TWriterAccess = class(TWriter);
 TReaderAccess = class(TReader);
 TVector3 = array[0..2] of Single;
 TVector4 = array[0..3] of Single;
 PVector3 = ^TVector3;
 PVector4 = ^TVector4;
 TLifeCallbacks = array of TNotifyEvent;
 TLifeFrameView = class
 public
  Vector04, Vector14, Vector24, Vector34: TVector4;
  Scalar44: Single;
  Integer48: Integer;
  Vector4C, Vector58: TVector3;
  Vector64: TVector4;
  Scalar74, Scalar78, Scalar7C: Single;
  procedure AssignFrame(Source: TLifeFrameView);
  procedure SaveFrame(Writer: TWriterAccess);
  procedure LoadFrame(Reader: TReaderAccess);
 end;
 TFrameArray = array[0..65535] of TLifeFrameView;
 PFrameArray = ^TFrameArray;
 TFrameListView = class
 public
  Reserved04: Integer;
  Items: PFrameArray;
  Count: Integer;
  function Delete(Index: Integer): TLifeFrameView;
  procedure RemoveOwnedFrame(Index: Integer);
 end;
 TGameIdentityView = class
 public
  Reserved04: array[4..159] of Byte;
  IsPrototype: Boolean;
  ReservedA1: array[161..371] of Byte;
  IdentityIndex: Integer;
  function IdentityName: string;
  function IdentityBaseName: string;
  function IdentityRoot: TGameIdentityView;
 end;
 TEffectBaseView = class
 public
  Reserved04: array[4..15] of Byte;
  procedure SaveState(Writer: TWriterAccess);
  procedure SetProgress(Value: Single);
 end;
 TLifeEffectView = class(TEffectBaseView)
 public
  FrameProgress, HoldProgress: Single;
  Frames: TFrameListView;
  Features: TLifeFeatures;
  Options: TLifeOptions;
  Reserved1F: Byte;
  Mode20: Integer;
  Kind24, Kind25: Byte;
  Reserved26: Word;
  CurrentIndex: Integer;
  Active, Looping, PingPong, Reverse: Boolean;
  Flag30, Flag31: Boolean;
  Reserved32: Word;
  StepVector, CurrentVector: TVector3;
  StepInterval, StepProgress: Single;
  StartAction, EndAction: string;
  StopAtEnd, RemoveEffect, RemoveOwner, HideOwner: Boolean;
  FrameAction: string;
  Target: TGameIdentityView;
  Reserved68: array[104..311] of Byte;
  Callbacks: TLifeCallbacks;
  Reserved13C: Integer;
  Enabled: Boolean;
  Reserved141: array[321..323] of Byte;
  procedure SaveState(Writer: TWriterAccess);
  procedure SetEnabled(Value: Boolean);
  procedure AddCallback(Callback: TNotifyEvent);
  procedure RemoveCallback(Callback: TNotifyEvent);
  procedure NotifyCallbacks;
  function InterpolatedScalar: Single;
  function EffectName: string;
  function EffectDescription: string;
  procedure Finish;
  procedure RemoveFrame(Index: Integer);

  function HasFeatures0: Boolean;
  procedure SetFeatures0(Value: Boolean);
  function HasFeatures1: Boolean;
  procedure SetFeatures1(Value: Boolean);
  function HasFeatures2: Boolean;
  procedure SetFeatures2(Value: Boolean);
  function HasFeatures3: Boolean;
  procedure SetFeatures3(Value: Boolean);
  function HasFeatures4: Boolean;
  procedure SetFeatures4(Value: Boolean);
  function HasFeatures5: Boolean;
  procedure SetFeatures5(Value: Boolean);
  function HasFeatures6: Boolean;
  procedure SetFeatures6(Value: Boolean);
  function HasFeatures7: Boolean;
  procedure SetFeatures7(Value: Boolean);
  function HasFeatures8: Boolean;
  procedure SetFeatures8(Value: Boolean);
  function HasFeatures11: Boolean;
  procedure SetFeatures11(Value: Boolean);
  function HasFeatures12: Boolean;
  procedure SetFeatures12(Value: Boolean);
  function HasFeatures13: Boolean;
  procedure SetFeatures13(Value: Boolean);
  function HasFeatures9: Boolean;
  procedure SetFeatures9(Value: Boolean);
  function HasFeatures10: Boolean;
  procedure SetFeatures10(Value: Boolean);
  function HasFeatures14: Boolean;
  procedure SetFeatures14(Value: Boolean);
  function HasOptions0: Boolean;
  procedure SetOptions0(Value: Boolean);
  function HasOptions1: Boolean;
  procedure SetOptions1(Value: Boolean);
  function FrameCount: Integer;
  function NextIndex: Integer;
  function CurrentFrame: TLifeFrameView;
  function NextFrame: TLifeFrameView;
  function StartVector64: TVector4;
  function EndVector64: TVector4;
  function StartVector04: TVector4;
  function EndVector04: TVector4;
  function StartVector14: TVector4;
  function EndVector14: TVector4;
  function StartVector24: TVector4;
  function EndVector24: TVector4;
  function StartVector34: TVector4;
  function EndVector34: TVector4;
  function StartScalar44: Single;
  function EndScalar44: Single;
  function StartInteger48: Integer;
  function EndInteger48: Integer;
  function StartVector4C: TVector3;
  function EndVector4C: TVector3;
  function StartVector58: TVector3;
  function EndVector58: TVector3;
 end;
 TRenderFlag = (rf0,rf1,rf2,rf3,rf4,rf5,rf6,rf7,rf8,rf9,rf10,rf11,rf12,rf13,rf14,rf15,rf16,rf17,rf18,rf19,rf20,rf21,rf22,rf23,rf24,rf25,rf26,rf27,rf28,rf29,rf30,rf31);
 TRenderStateView = class
  Reserved04: array[4..139] of Byte;
  Flags: set of TRenderFlag;
  Reserved90: array[144..275] of Byte;
  Visible: Boolean;
  Reserved115: array[277..295] of Byte;
  AlphaFunc: Byte;
  Reserved129: array[297..299] of Byte;
  AlphaRef: Single;
  Reserved130: Byte; BlendSource: Byte; Reserved132: Byte; BlendDest: Byte;
  Reserved134: array[308..335] of Byte;
  MaterialFace, MaterialParameter: Integer;
  procedure SetVisible(Value: Boolean);
  procedure EnableFlag(Flag: TRenderFlag);
  procedure DisableFlag(Flag: TRenderFlag);
  procedure SetFlag(Flag: TRenderFlag; Value: Boolean);
  procedure SetBlend(Source, Dest: Byte);
  procedure SetAlphaFunc(const Func: Byte; const Ref: Single);
  function GetAlpha(Face: Integer): Single;
  procedure SetAlpha(const Face: Integer; const Value: Single);
  procedure SetMaterial(Face, Parameter: Integer);

 end;
 TRenderContextView = class
  Reserved04: array[4..99] of Byte;
  State: TRenderStateView;
  Reserved68: array[104..257] of Byte;
  SkipEffects, SkipBlend: Boolean;
 end;
 TFrameSourceView = class
  Reserved04: array[4..179] of Byte;
  FrameNumber: Integer;
  ReservedB8: Integer;
  AnimationIndex: Integer;
  ReservedC0: array[192..239] of Byte;
  TrackIndex: Integer;
  function AnimationName: string;
  function GetPosition: Single;
 end;
 TRenderOwnerView = class
  Reserved04: array[4..163] of Byte;
  FrameSource: TFrameSourceView;
  function FirstFrame: Integer;
  function LastFrame: Integer;
 end;
 TRenderEffectView = class(TEffectBaseView)
  Reserved10: array[16..39] of Byte;
  FirstEnabled, SecondEnabled: Boolean; Reserved2A: Word;
  FirstStart, FirstEnd, FirstValue, FirstValueEnd: Single;
  SecondStart, SecondEnd, SecondValue, SecondValueEnd: Single;
  RequireDefaultAnimation: Boolean;
  Reserved4D: array[77..79] of Byte;
  RequiredAnimation: string;
  RequiredTrack, MinimumFrame, MaximumFrame: Integer;
  DesiredVisible, DesiredBlend, DesiredAlpha, DesiredColor, DesiredLighting, UseProgress: Boolean;
  Reserved66: Word; DesiredColorVector: TVector4;
  OldVisible: ByteBool; OldBlend, OldLighting, OldFlag0: Boolean;
  OldBlendSource, OldBlendDest, OldAlphaFunc, Reserved7F: Byte;
  OldAlphaRef: Single; OldColorFlag: Boolean;
  Reserved85: array[133..135] of Byte;
  OldMaterialParameter, OldMaterialFace: Integer;
  SavedColor: TVector4; OldFrontAlpha, OldBackAlpha: Single;
  AppliedVisibility, AppliedLighting, AppliedBlend, AppliedAlpha, AppliedColor: Boolean;
  function GetOwner: TRenderOwnerView;
  procedure SetUseProgress(Value: Boolean);
  function EffectName: string;
  function EffectDescription: string;
  function ComputeAlpha: Single;
  function TargetSupported: Boolean;
  procedure BeginRender(Sender: TObject; Context: TRenderContextView);
  procedure ApplyVisibility(Context: TRenderContextView);
  procedure ApplyLighting(Context: TRenderContextView);
  procedure ApplyBlend(Context: TRenderContextView);
  procedure ApplyAlpha(Context: TRenderContextView);
  procedure ApplyColor(Context: TRenderContextView);
  procedure ApplyAll(Context: TRenderContextView);
  procedure RestoreVisibility(Context: TRenderContextView);
  procedure RestoreLighting(Context: TRenderContextView);
  procedure RestoreColor(Context: TRenderContextView);
 end;
type TZBufferEffectView = class(TEffectBaseView)
 function EffectName: string;
end;
var WhiteVector: PVector4; ZeroVector: PVector3;
function ClampInteger(Value, Minimum, Maximum: Integer): Integer;
implementation
function TLifeEffectView.EffectDescription: string; begin Result := 'Life Color'; end;
function TZBufferEffectView.EffectName: string; begin Result := 'ZBufferEffect'; end;

procedure TRenderEffectView.SetUseProgress(Value: Boolean);
begin if Value <> UseProgress then begin UseProgress := Value; if not UseProgress then SetProgress(1); end; end;
function TRenderEffectView.EffectName: string; begin Result := 'AlphaFadeAnimationEffect'; end;
function TRenderEffectView.EffectDescription: string; begin Result := 'alpha fade animation using frame as lerp factor'; end;
function TLifeEffectView.EffectName: string; begin Result := 'LifeColorEffect'; end;


procedure glGetFloatv(Name: Integer; Values: PVector4); stdcall; external 'opengl32.dll' name 'glGetFloatv';
procedure glColor4fv(Values: PVector4); stdcall; external 'opengl32.dll' name 'glColor4fv';
procedure BaseBeginRender(Effect: TRenderEffectView; Sender: TObject; Context: TRenderContextView); begin end;
procedure BaseEndRender(Effect: TRenderEffectView; Sender: TObject; Context: TRenderContextView); begin end;
function TFrameListView.Delete(Index: Integer): TLifeFrameView; begin Result := nil; end;
procedure TFrameListView.RemoveOwnedFrame(Index: Integer); begin end;
function TFrameSourceView.AnimationName: string; begin Result := ''; end;
function TRenderOwnerView.FirstFrame: Integer; begin Result := 0; end;
function TRenderOwnerView.LastFrame: Integer; begin Result := 0; end;
function TRenderEffectView.TargetSupported: Boolean;
var Owner: TRenderOwnerView;
begin
 Owner := GetOwner;
 Result := (Owner.LastFrame > Owner.FirstFrame) and
  (not RequireDefaultAnimation or (Owner.FrameSource.AnimationIndex = -1)) and
  ((RequiredAnimation = '') or SameText(Owner.FrameSource.AnimationName,RequiredAnimation)) and
  ((RequiredTrack = -1) or (RequiredTrack = Owner.FrameSource.TrackIndex)) and
  ((MinimumFrame = -1) or (Owner.FrameSource.FrameNumber >= MinimumFrame)) and
  ((MaximumFrame = -1) or (Owner.FrameSource.FrameNumber <= MaximumFrame));
end;
procedure TLifeEffectView.Finish;
begin if Enabled then SetProgress(1); NotifyCallbacks; end;
procedure TLifeEffectView.RemoveFrame(Index: Integer);
begin if (Index >= 0) and (Index < Frames.Count) then Frames.RemoveOwnedFrame(Index); end;
procedure TRenderEffectView.BeginRender(Sender: TObject; Context: TRenderContextView);
begin BaseBeginRender(Self,Sender,Context); ApplyAll(Context); end;
procedure SetStateAlpha(State: TRenderStateView; Face: Integer; Value: Single); begin end;
procedure SetStateAlphaFunc(State: TRenderStateView; Func: Byte; Ref: Single); begin end;
function Lerp(A, B, T: Single): Single; begin Result := A + (B-A)*T; end;
procedure TRenderStateView.SetVisible(Value: Boolean); begin end;
procedure TRenderStateView.EnableFlag(Flag: TRenderFlag); begin end;
procedure TRenderStateView.DisableFlag(Flag: TRenderFlag); begin end;
procedure TRenderStateView.SetFlag(Flag: TRenderFlag; Value: Boolean); begin end;
procedure TRenderStateView.SetBlend(Source, Dest: Byte); begin end;
procedure TRenderStateView.SetAlphaFunc(const Func: Byte; const Ref: Single); begin end;
function TRenderStateView.GetAlpha(Face: Integer): Single; begin Result := 0; end;
procedure TRenderStateView.SetAlpha(const Face: Integer; const Value: Single); begin end;
procedure TRenderStateView.SetMaterial(Face, Parameter: Integer); begin end;
function TFrameSourceView.GetPosition: Single; begin Result := 0; end;
function TRenderEffectView.GetOwner: TRenderOwnerView; begin Result := nil; end;
function TLifeEffectView.InterpolatedScalar: Single;
begin Result := Lerp(StartScalar44,EndScalar44,FrameProgress); end;
function TRenderEffectView.ComputeAlpha: Single;
var Owner: TRenderOwnerView; Position: Single;
begin
 Owner := GetOwner;
 if TargetSupported then begin
  Position := Owner.FrameSource.GetPosition;
  if FirstEnabled and (FirstEnd > FirstStart) and (Position >= FirstStart) and (Position <= FirstEnd) then
   Result := Lerp(FirstValue, FirstValueEnd, (Position-FirstStart)/(FirstEnd-FirstStart))
  else if SecondEnabled and (SecondEnd > SecondStart) and (Position >= SecondStart) and (Position <= SecondEnd) then
   Result := Lerp(SecondValue, SecondValueEnd, (Position-SecondStart)/(SecondEnd-SecondStart))
  else Result := -1;
 end else Result := -1;
end;
procedure TRenderEffectView.ApplyVisibility(Context: TRenderContextView);
begin
 if not AppliedVisibility then begin
 OldVisible := Context.State.Visible;
 if OldVisible <> DesiredVisible then begin Context.State.SetVisible(DesiredVisible); AppliedVisibility := True; end;
end;
end;
procedure TRenderEffectView.ApplyLighting(Context: TRenderContextView);
begin
 if not AppliedLighting and DesiredLighting then begin
 OldLighting := rf4 in Context.State.Flags;
 if not OldLighting then begin Context.State.EnableFlag(rf4); AppliedLighting := True; end;
end;
end;
procedure TRenderEffectView.ApplyBlend(Context: TRenderContextView);
begin
 if not AppliedBlend and DesiredBlend and not Context.SkipBlend then begin
 OldBlend := rf2 in Context.State.Flags;
 if not OldBlend then begin
  OldFlag0 := rf0 in Context.State.Flags;
  OldBlendSource := Context.State.BlendSource; OldBlendDest := Context.State.BlendDest;
  OldAlphaFunc := Context.State.AlphaFunc; OldAlphaRef := Context.State.AlphaRef;
  with Context.State do EnableFlag(rf2); with Context.State do DisableFlag(rf0);
  with Context.State do SetBlend(6,7); AppliedBlend := True;
 end;
end;
end;
procedure TRenderEffectView.ApplyAlpha(Context: TRenderContextView);
var Alpha: Single;
begin
 if not AppliedAlpha and DesiredAlpha then begin
 Alpha := ComputeAlpha;
 if Alpha >= 0 then begin
  OldFrontAlpha := Context.State.GetAlpha($404); OldBackAlpha := Context.State.GetAlpha($405);
  Context.State.SetAlpha($404,Alpha); Context.State.SetAlpha($405,Alpha);
  if UseProgress then SetProgress(Alpha); AppliedAlpha := True;
 end else if UseProgress then SetProgress(1);
end;
end;
procedure TRenderEffectView.ApplyColor(Context: TRenderContextView);
var Alpha: Single; Color: TVector4;
begin
 if DesiredColor then begin
 OldColorFlag := rf3 in Context.State.Flags;
 OldMaterialFace := Context.State.MaterialFace; OldMaterialParameter := Context.State.MaterialParameter;
 glGetFloatv($B00,@SavedColor);
 with Context.State do EnableFlag(rf3); with Context.State do SetMaterial($408,$1602);
 Alpha := ComputeAlpha;
 if Alpha >= 0 then begin
  if UseProgress then SetProgress(Alpha);
  Color := DesiredColorVector; Color[3] := Alpha; glColor4fv(@Color);
 end else if UseProgress then SetProgress(1);
 AppliedColor := True;
end;
end;
procedure TRenderEffectView.ApplyAll(Context: TRenderContextView);
begin
 if not Context.SkipEffects then begin
 ApplyVisibility(Context); ApplyLighting(Context); ApplyBlend(Context); ApplyAlpha(Context); ApplyColor(Context);
end;
end;
procedure TRenderEffectView.RestoreVisibility(Context: TRenderContextView);
begin
 if AppliedVisibility then begin
 if OldVisible <> DesiredVisible then Context.State.SetVisible(OldVisible);
 AppliedVisibility := False;
end;
end;
procedure TRenderEffectView.RestoreLighting(Context: TRenderContextView);
begin
 if AppliedLighting then begin with Context.State do SetFlag(rf4,OldLighting); AppliedLighting := False; end;
end;
procedure TRenderEffectView.RestoreColor(Context: TRenderContextView);
begin
 if AppliedColor then begin
 glColor4fv(@SavedColor); with Context.State do SetMaterial(OldMaterialFace,OldMaterialParameter);
 with Context.State do SetFlag(rf3,OldColorFlag); AppliedColor := False;
end;
end;
function ClampInteger(Value, Minimum, Maximum: Integer): Integer;
begin if Value < Minimum then Result := Minimum else if Value > Maximum then Result := Maximum else Result := Value; end;
function TLifeEffectView.FrameCount: Integer;
begin Result := Frames.Count; end;
procedure TLifeFrameView.AssignFrame(Source: TLifeFrameView);
begin
 if Source <> nil then begin
  Vector04 := Source.Vector04; Vector14 := Source.Vector14;
  Vector24 := Source.Vector24; Vector34 := Source.Vector34;
  Scalar44 := Source.Scalar44; Integer48 := Source.Integer48;
  Vector4C := Source.Vector4C; Vector58 := Source.Vector58;
  Vector64 := Source.Vector64;
  Scalar74 := Source.Scalar74; Scalar78 := Source.Scalar78; Scalar7C := Source.Scalar7C;
 end;
end;
function TLifeEffectView.NextIndex: Integer;
begin
 if FrameCount = 1 then Result := 0
 else if FrameCount > 1 then begin
  if Reverse then Result := CurrentIndex-1 else Result := CurrentIndex+1;
  Result := ClampInteger(Result,0,FrameCount-1);
 end else Result := -1;
end;
function TLifeEffectView.CurrentFrame: TLifeFrameView;
var Index: Integer;
begin
 Index := ClampInteger(CurrentIndex,0,FrameCount-1);
 if (Index >= 0) and (Index < FrameCount) then Result := Frames.Items^[Index]
 else Result := nil;
end;
function TLifeEffectView.NextFrame: TLifeFrameView;
var Index: Integer;
begin
 Index := NextIndex;
 if (Index >= 0) and (Index < FrameCount) then Result := Frames.Items^[Index]
 else Result := nil;
end;
function TLifeEffectView.StartVector64: TVector4;
var A, B: TLifeFrameView;
begin
 A := CurrentFrame; B := NextFrame;
 if A <> nil then Result := A.Vector64
 else if B <> nil then Result := B.Vector64
 else Result := WhiteVector^;
end;
function TLifeEffectView.EndVector64: TVector4;
var A, B: TLifeFrameView;
begin
 A := CurrentFrame; B := NextFrame;
 if B <> nil then Result := B.Vector64
 else if A <> nil then Result := A.Vector64
 else Result := WhiteVector^;
end;
function TLifeEffectView.StartVector04: TVector4;
var A, B: TLifeFrameView;
begin
 A := CurrentFrame; B := NextFrame;
 if A <> nil then Result := A.Vector04
 else if B <> nil then Result := B.Vector04
 else Result := WhiteVector^;
end;
function TLifeEffectView.EndVector04: TVector4;
var A, B: TLifeFrameView;
begin
 A := CurrentFrame; B := NextFrame;
 if B <> nil then Result := B.Vector04
 else if A <> nil then Result := A.Vector04
 else Result := WhiteVector^;
end;
function TLifeEffectView.StartVector14: TVector4;
var A, B: TLifeFrameView;
begin
 A := CurrentFrame; B := NextFrame;
 if A <> nil then Result := A.Vector14
 else if B <> nil then Result := B.Vector14
 else Result := WhiteVector^;
end;
function TLifeEffectView.EndVector14: TVector4;
var A, B: TLifeFrameView;
begin
 A := CurrentFrame; B := NextFrame;
 if B <> nil then Result := B.Vector14
 else if A <> nil then Result := A.Vector14
 else Result := WhiteVector^;
end;
function TLifeEffectView.StartVector24: TVector4;
var A, B: TLifeFrameView;
begin
 A := CurrentFrame; B := NextFrame;
 if A <> nil then Result := A.Vector24
 else if B <> nil then Result := B.Vector24
 else Result := WhiteVector^;
end;
function TLifeEffectView.EndVector24: TVector4;
var A, B: TLifeFrameView;
begin
 A := CurrentFrame; B := NextFrame;
 if B <> nil then Result := B.Vector24
 else if A <> nil then Result := A.Vector24
 else Result := WhiteVector^;
end;
function TLifeEffectView.StartVector34: TVector4;
var A, B: TLifeFrameView;
begin
 A := CurrentFrame; B := NextFrame;
 if A <> nil then Result := A.Vector34
 else if B <> nil then Result := B.Vector34
 else Result := WhiteVector^;
end;
function TLifeEffectView.EndVector34: TVector4;
var A, B: TLifeFrameView;
begin
 A := CurrentFrame; B := NextFrame;
 if B <> nil then Result := B.Vector34
 else if A <> nil then Result := A.Vector34
 else Result := WhiteVector^;
end;
function TLifeEffectView.StartScalar44: Single;
var A, B: TLifeFrameView;
begin
 A := CurrentFrame; B := NextFrame;
 if A <> nil then Result := A.Scalar44
 else if B <> nil then Result := B.Scalar44
 else Result := 1;
end;
function TLifeEffectView.EndScalar44: Single;
var A, B: TLifeFrameView;
begin
 A := CurrentFrame; B := NextFrame;
 if B <> nil then Result := B.Scalar44
 else if A <> nil then Result := A.Scalar44
 else Result := 1;
end;
function TLifeEffectView.StartInteger48: Integer;
var A, B: TLifeFrameView;
begin
 A := CurrentFrame; B := NextFrame;
 if A <> nil then Result := A.Integer48
 else if B <> nil then Result := B.Integer48
 else Result := 0;
end;
function TLifeEffectView.EndInteger48: Integer;
var A, B: TLifeFrameView;
begin
 A := CurrentFrame; B := NextFrame;
 if B <> nil then Result := B.Integer48
 else if A <> nil then Result := A.Integer48
 else Result := 0;
end;
function TLifeEffectView.StartVector4C: TVector3;
var A, B: TLifeFrameView;
begin
 A := CurrentFrame; B := NextFrame;
 if A <> nil then Result := A.Vector4C
 else if B <> nil then Result := B.Vector4C
 else Result := ZeroVector^;
end;
function TLifeEffectView.EndVector4C: TVector3;
var A, B: TLifeFrameView;
begin
 A := CurrentFrame; B := NextFrame;
 if B <> nil then Result := B.Vector4C
 else if A <> nil then Result := A.Vector4C
 else Result := ZeroVector^;
end;
function TLifeEffectView.StartVector58: TVector3;
var A, B: TLifeFrameView;
begin
 A := CurrentFrame; B := NextFrame;
 if A <> nil then Result := A.Vector58
 else if B <> nil then Result := B.Vector58
 else Result := ZeroVector^;
end;
function TLifeEffectView.EndVector58: TVector3;
var A, B: TLifeFrameView;
begin
 A := CurrentFrame; B := NextFrame;
 if B <> nil then Result := B.Vector58
 else if A <> nil then Result := A.Vector58
 else Result := ZeroVector^;
end;
function TLifeEffectView.HasFeatures0: Boolean;
begin Result := lf0 in Features; end;
procedure TLifeEffectView.SetFeatures0(Value: Boolean);
begin if Value then Include(Features,lf0) else Exclude(Features,lf0); end;
function TLifeEffectView.HasFeatures1: Boolean;
begin Result := lf1 in Features; end;
procedure TLifeEffectView.SetFeatures1(Value: Boolean);
begin if Value then Include(Features,lf1) else Exclude(Features,lf1); end;
function TLifeEffectView.HasFeatures2: Boolean;
begin Result := lf2 in Features; end;
procedure TLifeEffectView.SetFeatures2(Value: Boolean);
begin if Value then Include(Features,lf2) else Exclude(Features,lf2); end;
function TLifeEffectView.HasFeatures3: Boolean;
begin Result := lf3 in Features; end;
procedure TLifeEffectView.SetFeatures3(Value: Boolean);
begin if Value then Include(Features,lf3) else Exclude(Features,lf3); end;
function TLifeEffectView.HasFeatures4: Boolean;
begin Result := lf4 in Features; end;
procedure TLifeEffectView.SetFeatures4(Value: Boolean);
begin if Value then Include(Features,lf4) else Exclude(Features,lf4); end;
function TLifeEffectView.HasFeatures5: Boolean;
begin Result := lf5 in Features; end;
procedure TLifeEffectView.SetFeatures5(Value: Boolean);
begin if Value then Include(Features,lf5) else Exclude(Features,lf5); end;
function TLifeEffectView.HasFeatures6: Boolean;
begin Result := lf6 in Features; end;
procedure TLifeEffectView.SetFeatures6(Value: Boolean);
begin if Value then Include(Features,lf6) else Exclude(Features,lf6); end;
function TLifeEffectView.HasFeatures7: Boolean;
begin Result := lf7 in Features; end;
procedure TLifeEffectView.SetFeatures7(Value: Boolean);
begin if Value then Include(Features,lf7) else Exclude(Features,lf7); end;
function TLifeEffectView.HasFeatures8: Boolean;
begin Result := lf8 in Features; end;
procedure TLifeEffectView.SetFeatures8(Value: Boolean);
begin if Value then Include(Features,lf8) else Exclude(Features,lf8); end;
function TLifeEffectView.HasFeatures11: Boolean;
begin Result := lf11 in Features; end;
procedure TLifeEffectView.SetFeatures11(Value: Boolean);
begin if Value then Include(Features,lf11) else Exclude(Features,lf11); end;
function TLifeEffectView.HasFeatures12: Boolean;
begin Result := lf12 in Features; end;
procedure TLifeEffectView.SetFeatures12(Value: Boolean);
begin if Value then Include(Features,lf12) else Exclude(Features,lf12); end;
function TLifeEffectView.HasFeatures13: Boolean;
begin Result := lf13 in Features; end;
procedure TLifeEffectView.SetFeatures13(Value: Boolean);
begin if Value then Include(Features,lf13) else Exclude(Features,lf13); end;
function TLifeEffectView.HasFeatures9: Boolean;
begin Result := lf9 in Features; end;
procedure TLifeEffectView.SetFeatures9(Value: Boolean);
begin if Value then Include(Features,lf9) else Exclude(Features,lf9); end;
function TLifeEffectView.HasFeatures10: Boolean;
begin Result := lf10 in Features; end;
procedure TLifeEffectView.SetFeatures10(Value: Boolean);
begin if Value then Include(Features,lf10) else Exclude(Features,lf10); end;
function TLifeEffectView.HasFeatures14: Boolean;
begin Result := lf14 in Features; end;
procedure TLifeEffectView.SetFeatures14(Value: Boolean);
begin if Value then Include(Features,lf14) else Exclude(Features,lf14); end;
function TLifeEffectView.HasOptions0: Boolean;
begin Result := lo0 in Options; end;
procedure TLifeEffectView.SetOptions0(Value: Boolean);
begin if Value then Include(Options,lo0) else Exclude(Options,lo0); end;
function TLifeEffectView.HasOptions1: Boolean;
begin Result := lo1 in Options; end;
procedure TLifeEffectView.SetOptions1(Value: Boolean);
begin if Value then Include(Options,lo1) else Exclude(Options,lo1); end;
procedure TLifeFrameView.SaveFrame(Writer: TWriterAccess);
begin
 Writer.Write(Vector04,16);
 Writer.Write(Vector14,16);
 Writer.Write(Vector24,16);
 Writer.Write(Vector34,16);
 Writer.WriteSingle(Scalar44);
 Writer.WriteInteger(Integer48);
 Writer.Write(Vector4C,12);
 Writer.Write(Vector58,12);
 Writer.Write(Vector64,16);
 Writer.WriteSingle(Scalar74);
 Writer.WriteSingle(Scalar78);
 Writer.WriteSingle(Scalar7C);
end;
procedure TLifeFrameView.LoadFrame(Reader: TReaderAccess);
begin
 Reader.Read(Vector04,16);
 Reader.Read(Vector14,16);
 Reader.Read(Vector24,16);
 Reader.Read(Vector34,16);
 Scalar44 := Reader.ReadSingle;
 Integer48 := Reader.ReadInteger;
 Reader.Read(Vector4C,12);
 Reader.Read(Vector58,12);
 Reader.Read(Vector64,16);
 Scalar74 := Reader.ReadSingle;
 Scalar78 := Reader.ReadSingle;
 Scalar7C := Reader.ReadSingle;
end;

function TGameIdentityView.IdentityName: string; begin Result := ''; end;
function TGameIdentityView.IdentityBaseName: string; begin Result := ''; end;
function TGameIdentityView.IdentityRoot: TGameIdentityView; begin Result := nil; end;
procedure TEffectBaseView.SaveState(Writer: TWriterAccess); begin end;
procedure TEffectBaseView.SetProgress(Value: Single); begin end;
procedure TLifeEffectView.SetEnabled(Value: Boolean);
begin if Value <> Enabled then begin Enabled := Value; if not Enabled then SetProgress(1); end; end;
procedure TLifeEffectView.AddCallback(Callback: TNotifyEvent);
var N: Integer;
begin N := Length(Callbacks); SetLength(Callbacks,N+1); Callbacks[N] := Callback; end;
procedure TLifeEffectView.RemoveCallback(Callback: TNotifyEvent);
var I, N, J: Integer; Key, Item: TMethod;
begin
 Key := TMethod(Callback);
 N := Length(Callbacks);
 for I := 0 to N-1 do begin
  Item := TMethod(Callbacks[I]);
  if CompareMem(@Item,@Key,SizeOf(TMethod)) then begin
   for J := I+1 to N-1 do Callbacks[J-1] := Callbacks[J];
   SetLength(Callbacks,N-1); Break;
  end;
 end;
end;
procedure TLifeEffectView.NotifyCallbacks;
begin
 while Length(Callbacks)>0 do begin
  Callbacks[High(Callbacks)](Self);
  SetLength(Callbacks,Length(Callbacks)-1);
 end;
end;
procedure TLifeEffectView.SaveState(Writer: TWriterAccess);
var I: Integer;
begin
 inherited SaveState(Writer);
 Writer.WriteInteger(1);
 Writer.WriteSingle(FrameProgress); Writer.WriteSingle(HoldProgress);
 Writer.WriteInteger(Frames.Count);
 for I := 0 to Frames.Count-1 do Frames.Items^[I].SaveFrame(Writer);
 Writer.Write(Features,SizeOf(Features)); Writer.Write(Options,SizeOf(Options));
 Writer.WriteInteger(Mode20); Writer.WriteInteger(Kind24); Writer.WriteInteger(Kind25);
 Writer.WriteInteger(CurrentIndex);
 Writer.WriteBoolean(Active); Writer.WriteBoolean(Looping); Writer.WriteBoolean(PingPong);
 Writer.WriteBoolean(Reverse); Writer.WriteBoolean(Flag30); Writer.WriteBoolean(Flag31);
 Writer.Write(StepVector,SizeOf(StepVector)); Writer.Write(CurrentVector,SizeOf(CurrentVector));
 Writer.WriteSingle(StepInterval); Writer.WriteSingle(StepProgress);
 Writer.WriteString(StartAction); Writer.WriteString(EndAction);
 Writer.WriteBoolean(StopAtEnd); Writer.WriteBoolean(RemoveEffect);
 Writer.WriteBoolean(RemoveOwner); Writer.WriteBoolean(HideOwner);
 Writer.WriteString(FrameAction);
 if Target<>nil then begin
  Writer.WriteBoolean(Target.IsPrototype); Writer.WriteInteger(Target.IdentityIndex);
  Writer.WriteString(Target.IdentityName); Writer.WriteString(Target.IdentityBaseName);
  if not Target.IsPrototype then begin
   Writer.WriteInteger(Target.IdentityRoot.IdentityIndex);
   Writer.WriteString(Target.IdentityRoot.IdentityName);
   Writer.WriteString(Target.IdentityRoot.IdentityBaseName);
  end else begin Writer.WriteInteger(0); Writer.WriteString(''); Writer.WriteString(''); end;
 end else begin
  Writer.WriteBoolean(False); Writer.WriteInteger(0); Writer.WriteString(''); Writer.WriteString('');
  Writer.WriteInteger(0); Writer.WriteString(''); Writer.WriteString('');
 end;
 Writer.WriteBoolean(Enabled);
end;
end.
