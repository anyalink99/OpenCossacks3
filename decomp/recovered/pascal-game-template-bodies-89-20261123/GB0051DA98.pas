unit GB0051DA98;
interface
type
TRec8 = record A, B: Integer; end;
TS = set of 0..31;
TD00520980 = class(TObject)
  constructor dep_00520980(P1: TObject; X: TS; O: TObject; A, B: Integer; const R: TRec8);
end;
TD00520980C = class of TD00520980;
{$A-}
TX = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Byte;
  Pad11: array[0..$61-$11-1] of Byte;
  F61: TS;
  F65: TS;
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual;
  procedure V4; virtual; procedure V5; virtual; procedure V6; virtual; procedure V7; virtual;
  procedure V8; virtual; procedure V9; virtual; procedure V10; virtual; procedure V11; virtual;
  procedure V12; virtual;
  procedure V13(O: TObject); virtual;
  function dep_0051FC68(P: TObject): TObject;
  function sub_0051DA98(P1: TObject; P2: TS; A, B: Integer; R: TRec8): TObject;
end;
{$A+}
var dep_0051EE74: TD00520980C;
implementation
constructor TD00520980.dep_00520980(P1: TObject; X: TS; O: TObject; A, B: Integer; const R: TRec8); begin end;
procedure TX.V0; begin end; procedure TX.V1; begin end; procedure TX.V2; begin end; procedure TX.V3; begin end;
procedure TX.V4; begin end; procedure TX.V5; begin end; procedure TX.V6; begin end; procedure TX.V7; begin end;
procedure TX.V8; begin end; procedure TX.V9; begin end; procedure TX.V10; begin end; procedure TX.V11; begin end;
procedure TX.V12; begin end;
procedure TX.V13(O: TObject); begin end;
function TX.dep_0051FC68(P: TObject): TObject; begin Result := nil; end;
function TX.sub_0051DA98(P1: TObject; P2: TS; A, B: Integer; R: TRec8): TObject;
begin
  Result := nil;
  if (A <> 0) and ((F10 and 4) = 0) then
    if (P1 = nil) or (dep_0051FC68(P1) = nil) then begin
      Result := dep_0051EE74.dep_00520980(P1, (P2 + F61) - F65, Self, A, B, R);
      if Result <> nil then V13(Result);
    end;
end;
end.