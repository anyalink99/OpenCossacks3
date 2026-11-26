unit GB004CBC20;
interface
type
TX = class;
TP = class(TObject)
  Pad: array[0..$58-4-1] of Byte;
  F58: TX;
  function dep_004C9D90: Integer;
  function dep_004C9D70(I: Integer): TX;
end;
TS = class(TObject)
  procedure dep_004CFD7C(P: TP);
end;
TL = class(TObject)
  procedure dep_0089E038(P: TP);
end;
TX = class(TObject)
  Pad: array[0..$5C-4-1] of Byte;
  F5C: TS;
  F60: TL;
  procedure V00; virtual; abstract;
  procedure V04; virtual; abstract;
  procedure V08; virtual; abstract;
  procedure V0C; virtual; abstract;
  procedure V10; virtual; abstract;
  procedure V14; virtual; abstract;
  procedure V18; virtual; abstract;
  procedure V1C; virtual; abstract;
  procedure V20; virtual; abstract;
  procedure V24; virtual; abstract;
  procedure V28; virtual; abstract;
  procedure V2C; virtual; abstract;
  procedure V30; virtual; abstract;
  procedure V34; virtual; abstract;
  procedure V38; virtual; abstract;
  procedure V3C; virtual; abstract;
  procedure V40; virtual; abstract;
  procedure V44; virtual; abstract;
  procedure V48; virtual; abstract;
  procedure V4C; virtual; abstract;
  procedure V50; virtual; abstract;
  procedure V54; virtual; abstract;
  procedure V58; virtual; abstract;
  procedure V5C; virtual; abstract;
  procedure V60; virtual; abstract;
  procedure V64; virtual; abstract;
  procedure V68; virtual; abstract;
  procedure V6C; virtual; abstract;
  procedure V70; virtual; abstract;
  procedure V74; virtual; abstract;
  procedure V78; virtual; abstract;
  procedure V7C; virtual; abstract;
  procedure V80; virtual; abstract;  procedure V84(O: TX); virtual; abstract;
  procedure V88; virtual; abstract;
  procedure V8C; virtual; abstract;
  procedure sub_004CBC20(P: TP; B: Boolean);
end;
implementation
function TP.dep_004C9D90: Integer; begin Result := 0; end;
function TP.dep_004C9D70(I: Integer): TX; begin Result := nil; end;
procedure TS.dep_004CFD7C(P: TP); begin end;
procedure TL.dep_0089E038(P: TP); begin end;
procedure TX.sub_004CBC20(P: TP; B: Boolean);
begin
  if (F60 <> nil) and (P.F58 = Self) then
  begin
    if F5C <> nil then
      F5C.dep_004CFD7C(P);
    F60.dep_0089E038(P);
    P.F58 := nil;
    if B then
    begin
      V88;
      while P.dep_004C9D90 > 0 do
        P.dep_004C9D70(0).V84(Self);
      V8C;
    end;
  end;
end;
end.
