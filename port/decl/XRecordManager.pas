unit XRecordManager;
{$I oc3.inc}

{ Wave 2 (class-metadata-witness-202-20261214, Niotid): declared class layouts; methods stay native. }

interface

uses OSWPersistentClasses, XLanManager, XRecordPackage, XStateMachine;

type

  { Wave 2 (class-metadata-witness-202-20261214, Niotid): detached TypeInfo unit. }
  TXRecordManager = class(TXLanManager)
  private
    FField0695: Byte; { F0 }
    FField0328: Byte; { F1 }
    FWriter: TXPackageWriter; { F4 }
    FField0669: TPersistentObjectList; { F8 }
    FField0684: TPersistentObjectList; { FC }
    FRecordPackagesCursor: Integer; { 100 }
    FField0680: Double; { 108 }
    FField0604: array[0..1] of Integer; { 110 }
    FField0206: TXPackageWriter; { 118 }
    FCustomMachine: TXStateMachine; { 11C }
    FField0203: TObject; { 120 }
    FField0204: Byte; { 124 }
    FField0205: TObject; { 128 }
    FField0679: Integer; { 12C }
    FField0681: Boolean; { 130 }
    FField0682: Boolean; { 131 }
    FField0683: Boolean; { 132 }
    FField0766: Boolean; { 133 }
    FParserSelectRecordManager: TObject; { 134 }
    FField0224: TPersistentObjectList; { 138 }
    FField0563: Integer; { 13C }
    FField0577: Single; { 140 }
    FField0576: Single; { 144 }
    FField0753: String; { 148 }
  end;


implementation

end.
