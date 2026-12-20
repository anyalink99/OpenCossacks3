unit OSWSpaceText;
{$I oc3.inc}

{ Declarations of the native unit OSWSpaceText (RTTI unit name). Fifth route (class-metadata-witness-5): the
  enumerations from their game TypeInfo; TOSWTextAdjust's published fields from RTTI and its change event from the
  installed setters (dep_<VA> boundaries bound to the PropInfo SetProcs); names of the GLScene ancestor
  (TGLTextAdjust). Batch 1 extension: TSpaceTextCharRange (TypeInfo 0x53E708), TOSWSpaceText (complete layout
  from installed OSWSpaceText code and InitTable) and TOSWSpaceText2D (no own fields). }

interface

uses Classes, Graphics, OSWScene, OSWVectorTypes;

type
  TSpaceTextCharRange = (stcrAlphaNum, stcrNumbers, stcrAll, stcrUnicode);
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

  TOSWSpaceText = class(TOSWSceneObject)
  private
    FFont: TFont;                                { A8 }
    FText: String;                               { AC }
    FWideText: WideString;                       { B0 }
    FExtrusion: Single;                          { B4 }
    FAllowedDeviation: Single;                   { B8 }
    FCharacterRange: TSpaceTextCharRange;        { BC }
    FCharacterRangeFirst: Integer;               { C0 }
    FCharacterRangeLast: Integer;                { C4 }
    FAdjust: TOSWTextAdjust;                     { C8 }
    FAspectRatio: Single;                        { CC }
    FOblique: Single;                            { D0 }
    FFontHeight: Single;                         { D4 }
    FTextColor: TVector;                         { D8 }
    FField0752: Boolean;                       { E8 }
    FFontChanged: Boolean;                       { E9 }
    FTextFontEntry: Pointer;                     { EC }
    FHSpace: Single;                             { F0 }
    FVSpace: Single;                             { F4 }
    FField0157: Single;                        { F8 }
    FField0156: Single;                        { FC }
  end;

  TOSWSpaceText2D = class(TOSWSpaceText);

implementation

procedure TOSWTextAdjust.dep_0053ECD8(Value: TOSWTextHorzAdjust); begin end;
procedure TOSWTextAdjust.dep_0053ECF4(Value: TOSWTextVertAdjust); begin end;

end.
