unit x64_Library;

{ Classes of the native unit x64_Library declared by the twentieth class witness route (class-metadata-witness-20, META14).
  TX64_Library: the PACKAGEINFO unit x64_Library of its name (segment _Unit369, no other unit evidence);
  TX64_LibMnemonics: a segment mate of TX64_Library.
  The unit name is the PACKAGEINFO unit of the class name (extension of Q-ANONJ2-1). Own fields are evidenced by
  installed game code (declarations.json); the methods stay native. }

interface

uses dsCommon;

type
  TX64_Library = class(TObject)
  private
    FLibMnemonics: TDSList;                      { 04 }
  end;

  TX64_LibMnemonics = class(TObject)
  private
    FName: string;                               { 04 }
    FMnemonics: TDSList;                         { 08 }
  end;

implementation

end.
