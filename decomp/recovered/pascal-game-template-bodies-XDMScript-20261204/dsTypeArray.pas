unit dsTypeArray;

{ TDSTypeArray (VMT 0x517F98, parent dsBase.TDSTypeBase, size 0x40) in its unit dsTypeArray: the class's segment is
  IDR's _Unit176, which holds no TypeInfo; the unit name follows coordinator decision Q-ANONJ2-1 (narrow YES):
  dsTypeArray is listed in the image's PACKAGEINFO (index 244), no IDR-named or otherwise evidenced segment carries it,
  the class name is T + the unit name, and the order of the three units named by that rule agrees (IDR unit numbers
  176 < 179 < 377 and code segments 0x517FD4 < 0x51929C < 0x534DD4 for TDSTypeArray/TDSUnit/TDSManager, as
  PACKAGEINFO 244 < 255 < 368 for dsTypeArray/dsUnit/dsManager).
  Own fields, evidenced by the size function 0x5185BC (VMT slot 2: Result := element.Size * (38 - 34 + 1)): 34 the
  low and 38 the high bound (Integers), 3C the element type (its virtual size is called; the script lifecycle routines
  test it with the type predicates of dsBase). Names are descriptive. Methods are outside this description. }

interface

uses dsBase;

type
  TDSTypeArray = class(TDSTypeBase)
  private
    FLow: Integer;                                      { 34 }
    FHigh: Integer;                                     { 38 }
    FElementType: TDSTypeBase;                          { 3C }
  public
    property ElementType: TDSTypeBase read FElementType;
  end;

implementation

end.
