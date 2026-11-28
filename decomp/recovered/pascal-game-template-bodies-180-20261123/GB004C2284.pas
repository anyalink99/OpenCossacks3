unit GB004C2284;
interface
type
  TPF = (pfDevice, pf1bit, pf4bit, pf8bit, pf15bit, pf16bit, pf24bit, pf32bit, pfCustom);
  TRect = record Left, Top, Right, Bottom: Integer; end;
  TPB = class(TObject)
    procedure P0; virtual;
    procedure P4; virtual;
    procedure Assign(Source: TPB); virtual;
    procedure VC; virtual;
    procedure V10; virtual;
    procedure V14; virtual;
    procedure V18; virtual;
    procedure V1C; virtual;
    function GetHeight: Integer; virtual;
    procedure V24; virtual;
    procedure V28; virtual;
    function GetWidth: Integer; virtual;
    procedure V30; virtual;
    procedure SetHeight(V: Integer); virtual;
    procedure V38; virtual;
    procedure V3C; virtual;
    procedure SetWidth(V: Integer); virtual;
  end;
  TC0043047C = class(TPB)
  end;
  TCv = class(TObject)
    procedure dep_004325F0(X, Y: Integer; G: TC0043047C);
    procedure dep_004328B8(const R: TRect; G: TC0043047C);
  end;
  TC0043087C = class(TC0043047C)
    constructor dep_00437030;
    function dep_004376EC: TPF;
    procedure dep_004386F4(V: TPF);
    function dep_00437600: TCv;
  end;
  TC004C1FAC = class(TPB)
    F4: Pointer;
    F8, FC, F10: Integer;
    procedure dep_004C2458(B: TC0043087C);
    procedure dep_004C2528(B: TC0043087C);
    procedure Assign(Source: TPB); override;
  end;
function dep_004236A8(L, T, R, B: Integer): TRect;
implementation
procedure TPB.P0; begin end;
procedure TPB.P4; begin end;
procedure TPB.Assign(Source: TPB); begin end;
procedure TPB.VC; begin end;
procedure TPB.V10; begin end;
procedure TPB.V14; begin end;
procedure TPB.V18; begin end;
procedure TPB.V1C; begin end;
function TPB.GetHeight: Integer; begin end;
procedure TPB.V24; begin end;
procedure TPB.V28; begin end;
function TPB.GetWidth: Integer; begin end;
procedure TPB.V30; begin end;
procedure TPB.SetHeight(V: Integer); begin end;
procedure TPB.V38; begin end;
procedure TPB.V3C; begin end;
procedure TPB.SetWidth(V: Integer); begin end;
procedure TCv.dep_004325F0(X, Y: Integer; G: TC0043047C); begin end;
procedure TCv.dep_004328B8(const R: TRect; G: TC0043047C); begin end;
constructor TC0043087C.dep_00437030; begin end;
function TC0043087C.dep_004376EC: TPF; begin Result := pfDevice; end;
procedure TC0043087C.dep_004386F4(V: TPF); begin end;
function TC0043087C.dep_00437600: TCv; begin Result := nil; end;
procedure TC004C1FAC.dep_004C2458(B: TC0043087C); begin end;
procedure TC004C1FAC.dep_004C2528(B: TC0043087C); begin end;
function dep_004236A8(L, T, R, B: Integer): TRect; begin end;
procedure TC004C1FAC.Assign(Source: TPB);
var
  L: TC0043087C;
begin
  if Source = nil then
  begin
    F10 := 0;
    F8 := 0;
    FC := 0;
    if F4 <> nil then
    begin
      FreeMem(F4);
      F4 := nil;
    end;
  end
  else if Source is TC004C1FAC then
  begin
    with TC004C1FAC(Source) do
    begin
      Self.F10 := F10;
      Self.F8 := F8;
      Self.FC := FC;
      ReallocMem(Self.F4, Self.F10);
      Move(F4^, Self.F4^, Self.F10);
    end;
  end
  else if Source is TC0043047C then
  begin
    if (Source is TC0043087C) and (TC0043087C(Source).dep_004376EC in [pf24bit, pf32bit]) and (Source.GetWidth and 3 = 0) then
    begin
      with TC0043087C(Source) do
        if dep_004376EC = pf24bit then
          Self.dep_004C2458(TC0043087C(Source))
        else
          Self.dep_004C2528(TC0043087C(Source));
    end
    else
    begin
      L := TC0043087C.dep_00437030;
      try
        L.dep_004386F4(pf24bit);
        L.SetHeight(Source.GetHeight);
        if Source.GetWidth and 3 = 0 then
        begin
          L.SetWidth(Source.GetWidth);
          L.dep_00437600.dep_004325F0(0, 0, TC0043047C(Source));
        end
        else
        begin
          L.SetWidth((Source.GetWidth and $FFFC) + 4);
          L.dep_00437600.dep_004328B8(dep_004236A8(0, 0, L.GetWidth, L.GetHeight), TC0043047C(Source));
        end;
        dep_004C2458(L);
      finally
        L.Free;
      end;
    end;
  end
  else
    inherited Assign(Source);
end;

end.
