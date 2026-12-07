unit XBrush;
{ XManager revision companion (wave 14 ANON17): the brush records of the types-only native unit between
  XObjectCollection and XCover (IDR _Unit334: the three tkRecord TypeInfo records 0x574270, 0x5742A0, 0x5742C8 and the
  unit's empty initialization/finalization 0x5742F0/0x574320, nothing else). The unit name XBrush is an attribution,
  not a proof: it is the PACKAGEINFO unit name matching the records' TXBrush* names among the units the startup table
  leaves unnamed (delphi-unit-startup-table-20261126).

  Record names are the native TypeInfo names; sizes and managed members are those of the native TypeInfo records.
  Members typed from the native accesses (TXEditManager's methods on its fields +$6C/+$1A4/+$1B4, which copy the
  brush records); where one access width is the only evidence the member gets the simplest type of that width
  (coordinator decision 2026-12-08 (A): "type from access width; no stronger evidence"). Member names are offset
  names (not evidenced).

  TXBrushPickInfo is the 196-byte record that TXEditorBrush (XEditorBrushes) keeps at +$14C and TXEditManager copies
  whole into its field +$1F0 (rep movsd 49 dwords); its home unit is not evidenced (unmanaged: no TypeInfo) and it
  is declared here next to the other brush records. }
interface
uses OSWVectorTypes, OSWGeometryBB;
type
  TXBrushGameObject = record
    F00: String;                 { +00 TXEditManager +$6C, passed with +$70 to the object placement call }
    F04: String;                 { +04 }
    F08: TAffineVector;          { +08 lea (TXEditManager +$74) }
    F14: Integer;                { +14..+2C: dword loads pushed (0x73EC76..0x73ECA0), dword stores in Create; type from access width; no stronger evidence }
    F18: Integer;
    F1C: Integer;
    F20: Integer;
    F24: Integer;
    F28: Integer;
    F2C: Integer;
    F30: Integer;                { +30 compared with 0 and passed to 0x78FEC0; type from access width; no stronger evidence }
  end;

  TXBrushDecalPaint = record
    F00: String;
    F04: Integer;                { +04..+0C: dword loads copied into TXEventDecalPaint +$0C..+$14; type from access width; no stronger evidence }
    F08: Integer;
    F0C: Integer;
  end;

  TXBrushPatternPaint = record
    F00: String;
  end;

  TXBrushPickInfo = record
    F00: Byte;                   { mode: byte stores 0..3, compared with 0 }
    F01: Byte;                   { byte stores from typed byte constants }
    F04: Integer;                { dword stores of the 0x743E24 result; type from access width; no stronger evidence }
    FBox: THmgBoundingBox;       { +08: 128-B corner block copied whole }
    F88: TAffineVector;          { +88..+C3: five vectors (dword stores 0x743D0E.., lea in TXEditManager) }
    F94: TAffineVector;
    FA0: TAffineVector;
    FAC: TAffineVector;
    FB8: TAffineVector;
  end;

implementation
end.
