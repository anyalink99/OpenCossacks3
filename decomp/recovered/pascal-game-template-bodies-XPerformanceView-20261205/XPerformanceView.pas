unit XPerformanceView;

{ Source revision of GB005BBC5C.TX.sub_005BBC5C (game-template-bodies-96-20261123): the performance view's LogicWidth
  setter 0x5BBC5C (IDR XPerformanceView.sub_005BBC5C) in the real unit XPerformanceView (IDR unit name, RTTI unit name
  of the class TypeInfo 0x5BB538) as TXPerfView.SetLogicWidth, the override of TOSWBaseGui's virtual slot 44
  (VMT+0xB0: TXPerfView's VMT 0x5BB3C0 holds 0x5BBC5C there, TOSWBaseGui's VMT 0x867120 the setter 0x8687C0 that the
  body calls as `inherited`).

  The unit's only class TXPerfView (VMT 0x5BB3C0, parent OSWGui.TOSWBaseGuiTextControl (size 0x20C), size 0x22C) with
  its complete field layout. Delphi 7 numbers a unit's anonymous types in declaration order and every class
  declaration takes one number before its fields: TXPerfView `.1`, then the samples' `array of Single` `.2` (native
  0x5BB34C, element Single, varType 4, unit XPerformanceView; the class's InitTable 0x5BB514 lists it at 218).
  SetLogicWidth's SetLength references `.2`; a compiled-typeinfo-tails batch then owns the record.

  Layout of TXPerfView (every field is read or written by a routine of the unit, 0x5BB564..0x5BBCC0; descriptive
  names, none reaches the image). The own fields start at 210: Delphi 7 (record alignment 8) rounds the parent's
  InstanceSize 20C up to the largest alignment of the class's fields, inherited ones included (8: the controls'
  method pointers and the Double at 220), so 20C..20F is that gap (no instruction of the unit or of the Cossacks 3
  editor's XPerformanceView, C:/cos-vanilla/editor.exe VMT 0x5D4ED8, addresses it); the lab compile reproduces every
  offset and the InstanceSize 22C.
    210 the manual measuring flag (Boolean: the setter 0x5BB784; DoProgress 0x5BB660 records the frame time only when
    it is False, the measuring routines 0x5BB6A8/0x5BB6D4/0x5BB744 only when it is True; Create: False); 214 the graph
    line, an OSWObjects TOSWLineBase (VMT 0x8745F8) that Create 0x5BB564 makes with the view as owner and Destroy
    frees (declared with its nearest declarable ancestor OSWScene.TOSWCustomSceneObject, owner decision B2;
    TOSWLineBase's parent TOSWImmaterialSceneObject adds no field); 218 the samples (InitTable `.2`); 21C the next
    sample index (Integer: inc, wrapped at LogicWidth); 220 the start time of a manual measurement (Double: fstp/fsub
    qword); 228 the value scale of the render routine 0x5BB7BC (Single: fmul; Create: 15.0).

  SetLogicWidth (the template body of round 96 with the real types): keeps at least ten samples, calls the inherited
  setter, reallocates the samples to LogicWidth, restarts at index 0 and clears them. One local serves as the clamped
  width and as the loop counter (the native code keeps both in EAX; with two locals Delphi 7 gives the counter EDX).

  Boundary (placeholder bound to the native body, owner decision V1/V2; targets.json): TOSWBaseGui.SetLogicWidth
  0x8687C0 (OSWGui). Eliminated dependency: round 96's borrowed view GB005BBC5C.TX for this body. Remaining: the
  unit's other routines (their rounds); TXPerfView's other methods. Behavior and source-edit tests: pending. }

interface

uses
  Classes, OSWScene, OSWGui;

type
  TXPerfView = class(TOSWBaseGuiTextControl)
  private
    FManualMeasure: Boolean;                            { 210 }
    FLine: TOSWCustomSceneObject;                       { 214 }
    FValues: array of Single;                           { 218 }
    FIndex: Integer;                                    { 21C }
    FStartTime: Double;                                 { 220 }
    FValueScale: Single;                                { 228 }
  public
    procedure SetLogicWidth(Value: Integer); override;
  end;

implementation

procedure TXPerfView.SetLogicWidth(Value: Integer);
var
  I: Integer;
begin
  I := Value;
  if I < 10 then
    I := 10;
  inherited SetLogicWidth(I);
  SetLength(FValues, LogicWidth);
  FIndex := 0;
  for I := 0 to LogicWidth - 1 do
    FValues[I] := 0;
end;

end.
