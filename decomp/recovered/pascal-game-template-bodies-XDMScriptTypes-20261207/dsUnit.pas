unit dsUnit;

{ TDSUnit (VMT 0x519248, parent dsBase.TDSTypeBase, size 0x38) in its unit dsUnit: the class's segment is IDR's
  _Unit179, which holds no TypeInfo; the unit name follows coordinator decision Q-ANONJ2-1 (narrow YES, extension of
  B1): dsUnit is listed in the image's PACKAGEINFO (index 255), no IDR-named or otherwise evidenced segment carries
  it, the class name is T + the unit name, and the order agrees (IDR unit numbers 179 < 377 and code segments
  0x51929C < 0x534DD4 for _Unit179/_Unit377 as PACKAGEINFO 255 < 368 for dsUnit/dsManager).
  Own field (META13, ANONJ2/COORD.md): 34 the variables, a TDSBaseObjectList created by the constructor 0x51929C
  (TDSBaseObjectList.Create(Self, True, 1)), freed by Destroy 0x51934C, searched by 0x51938C (kinds 0/4). The name is
  descriptive. Methods are outside this description. }

interface

uses dsBase;

type
  TDSUnit = class(TDSTypeBase)
  private
    FVariables: TDSBaseObjectList;                      { 34 }
  end;

implementation

end.
