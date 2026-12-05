unit XProgressBar;

{ Source revision of GB0076AF20.TX.sub_0076AF20 (game-template-bodies-136-20261123): the progress bar's part append
  0x76AF20 (IDR XProgressBar.sub_0076AF20) in the real unit XProgressBar (IDR unit name, RTTI unit name of the class
  TypeInfo 0x769B78) as TXProgressBar.AddPart, a static method (no VMT holds it; after the reset 0x76AF78 XProject's
  loading routines call it with the weight 100 (0x711C38) or with the weights 65, 25, 5, 5 (0x7130A0, 0x714270)).

  The unit's classes in their native order (VMTs 0x7694D4..0x7699DC): the ten progress kinds
  TXProgressBarTypeBase (VMT 0x7694D4, parent TObject, size 0x14), TXProgressBarTypeStretchWidth (0x76954C),
  TXProgressBarTypeStretchHeight (0x7695CC), TXProgressBarTypeOffsetWidth (0x76964C), TXProgressBarTypeOffsetHeight
  (0x7696CC), TXProgressBarTypeRotate (0x76974C; these five size 0x14), TXProgressBarTypeRandomMat (0x7697C4),
  TXProgressBarTypeRandomText (0x769840), TXProgressBarTypeRandomTextW (0x7698BC; these three size 0x1C) and
  TXProgressBarTypeSetup (0x76993C, size 0x18), all derived from TXProgressBarTypeBase, as type stubs (their
  members are outside this description, owner decision Q-META6-1 A), then TXProgressBar (VMT 0x7699DC, parent
  XGuiLayer.TXGuiLayer (size 0x27C), size 0x298) with its complete field layout. Delphi 7 numbers a unit's
  anonymous types in declaration order and every class declaration takes one number before its fields: the ten
  kinds `.1`..`.10`, TXProgressBar `.11`, then the parts' `array of TXProgressBarPart` `.12` (native record name
  `.21`, 0x76996C: element size 8, no element TypeInfo, unit XProgressBar; the class's InitTable 0x769B54 lists it at
  290). AddPart's SetLength references `.12`; a compiled-typeinfo-tails batch then owns the record.

  TXProgressBarPart (8 bytes, no TypeInfo: no managed field) is a part's weight and its progress (Integers: the
  progress setter 0x769D0C stores the progress at +4, sums the weights at +0 and converts progress * weight / total
  weight (imul, fild, fdivp) for every part with the math routine 0x4A6A5C; AddPart stores the weight at +0 and
  clears +4). Named record types take no anonymous number.

  Layout of TXProgressBar (descriptive names except FullScreen, the attribute of the reader 0x76ABD8 and the writer
  0x76ADA0; no field name reaches the image): 280 the progress kinds, an OSWPersistentClasses
  TPersistentObjectList (Create 0x769C6C makes it, Destroy 0x769CD4 frees it; the reader adds the kind objects it
  creates by class name, the progress setter calls each one's slot 4 with the new fraction); 284 the shown percentage
  (Integer: the progress setter clamps it at 100 and compares; Create and the slot-92 override 0x769EA8: -1);
  288 the show counter (Integer: 0x769E24 increments it and shows the bar at 1, 0x769E60 decrements it and hides the
  bar at 0); 28C FullScreen (Boolean: ReadBool/WriteBool of the reader and the writer; 0x769EA8 clears it);
  28D a Boolean that the reader sets and the clear routine 0x769FDC resets, required by the progress routines; 290
  the parts (`.12`); 294 the project, an XProject TXProject (TXProject.Create 0x710380 stores itself there in its
  progress bar, 0x76AAC4 reads its resources at +50), declared with the type stub XProject.TXProject. The own fields
  start at 280: Delphi 7 (record alignment 8) rounds the parent's InstanceSize 27C up to the largest alignment of the
  class's fields, inherited ones included (8: the method pointers of the controls), so 27C..27F is that gap (no
  instruction of the units XProgressBar, XGui, XProject or XDMScript, and none of the Cossacks 3 editor's
  XProgressBar, C:/cos-vanilla/editor.exe VMT 0x8DAAFC, same layout, addresses it); the lab compile reproduces every
  offset and the InstanceSize 298.

  AddPart (the template body of round 136 with the real types): appends a part with the given weight and no progress
  and returns the new part count.

  Boundaries: none (the body calls only the RTL's DynArrayHigh and DynArraySetLength). Eliminated dependency: round
  136's borrowed view GB0076AF20.TX for this body. Remaining: the unit's other routines (their rounds); the kinds'
  members and TXProgressBar's other methods. Behavior and source-edit tests: pending. }

interface

uses
  Classes, OSWPersistentClasses, XGuiLayer, XProject;

type
  TXProgressBarTypeBase = class(TObject);
  TXProgressBarTypeStretchWidth = class(TXProgressBarTypeBase);
  TXProgressBarTypeStretchHeight = class(TXProgressBarTypeBase);
  TXProgressBarTypeOffsetWidth = class(TXProgressBarTypeBase);
  TXProgressBarTypeOffsetHeight = class(TXProgressBarTypeBase);
  TXProgressBarTypeRotate = class(TXProgressBarTypeBase);
  TXProgressBarTypeRandomMat = class(TXProgressBarTypeBase);
  TXProgressBarTypeRandomText = class(TXProgressBarTypeBase);
  TXProgressBarTypeRandomTextW = class(TXProgressBarTypeBase);
  TXProgressBarTypeSetup = class(TXProgressBarTypeBase);

  TXProgressBarPart = record
    Weight: Integer;
    Progress: Integer;
  end;

  TXProgressBar = class(TXGuiLayer)
  private
    FKinds: TPersistentObjectList;                      { 280 }
    FPercent: Integer;                                  { 284 }
    FShowCount: Integer;                                { 288 }
    FFullScreen: Boolean;                               { 28C }
    FLoaded: Boolean;                                   { 28D }
    FParts: array of TXProgressBarPart;                 { 290 }
    FProject: TXProject;                                { 294 }
  public
    function AddPart(AWeight: Integer): Integer;
  end;

implementation

function TXProgressBar.AddPart(AWeight: Integer): Integer;
begin
  SetLength(FParts, High(FParts) + 2);
  with FParts[High(FParts)] do
  begin
    Weight := AWeight;
    Progress := 0;
  end;
  Result := High(FParts) + 1;
end;

end.
