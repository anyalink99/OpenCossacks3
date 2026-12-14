unit XLanManager;

{ Wave 2 (class-metadata-witness-202-20261214, Niotid): declared class layouts; methods stay native. }

interface

uses XLan;

type

  { Wave 2 (class-metadata-witness-202-20261214, Niotid): detached TypeInfo unit. }
  TXLanManager = class(TXLan)
  private
    FGameState: Byte; { E8 }
    FGameLock: TObject; { EC }
  end;


implementation

end.
