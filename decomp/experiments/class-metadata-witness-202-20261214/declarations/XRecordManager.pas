unit XRecordManager;

{ Wave 2 (class-metadata-witness-202-20261214, Niotid): declared class layouts; methods stay native. }

interface

uses OSWPersistentClasses, XLanManager, XRecordPackage, XStateMachine;

type

  { Wave 2 (class-metadata-witness-202-20261214, Niotid): detached TypeInfo unit. }
  TXRecordManager = class(TXLanManager)
  private
    FReplayPass: Byte; { F0 }
    FGameMode: Byte; { F1 }
    FWriter: TXPackageWriter; { F4 }
    FQueuedPackages: TPersistentObjectList; { F8 }
    FRecordPackages: TPersistentObjectList; { FC }
    FRecordPackagesCursor: Integer; { 100 }
    FRecordedTime: Double; { 108 }
    FPlaybackTime: array[0..1] of Integer; { 110 }
    FCustomWriter: TXPackageWriter; { 118 }
    FCustomMachine: TXStateMachine; { 11C }
    FCustomOwner: TObject; { 120 }
    FCustomOwnerKind: Byte; { 124 }
    FCustomReader: TObject; { 128 }
    FRecordedAnimationSeed: Integer; { 12C }
    FRecordEnabled: Boolean; { 130 }
    FRecordGroupEnabled: Boolean; { 131 }
    FRecordInitializeEnabled: Boolean; { 132 }
    FSendDataThreadEnabled: Boolean; { 133 }
    FParserSelectRecordManager: TObject; { 134 }
    FDestructionQueue: TPersistentObjectList; { 138 }
    FOptimizedPackage: Integer; { 13C }
    FPackedMinimum: Single; { 140 }
    FPackedMaximum: Single; { 144 }
    FScriptChecksum: String; { 148 }
  end;


implementation

end.
