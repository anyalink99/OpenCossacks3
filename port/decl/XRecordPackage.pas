unit XRecordPackage;
{$I oc3.inc}

{ Record packages of the native unit XRecordPackage (IDR segment _Unit207; unit name from the segment's TypeInfo
  records, Q-META12-1), declared by the sixteenth class witness route (class-metadata-witness-16) in place of the
  accepted XRecordPackage revision in the declarations group (decomp/recovered/pascal-game-template-bodies-XRecordPackage-20261204/XRecordPackage.pas):
  EXPackageRead and TXPackage's fields are that unit's declarations verbatim (TXPackage's Destroy override and all
  bodies stay in the accepted code layer), plus TXPackageWriter, the writer subclass without own fields whose VMT
  (InstanceSize $18, parent TXPackage) and constructor (IDR TXPackageWriter.Create 0x5B3D50) the game links in the
  same segment. Only the layout is described. }

interface

uses
  SysUtils;

type
  EXPackageRead = class(Exception);

  TXPackage = class(TObject)
  protected
    FTag: Cardinal;                           { 04 }
    FBuffer: array of Byte;                   { 08 }
    FPosition: Integer;                       { 0C }
    FReadPosition: Integer;                   { 10 }
    FBitAccumulator: Byte;                    { 14 }
    FBitMask: Byte;                           { 15 }
  end;

  TXPackageWriter = class(TXPackage)
  end;

implementation

end.
