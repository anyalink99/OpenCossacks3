unit x64_Tokenizer;
{$I oc3.inc}

{ Classes of the native unit x64_Tokenizer declared by the twentieth class witness route (class-metadata-witness-20, META14).
  TX64_Tokenizer: the PACKAGEINFO unit x64_Tokenizer of its name (segment _Unit368, no other unit evidence).
  The unit name is the PACKAGEINFO unit of the class name (extension of Q-ANONJ2-1). Own fields are evidenced by
  installed game code (declarations.json); the methods stay native. }

interface

uses dsCommon;

type
  TX64_Tokenizer = class(TDSTokenizer)
  private
    FPrevX64Token: TDSToken;                     { 24 TX64_Token }
    FX64Token: TDSToken;                         { 28 TX64_Token }
    FNextX64Token: TDSToken;                     { 2C TX64_Token }
  end;

implementation

end.
