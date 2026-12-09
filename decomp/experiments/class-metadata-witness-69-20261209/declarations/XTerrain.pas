unit XTerrain;
{ XManager revision companion (wave 14 ANON17): the 20-byte terrain cell record that TXEditManager holds twice (+$C0
  and +$18C) and passes by reference to the XTerrain routine 0x80EF04 (from +$C0) and to its own setter 0x73EE34
  (from +$18C, a const record parameter copied by five movsd). Field widths and signedness are those of the accepted
  view TPRec of 0x80EF04 (game-template-bodies-115, GB0080EF04): three SmallInts, two Bytes, a ShortInt, two Bytes,
  then two Integers at +$0C/+$10 (natural alignment, no explicit pad); TXEditManager.Create (0x73D975..0x73D9BD)
  initialises exactly these members. Names descriptive (offset names): the native type name is not evidenced and
  the record has no TypeInfo (unmanaged). The rest of the unit is outside this description. }
interface

uses OSWObjects;
type
  TXTerrainCellInfo = record
    F00, F02, F04: SmallInt;
    F06, F07: Byte;
    F08: ShortInt;
    F09, F0A: Byte;
    F0C, F10: Integer;
  end;
type
  { type stub; layout declared elsewhere or pending (RTTI unit name XTerrain): no unit declaration (the template-bodies harness views GB00755010 / GB00810B70_CL3 are no unit). }
  TXTerrain = class(TOSWDummyCube);


implementation
end.
