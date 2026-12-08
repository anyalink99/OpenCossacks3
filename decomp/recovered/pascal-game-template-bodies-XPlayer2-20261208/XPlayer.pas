unit XPlayer;

{ Source revision of XPlayer (wave 13, ANONM): the progress section's script notification in its real unit, so that
  the compile numbers the unit's anonymous types like the native unit. It is the accepted body of round 136
  (game-template-bodies-136-20261123): GB0078D8D8.TX.sub_0078D8D8 (0x78D8D8, 142 B; called by the section's update
  0x78DA14 when the section has actors). It runs the section's script function (code object cached at 28) with the
  arguments (the partition's owner, the address of the section's interval) in a local `array of Pointer`.

  Native unit (first literal 0x789730, first routine 0x789B54, initialization 0x79117C): Delphi 7 numbers a unit's
  anonymous types in declaration order; every class declaration takes one number, a typed constant of an anonymous
  managed array type takes one number and emits no TypeInfo record (its finalization passes the element TypeInfo and
  the element count), and the implementation section starts with a number of its own (DCC32 7.0/7.1 oracle, wave 13
  TERRAIN and ANONM labs). Native evidence, in declaration order:
  * the typed constant of seven strings (.1): its AnsiString literals 'TXGameObject', 'TXGroup', 'TXPlayer', 'i',
    'u', 'g', 'p' are the first bytes of the unit (0x789730..0x789794, directly after the previous unit's
    initialization and before TXArmy's VMT; the oracle places a typed constant's literals there only when it is
    declared before the classes), its seven cells are DATA 0x8FA584..0x8FA5A0, another unit reads them through the
    imported-data cell 0x8FC4F0 (0x7C82E4.., so the constant is in the interface), and the unit finalization
    0x791134 finalizes exactly them (FinalizeArray(@0x8FA584, TypeInfo(String), 7)). Identifier not evidenced
    (descriptive name, owner decision Q-DATA9-1); value, type and placement are proved by the compile;
  * the classes TXArmy (.2, VMT 0x7897E0), TXArmies (.3, 0x789850), TXTargetInfo (.4, 0x7898A8), TXPlayers (.5,
    0x78991C), TXPlayer (.6, 0x7899CC), TXProgressSection (.7, 0x789A78), TXProgressPartition (.8, 0x789AD8) and
    TXProgressPlayers (.9, 0x789B38) in VMT order (the forward declaration of TXProgressPartition takes no number);
  * the implementation section (.10) and the notification's local `array of Pointer` (.11 0x78D8B8).
  Without the typed constant the oracle numbers the local .10; declared after the classes or in the implementation
  it gives .11 but its literals follow the classes' RTTI (not native).

  TXProgressSection (InstanceSize 0x2C) and TXProgressPartition (0x24): complete layouts. The classes have no RTTI;
  offsets and widths from their constructors (0x78D968: interval 4 from the stack parameter, 8 := 0, the actor list
  10, the partition 14 from ECX, the two Doubles 18/20 := 0, the code object 28 := 0; 0x78DF0C: owner 4 from ECX,
  the Booleans 8/9 := True, 0C := 60000, 10 := 0, the lists 14/18, 1C := 0, 20 := the global at DATA 0x8FA5A0) and
  the accepted views of their bodies (pascal-script-services-91 TProgressSection91/TProgressPartition91, round 81's
  Create view); the field names are those of the script-services view or the offset (not evidenced). The partition's
  owner is typed TObject (owner decision B2), the code object keeps round 136's view TL (companion GB0078D8D8). The
  other six classes are type stubs (owner decision Q-META6-1 A). Behavior and source-edit tests: pending. }

interface

uses
  Classes, OSWMisc, OSWPersistentClasses, GB0078D8D8;

const
  { seven names (identifier not evidenced; value, type and placement proved by the compile, owner decision
    Q-DATA9-1) }
  PlayerObjectNames: array[0..6] of string = ('TXGameObject', 'TXGroup', 'TXPlayer', 'i', 'u', 'g', 'p');

type
  TXProgressPartition = class;

  TXArmy = class(TObject)
  end;

  TXArmies = class(TObject)
  end;

  TXTargetInfo = class(TObject)
  end;

  TXPlayers = class(TOSWCadenceAbleComponent)
  end;

  TXPlayer = class(TObject)
  end;

  TXProgressSection = class(TObject)
  private
    FInterval: Integer;                          { 04 }
    FAccumulator: Single;                        { 08 }
    FWorkCount: Integer;                         { 0C }
    FActors: TPersistentObjectList;              { 10 }
    FParent: TXProgressPartition;                { 14 }
    FDeltaTime: Double;                          { 18 }
    FNewTime: Double;                            { 20 }
    FCodeObject: TL;                             { 28 the section's code object; identifier not evidenced; role from code }
  public
    procedure sub_0078D8D8;
  end;

  TXProgressPartition = class(TObject)
  private
    FOwner: TObject;                             { 04 }
    FReassigning: Boolean;                       { 08 }
    FRefreshEnabled: Boolean;                    { 09 }
    FRefreshInterval: Integer;                   { 0C }
    FAccumulator: Single;                        { 10 }
    FActors: TPersistentObjectList;              { 14 }
    FSections: TPersistentObjectList;            { 18 }
    FTag: TObject;                               { 1C identifier not evidenced; role from code: only the constructor 0x78DF0C writes it (nil); Q-META15W-1 }
    FStep: Integer;                              { 20 }
  end;

  TXProgressPlayers = class(TThread)
  end;

implementation

procedure TXProgressSection.sub_0078D8D8;
var A: array of Pointer;
begin
  if (FCodeObject <> nil) and (FCodeObject.F14 <> nil) then begin
    SetLength(A, 2);
    A[0] := FParent.FOwner;
    A[1] := @FInterval;
    FCodeObject.F14.dep_007059F0(A);
  end;
end;

end.
