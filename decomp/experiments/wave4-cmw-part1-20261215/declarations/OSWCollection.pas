unit OSWCollection;

interface

uses
  Classes;

type
  TOSWCollection = class(TObject);

  TOSWCollectionItem = class(TPersistent)
  public
    FOwner: TOSWCollection;
    FName: AnsiString;
  end;

implementation

end.
