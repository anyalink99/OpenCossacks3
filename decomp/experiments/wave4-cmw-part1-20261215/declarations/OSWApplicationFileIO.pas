unit OSWApplicationFileIO;

interface

uses
  Classes;

type
  TOSWModLibrary = class(TObject);
  TOSWPakCollection = class(TObject);

  TOSWApplicationFileIO = class(TComponent)
  public
    FField0236: TOSWModLibrary;
    FMods: TOSWModLibrary;
    FPaks: TOSWPakCollection;
    FField0575: AnsiString;
  end;

implementation

end.
