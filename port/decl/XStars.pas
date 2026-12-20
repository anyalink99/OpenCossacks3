unit XStars;
{$I oc3.inc}

{ Classes of the native unit XStars declared by the twenty-second class witness route
  (class-metadata-witness-22, META16).
  The star collection: every own field is named by a published field accessor of its class TypeInfo.
  Only the layout and the published properties are described: the methods stay native
  (dep_<VA> boundaries of the installed setters). }

interface

uses Classes, XDateTimeManager, OSWVectorTypes;

type
  { Twenty-second route (class-metadata-witness-22, META16), fifth batch: own fields named by the published field
    accessors of the class TypeInfo; setters bound to the installed bodies. }
  TXStars = class(TCollection)
  private
    FVisible: Boolean;                           { 18 }
    FActive: Boolean;                            { 19 }
    FTwinkle: Boolean;                           { 1A }
    FRadius: Single;                             { 1C }
    FMaxStarsCount: Integer;                     { 20 }
    FStartHour: Integer;                         { 24 }
    FEndHour: Integer;                           { 28 }
    FDateTimeManager: TXDateTimeManager;         { 2C }
    FFileName: String;                           { 30 }
    procedure dep_0058B680(Value: Boolean);
    procedure dep_0058B684(Value: Boolean);
    procedure dep_0058B688(Value: Boolean);
    procedure dep_0058B68C(Value: Single);
    procedure dep_0058B69C(Value: Integer);
    procedure dep_0058B6A0(Value: Integer);
    procedure dep_0058B6A4(Value: Integer);
    procedure dep_0058B6A8(Value: TXDateTimeManager);
  published
    property Visible: Boolean read FVisible write dep_0058B680;
    property Active: Boolean read FActive write dep_0058B684;
    property Twinkle: Boolean read FTwinkle write dep_0058B688;
    property Radius: Single read FRadius write dep_0058B68C;
    property MaxStarsCount: Integer read FMaxStarsCount write dep_0058B69C;
    property StartHour: Integer read FStartHour write dep_0058B6A0;
    property EndHour: Integer read FEndHour write dep_0058B6A4;
    property DateTimeManager: TXDateTimeManager read FDateTimeManager write dep_0058B6A8;
    property FileName: String read FFileName;
  end;

  { Seventy-second route (META19): a star of the star collection (published angles and magnitude). }
  TXStar = class(TCollectionItem)
  private
    FPhi: Single;                                { 0C }
    FTheta: Single;                              { 10 }
    FMagnitude: Single;                          { 14 }
    FColor: TVector;                             { 18; identifier not evidenced; role from code }
  published
    property Phi: Single read FPhi write FPhi;
    property Theta: Single read FTheta write FTheta;
    property Magnitude: Single read FMagnitude write FMagnitude;
  end;

implementation

procedure TXStars.dep_0058B680(Value: Boolean); begin end;
procedure TXStars.dep_0058B684(Value: Boolean); begin end;
procedure TXStars.dep_0058B688(Value: Boolean); begin end;
procedure TXStars.dep_0058B68C(Value: Single); begin end;
procedure TXStars.dep_0058B69C(Value: Integer); begin end;
procedure TXStars.dep_0058B6A0(Value: Integer); begin end;
procedure TXStars.dep_0058B6A4(Value: Integer); begin end;
procedure TXStars.dep_0058B6A8(Value: TXDateTimeManager); begin end;

end.
