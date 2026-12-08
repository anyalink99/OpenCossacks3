unit dsTypeClass;

{ Classes of the native unit dsTypeClass (PACKAGEINFO unit of the class name; the unit name is not in the image
  otherwise, COORDINATOR 2026-12-07 Q-ANONJ2-1) declared by the fifty-second class witness route
  (class-metadata-witness-52, CLS19). Only the layout is described: the methods stay native. }

interface

uses dsBase;

type
{$A-}
  { Fifty-second route: the class type of the script compiler (descriptive names). Its own methods store a byte at
    $60 and dwords at the unaligned offsets $61 and $65, so the unit was compiled without field alignment: the
    directive $A- for this class only (COORDINATOR 2026-12-08: the narrowest natural form that reproduces the layout;
    precedent TDSToken in dsCommon). }
  TDSTypeClass = class(TDSTypeCompileBase)
  private
    FAlignment: Byte;                            { 60 }
    FIncludeFlags: Integer;                      { 61 }
    FExcludeFlags: Integer;                      { 65 }
  end;
{$A+}

implementation

end.
