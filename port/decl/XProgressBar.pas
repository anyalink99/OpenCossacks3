unit XProgressBar;
{$I oc3.inc}

{ Classes of the native unit XProgressBar declared by the twenty-sixth class witness route (class-metadata-witness-26, META19).
  The progress kinds of the native unit XProgressBar (IDR unit segment of TXProgressBarTypeBase, IDR method prefixes
  of the kinds; no TypeInfo). Every own field is evidenced by installed game code (declarations.json).
  Only the layout is described: the methods stay native. }

interface

uses Classes, OSWGui;

type
  TXProgressBarTypeBase = class(TObject)
  private
    FControl: TOSWBaseGuiControl;                { 04 }
    FMin: Integer;                               { 08 }
    FMax: Integer;                               { 0C }
    FProgressBar: TOSWImageGuiControl;           { 10 TXProgressBar }
  end;

  TXProgressBarTypeRandomMat = class(TXProgressBarTypeBase)
  private
    FSetup: TObject;                             { 14 TOSWParserStruct }
    FApplied: Boolean;                           { 18 }
  end;

  TXProgressBarTypeRandomText = class(TXProgressBarTypeBase)
  private
    FSetup: TObject;                             { 14 TOSWParserStruct }
    FApplied: Boolean;                           { 18 }
  end;

  TXProgressBarTypeRandomTextW = class(TXProgressBarTypeBase)
  private
    FSetup: TObject;                             { 14 TOSWParserStruct }
    FApplied: Boolean;                           { 18 }
  end;

  TXProgressBarTypeSetup = class(TXProgressBarTypeBase)
  private
    FSetup: TObject;                             { 14 TOSWParserStruct }
  end;

implementation

end.
