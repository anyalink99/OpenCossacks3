unit XAnimation;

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
    CycleList: TObject; { 0C }
    Current: TObject; { 10 }
    CurrentIndex: Integer; { 14 }
    CurrentNumber: Integer; { 18 }
    CycleMode: Byte; { 1C }
    FOnStateEndCyclesReached: String; { 20 }
    FOnStateStartCyclesReached: String; { 24 }
    Blend: TObject; { 28 }
    BlendIndex: Integer; { 2C }
    BlendNumber: Integer; { 30 }
    FOnStateFBEndCyclesReached: String; { 34 }
    OnTransition: TNotifyEvent; { 38 }
    TransitionIndex: Integer; { 40 }
    EndStateIndex: Integer; { 44 }
    StartStateIndex: Integer; { 48 }
    BlendEndStateIndex: Integer; { 4C }
  end;



implementation

end.
