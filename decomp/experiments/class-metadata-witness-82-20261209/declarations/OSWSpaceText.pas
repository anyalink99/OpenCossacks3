unit OSWSpaceText;

{ Declarations of the native unit OSWSpaceText (RTTI unit name). Fifth route (class-metadata-witness-5): the
  enumerations from their game TypeInfo; TOSWTextAdjust's published fields from RTTI and its change event from the
  installed setters (dep_<VA> boundaries bound to the PropInfo SetProcs); names of the GLScene ancestor
  (TGLTextAdjust). }

interface

uses Classes;

type
  TOSWTextHorzAdjust = (haLeft, haCenter, haRight);
  TOSWTextVertAdjust = (vaTop, vaCenter, vaBottom);

  TOSWTextAdjust = class(TPersistent)
  private
    FHorz: TOSWTextHorzAdjust;
    FVert: TOSWTextVertAdjust;
    FOnChange: TNotifyEvent;
    procedure dep_0053ECD8(Value: TOSWTextHorzAdjust);
    procedure dep_0053ECF4(Value: TOSWTextVertAdjust);
  published
    property Horz: TOSWTextHorzAdjust read FHorz write dep_0053ECD8 default haLeft;
    property Vert: TOSWTextVertAdjust read FVert write dep_0053ECF4 default vaTop;
  end;

implementation

procedure TOSWTextAdjust.dep_0053ECD8(Value: TOSWTextHorzAdjust); begin end;
procedure TOSWTextAdjust.dep_0053ECF4(Value: TOSWTextVertAdjust); begin end;

end.
