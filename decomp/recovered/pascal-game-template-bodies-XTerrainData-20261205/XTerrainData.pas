unit XTerrainData;

{ Source revision of XTerrainData (wave 13, TERRAIN): two accepted bodies in their real unit, so that the layer's
  compile numbers the unit's anonymous types like the native unit: TXTerrainData.Destroy 0x82EA30 (round 315,
  GB0082EA30_OUT2.TXTerrainData.Destroy, 208 B) and the material library compaction routine 0x82DB18 (round 118,
  GB0082DB18.TX.sub_0082DB18; a unit routine of the interface, called from 0x739326 of another unit).

  Native unit (RTTI region 0x82D3E8..0x82DAB4, code 0x82DAB4..0x832BEC): Delphi 7 numbers a unit's anonymous types in
  declaration order; every class declaration takes one number before its fields, a typed constant of an anonymous
  managed array type takes one number and emits no TypeInfo record (its finalization passes the element TypeInfo and
  the element count), and the implementation section starts with one number of its own (DCC32 7.0/7.1 oracle, wave 13
  TERRAIN lab terr_oracle.py). Native evidence, in declaration order:
  * the typed constant TerrainSizeNames (.1): its thirteen AnsiString literals '1024' .. '32' are the first bytes of
    the unit (0x82D3E8..0x82D480, directly before TXTerrainSet's VMT; the oracle places a typed constant's literals
    there only when it is declared before the classes), its thirteen cells are DATA 0x8FA728..0x8FA75C, and the unit
    finalization 0x832B9C finalizes exactly them (FinalizeArray(@0x8FA728, TypeInfo(String), 13)); no code reads it.
    The Cossacks 3 editor has the same constant at the same place (literals 0x9A8C54.., cells 0xA2ED84, finalization
    site 0x9AE655; editor-typed-ansistrings-20261128). Identifier not evidenced (descriptive name, owner decision
    Q-DATA9-1); value, type and placement are proved by the compile. The unit's other typed constant (SignedSteps,
    DATA 0x8FA718, array of ShortInt) is unmanaged, takes no number and is outside this description.
  * the classes TXTerrainSet (.2, VMT 0x82D4CC), TXTerrainSetLibrary (.3, VMT 0x82D684) and TXTerrainData (.4, VMT
    0x82DA18) in VMT order;
  * TXTerrainData's six two-level grids (.5/.6 at 14 .. .15/.16 at 34; InitTable 0x82DA22);
  * the implementation section (.17) and the local `array of Integer` of sub_0082DB18 (.18, 0x82DA90).
  Without the typed constant the oracle numbers the grids .4 .. .15 and the local .17; with it, .5 .. .16 and .18,
  as the native unit.

  TXTerrainSet: fields of class-metadata-witness-23's declaration (published properties of TypeInfo 0x82D4F0 and
  the installed getters; FMaterialLibrary typed with its nearest declarable ancestor, owner decision B2) and the two
  static methods the routine calls (boundaries 0x82E3DC: the tile block count FTileBlocks.Count; 0x82E2F4: the
  tile block by index). TXTerrainSetLibrary is a type stub (owner decision Q-META6-1 A; parent
  TPersistentObjectList, TypeInfo 0x82D6EC). TXTerrainData: round 315's layout (size 0x68), the grid element
  records of round 234 (named records without managed fields: no TypeInfo, element type nil natively), TTile's
  sixteen bytes at 8 declared flat. The element classes TXCliffProxy / TXWaterProxy and the routine's borrowed views
  stay in the companion units GB0082EA30_OUT2 and GB0082DB18 (round 315's and round 118's declarations). Behavior and
  source-edit tests: pending. }

interface

uses
  Classes, OSWPersistentClasses, GB0082EA30_OUT2, GB0082DB18;

const
  { the thirteen terrain sizes (identifier not evidenced; value, type and placement proved by the compile, owner
    decision Q-DATA9-1) }
  TerrainSizeNames: array[0..12] of string = ('1024', '768', '512', '384', '320', '256', '224', '192', '160', '128',
    '96', '64', '32');

type
  TXTerrainSet = class(TObject)
  private
    FSetName: string;                            { 04 }
    FDefaultIndex: Integer;                      { 08 }
    FMaterialLibrary: TOSWCadenceAbleComponent;  { 0C TOSWMaterialLibrary }
    FTileBlocks: TPersistentObjectList;          { 10 }
    FCliffBlockSets: TPersistentObjectList;      { 14 }
    FNULLTileBlock: TE;                          { 18 TXTileBlock }
    FNULLCliffBlockSet: TObject;                 { 1C TXCliffBlockSet }
  public
    function dep_0082E3DC: Integer;              { tile block count }
    function dep_0082E2F4(I: Integer): TE;       { tile block by index }
  end;

  TXTerrainSetLibrary = class(TPersistentObjectList)
  end;

  { TXTerrainData grid elements }
  TTile = record
    Material: Integer;
    Flag: Byte;
    X, Y, Z, W: Single;
  end;
  TBlock = record
    A, B: Integer;
    Valid: Boolean;
  end;
  TCell = packed record
    A, B, C: Integer;
    Dirty: Boolean;
  end;

  TXTerrainData = class(TObject)
  private
    FWidth: Integer;                                     { 04 }
    FHeight: Integer;                                    { 08 }
    FBlockSize: Integer;                                 { 0C }
    F10: Integer;
    FTiles: array of array of TTile;                     { 14 }
    FHeights: array of array of Single;                  { 18 }
    FBlocks: array of array of TBlock;                   { 1C }
    FCells: array of array of TCell;                     { 20 }
    F24: Integer;
    F28: Integer;
    F2C: Boolean;
    FCliffs: array of array of TXCliffProxy;             { 30 }
    FWaters: array of array of TXWaterProxy;             { 34 }
    F38: Int64;
    F40: Int64;
    FBuffer: Pointer;                                    { 48, FreeMem in Destroy }
    F4C: Boolean;
    F50: Integer;
    F54: Boolean;
    FList: TObject;                                      { 58, created in Create }
    F5C: Integer;
    F60: Integer;
    F64: Integer;
    procedure dep_00832758;                              { fires the change event }
  public
    destructor Destroy; override;
  end;

