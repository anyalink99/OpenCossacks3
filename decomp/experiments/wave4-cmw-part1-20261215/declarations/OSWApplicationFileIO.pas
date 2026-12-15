unit OSWApplicationFileIO;

interface

uses
  Classes;

type
  TOSWModLibrary = class(TObject);
  TOSWPakCollection = class(TObject);

  TOSWApplicationFileIO = class(TComponent)
  public
    FDlc: TOSWModLibrary;
    FMods: TOSWModLibrary;
    FPaks: TOSWPakCollection;
    FPackagePath: AnsiString;
  end;

implementation

end.
