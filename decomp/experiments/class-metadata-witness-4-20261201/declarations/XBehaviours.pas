unit XBehaviours;

{ Declarations of the native unit XBehaviours (unit name from the IDR unit segment that holds the VMT; the class has
  no TypeInfo). TXDelayDestroyObject is created with TObject.Create and added to the behaviour's list (0x62B5BE);
  the update 0x62B52C decrements 04, a Single delay, by the scaled frame time and, when it runs out, hands 08, the
  object to destroy, to the game's object manager (0x62B595..0x62B598). The object is declared as TObject. Methods
  are outside this description. }

interface

type
  TXDelayDestroyObject = class(TObject)
  private
    FDelay: Single;
    FObject: TObject;
  end;

implementation

end.
