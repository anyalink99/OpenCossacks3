unit OSWObjects;

{ Classes of the native unit OSWObjects (RTTI/IDR unit name) that add no fields to their parent: InstanceSize
  equals the parent's in the game image. Methods and published properties are outside this description. }

interface

uses Classes, OSWMisc, OSWTexture;

type
  TOSWLinesNodes = class(TOSWNodes);

type
  TOSWLinesNode = class(TOSWNode)
  private
    FColor: TOSWColor;
    procedure dep_008778F8(Value: TOSWColor);
    function dep_0087791C: Boolean;
  published
    property Color: TOSWColor read FColor write dep_008778F8 stored dep_0087791C;
  end;

implementation

procedure TOSWLinesNode.dep_008778F8(Value: TOSWColor); begin end;
function TOSWLinesNode.dep_0087791C: Boolean; begin end;

end.
