unit OSWSound;

{ Declarations of the native unit OSWSound (RTTI unit name). Fifth route (class-metadata-witness-5): the owner field
  is evidenced by the installed GetOwner override (dynamic: Result := [Self+18]); FOwner as in TOwnedCollection.
  Methods are outside this description. }

interface

uses Classes, OSWPersistentClasses;

type
  TOSWSoundSamples = class(TCollection)
  private
    FOwner: TPersistent;
  end;

type
  TOSWSoundSourceChange = (sscTransformation, sscSample, sscStatus);
  TOSWSoundSourceChanges = set of TOSWSoundSourceChange;

  TOSWSoundLibrary = class(TComponent)
  private
    FSamples: TOSWSoundSamples;
    procedure dep_00514E34(Value: TOSWSoundSamples);
  published
    property Samples: TOSWSoundSamples read FSamples write dep_00514E34;
  end;

type
  { Seventh route (class-metadata-witness-7): persistent object lists of the native unit (RTTI unit name) that add
    no fields to TPersistentObjectList: InstanceSize equals the parent's in the game image. Methods are outside
    this description. }
  TOSWSoundEmittersList = class(TPersistentObjectList);

implementation

procedure TOSWSoundLibrary.dep_00514E34(Value: TOSWSoundSamples); begin end;

end.