procedure sub_0082DB18(Lib: TOb; P1: TXTerrainSet; P2: TQ);

implementation

var dep_004229D8: TSLC;
var dep_004A8D5C: TILC;
var dep_004E9064: TObC;

function TXTerrainSet.dep_0082E3DC: Integer; begin Result := 0; end;
function TXTerrainSet.dep_0082E2F4(I: Integer): TE; begin Result := nil; end;
procedure TXTerrainData.dep_00832758; begin end;
function dep_0082DAB4(E: TE; P: TXTerrainSet): Boolean; begin Result := False; end;

procedure sub_0082DB18(Lib: TOb; P1: TXTerrainSet; P2: TQ);
var SA: Pointer absolute Lib; PA: Pointer absolute P1; QA: Pointer absolute P2; N: Integer; SL: TSL; IL: TIL; Map: array of Integer; I, J: Integer; O: TOb;
begin
if (Lib <> nil) and (P1 <> nil) then
begin
  SetLength(Map, Lib.F34.dep_00425DDC + 1);
  for I := 0 to Lib.F34.dep_00425DDC - 1 do Map[I] := -1;
  N := 0;
  SL := dep_004229D8.dep_00404544;
  IL := dep_004A8D5C.dep_004AA4E4;
  for I := 0 to P1.dep_0082E3DC - 1 do
    if P1.dep_0082E2F4(I) <> nil then
      case P1.dep_0082E2F4(I).FC of
        0: begin
          J := P1.dep_0082E2F4(I).F8;
          if J < Lib.F34.dep_00425DDC then
          begin
            IL.dep_004AA56C(J);
            SL.Add(Lib.F34.dep_004F0BE4(J).F10);
            P1.dep_0082E2F4(I).F8 := N;
            Inc(N);
          end;
        end;
        1: begin
          J := P1.dep_0082E2F4(I).F4;
          if J < Lib.F34.dep_00425DDC then
          begin
            if Map[J] = -1 then
            begin
              IL.dep_004AA56C(J);
              SL.Add(Lib.F34.dep_004F0BE4(J).F10);
              Map[J] := N;
              Inc(N);
            end;
            P1.dep_0082E2F4(I).F4 := Map[J];
            J := P1.dep_0082E2F4(I).F8;
            if J < Lib.F34.dep_00425DDC then
            begin
              IL.dep_004AA56C(J);
              SL.Add(Lib.F34.dep_004F0BE4(J).F10);
              P1.dep_0082E2F4(I).F8 := N;
              Inc(N);
            end;
          end;
        end;
      end;
  for I := 0 to P2.FC - 1 do
    if P2.F8^[I] <> nil then
      if not dep_0082DAB4(TE(P2.F8^[I]), P1) then
        case TE(P2.F8^[I]).FC of
          0: begin
            J := TE(P2.F8^[I]).F8;
            if J < Lib.F34.dep_00425DDC then
            begin
              IL.dep_004AA56C(J);
              TE(P2.F8^[I]).F8 := N;
              SL.Add(Lib.F34.dep_004F0BE4(J).F10);
              Inc(N);
            end;
          end;
          1: begin
            J := TE(P2.F8^[I]).F4;
            if J < Lib.F34.dep_00425DDC then
            begin
              if Map[J] = -1 then
              begin
                IL.dep_004AA56C(J);
                TE(P2.F8^[I]).F4 := N;
                SL.Add(Lib.F34.dep_004F0BE4(J).F10);
                Map[J] := N;
                Inc(N);
              end;
              P1.dep_0082E2F4(I).F4 := Map[J];
              J := TE(P2.F8^[I]).F8;
              if J < Lib.F34.dep_00425DDC then
              begin
                IL.dep_004AA56C(J);
                TE(P2.F8^[I]).F8 := N;
                SL.Add(Lib.F34.dep_004F0BE4(J).F10);
                Inc(N);
              end;
            end;
          end;
        end;
  O := dep_004E9064.dep_004F0DF4(Lib);
  O.dep_004F0ED4(Lib.F34);
  for I := 0 to IL.F8 - 1 do
    if I < Lib.F34.dep_00425DDC then
      if IL.dep_004AA618(I) < O.F34.dep_00425DDC then
        Lib.F34.dep_004F0BDC(I, O.F34.dep_004F0BE4(IL.dep_004AA618(I)));
  O.F34.dep_00425D38;
  O.Free;
  for I := 0 to IL.F8 - 1 do
    if I < Lib.F34.dep_00425DDC then
      Lib.F34.dep_004F0BE4(I).dep_004F0798(SL.Get(I));
  SL.Free;
  IL.Free;
  Map := nil;
end;
end;

destructor TXTerrainData.Destroy;
begin
  dep_00832758;
  SetLength(FTiles, 0);
  SetLength(FHeights, 0);
  SetLength(FBlocks, 0);
  SetLength(FCells, 0);
  SetLength(FCliffs, 0);
  SetLength(FWaters, 0);
  FList.Free;
  if FBuffer <> nil then
    FreeMem(FBuffer);
  inherited Destroy;
end;

end.
