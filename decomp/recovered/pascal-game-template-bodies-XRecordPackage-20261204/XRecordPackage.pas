unit XRecordPackage;

{ Source revision of GB005B3DA0 (game-template-bodies-96-20261123): TXPackage.Destroy in the real unit
  XRecordPackage. The unit's types in their native order: the exception class EXPackageRead, the packet TXPackage
  (VMT 0x5B3C90, size 0x18, parent TObject, InitTable: the buffer at 08) and TXPackageWriter (VMT 0x5B3CF8; it adds
  no field and is not needed by this body). Delphi 7 numbers a unit's anonymous types in declaration order, one
  number per class and per anonymous dynamic-array level: EXPackageRead is `.1`, TXPackage `.2` and its buffer type
  `array of Byte` `.3` (0x5B3C1C, unit XRecordPackage), which this body finalizes.

  EXPackageRead (parent Exception, size 0x0C, no fields of its own) is not linked in Cossacks 3: no routine of the
  game or of the Cossacks 3 editor raises it, so both linkers dropped it, and both keep the gap it leaves before
  TXPackage's `.3`. Other builds of the same engine unit link it immediately before TXPackage (owner decision
  Q-ANONF-1; VMTs in the module README): Real Warfare editor 0x5E8AA0 and engine 0x5C8A3C, Eador: Masters of the
  Broken World eador_mbw.dll 0x596014, XIII Century editor 0x5E05E0 (and Imperium imperium.dll, wave-12 survey).

  Layout (the accepted packet views TXPackageView / TPacketWire and the unit's own code): Tag 04 (Cardinal),
  Buffer 08 (the 14-byte packet header and the payload), Position 0C (write position), ReadPosition 10 (read
  position, -1 after a reset for reading), BitAccumulator 14 and BitMask 15 (the bit-field reader/writer). Nothing
  in the unit touches 16..17: they are the instance's alignment padding (size 0x18). }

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
  public
    destructor Destroy; override;
  end;

implementation

destructor TXPackage.Destroy;
begin
  FBuffer := nil;
  inherited Destroy;
end;

end.
