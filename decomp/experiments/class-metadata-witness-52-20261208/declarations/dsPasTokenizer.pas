unit dsPasTokenizer;

{ Classes of the native unit dsPasTokenizer (PACKAGEINFO unit of the class name TDSPasTokenizer; TDSPasToken is its
  segment mate) declared by the fifty-second class witness route (class-metadata-witness-52, CLS19). Only the layout
  is described: the methods stay native. }

interface

uses dsCommon;

type
  { Fifty-second route: a token of the Pascal tokenizer (descriptive names). }
  TDSPasToken = class(TDSToken)
  private
    FKeyword: Byte;                              { 20 }
  end;

  { Fifty-second route: the Pascal tokenizer (descriptive names of the fiftieth route, which declared it in dsCommon;
    its real unit is dsPasTokenizer). }
  TDSPasTokenizer = class(TDSTokenizer)
  private
    FToken1: TDSPasToken;                        { 24 }
    FToken2: TDSPasToken;                        { 28 }
    FCurrent: TDSPasToken;                       { 2C }
  end;

implementation

end.
