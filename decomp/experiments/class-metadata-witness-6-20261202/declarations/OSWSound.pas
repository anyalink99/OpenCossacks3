unit OSWSound;

{ Declarations of the native unit OSWSound (RTTI unit name). Fifth route (class-metadata-witness-5): the owner field
  is evidenced by the installed GetOwner override (dynamic: Result := [Self+18]); FOwner as in TOwnedCollection.
  Methods are outside this description. }

interface

uses Classes;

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

implementation

procedure TOSWSoundLibrary.dep_00514E34(Value: TOSWSoundSamples); begin end;

end.
