unit XAnimation;
{$I oc3.inc}

{ The enumeration TXAnimationControllerSwitchAnimation of the native unit XAnimation (EnumUnitName of its native
  TypeInfo record), declared by the sixteenth class witness route (class-metadata-witness-16) as the PropType of two
  published TXFrameAnimationProperty fields. The unit's classes are not declared here. }

interface


uses Classes;
type
  TXAnimationControllerSwitchAnimation = (acsaDefault, acsaFirst, acsaRandom);


  { Wave 2 (class-metadata-witness-202-20261214, Niotid): IDR segment TypeInfo unit. }
  TXAnimationController = class(TObject)
  private
    Flags: Byte; { 04 }
    Owner: TObject; { 08 }
    Member0064: TObject; { 0C }
    Current: TObject; { 10 }
    CurrentIndex: Integer; { 14 }
    Member0062: Integer; { 18 }
    CycleMode: Byte; { 1C }
    FOnStateEndCyclesReached: String; { 20 }
    FOnStateStartCyclesReached: String; { 24 }
    Blend: TObject; { 28 }
    Member0027: Integer; { 2C }
    Member0028: Integer; { 30 }
    FOnStateFBEndCyclesReached: String; { 34 }
    OnEvent1088: TNotifyEvent; { 38 }
    Member1229: Integer; { 40 }
    Member0087: Integer; { 44 }
    Member1197: Integer; { 48 }
    Member0025: Integer; { 4C }
  end;



implementation

end.
