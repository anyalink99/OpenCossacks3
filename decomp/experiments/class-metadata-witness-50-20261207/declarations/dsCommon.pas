unit dsCommon;

{ Classes of the native unit dsCommon (RTTI unit name) declared by the class witness routes. }

interface

uses Types, OSWPersistentClasses;

type
  { Seventh route (class-metadata-witness-7): persistent object lists of the native unit (RTTI unit name) that add
    no fields to TPersistentObjectList: InstanceSize equals the parent's in the game image. Methods are outside
    this description. }
  TDSList = class(TPersistentObjectList);

  { Nineteenth route (class-metadata-witness-19, META14), first batch: the script library's constant and tokenizer
    classes; own fields evidenced by installed game code (own methods, unit routines, other classes' methods V4),
    names descriptive after their role (declarations.json: name_evidence). }
{$A-}
  TDSToken = class(TObject)
  private
    FPos: Integer;                               { 04 }
    FText: string;                               { 08 }
    FIntValue: Integer;                          { 0C }
    FFloatValue: Single;                         { 10 }
    FKind: Byte;                                 { 14 }
    FCaret: TPoint;                              { 15 }
  end;
{$A+}

  TDSTokenizer = class(TObject)
  private
    FText: string;                               { 04 }
    FPos: Integer;                               { 08 }
    FLineStart: Integer;                         { 0C }
    FCaret: TPoint;                              { 10 }
    FPrevToken: TDSToken;                        { 18 }
    FToken: TDSToken;                            { 1C }
    FNextToken: TDSToken;                        { 20 }
  end;

  { Fiftieth route: the Pascal tokenizer (descriptive names). }
  TDSPasTokenizer = class(TDSTokenizer)
  private
    FToken1: TDSToken;                           { 24 TDSPasToken }
    FToken2: TDSToken;                           { 28 TDSPasToken }
    FCurrent: TDSToken;                          { 2C TDSPasToken }
  end;

implementation

end.
