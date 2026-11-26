unit GB007C501C;
//SYM TX.sub_007C501C
interface
type
TR24 = record A: array[0..5] of Integer; end;
TRC = record A, B, C: Integer; end;
PRC = ^TRC;
TRP = record Pad: array[0..11] of Byte; FC: TRC; end;
PRP = ^TRP;
TOb = class(TObject)
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  procedure V3; virtual; abstract;
  procedure V4; virtual; abstract;
  procedure V5; virtual; abstract;
  procedure V6; virtual; abstract;
  procedure V7; virtual; abstract;
  procedure V8; virtual; abstract;
  procedure V9; virtual; abstract;
  procedure V10; virtual; abstract;
  procedure V11; virtual; abstract;
  procedure V12; virtual; abstract;
  procedure V13; virtual; abstract;
  procedure V14; virtual; abstract;
  procedure V15; virtual; abstract;
  procedure V16; virtual; abstract;
  procedure V17; virtual; abstract;
  procedure V18; virtual; abstract;
  procedure V19; virtual; abstract;
  procedure V20; virtual; abstract;
  procedure V21; virtual; abstract;
  procedure V22; virtual; abstract;
  procedure V23(var L: TR24); virtual; abstract;
  function dep_004CC288: Integer;
end;
TA = class(TObject) procedure dep_00569BAC(var A: TRP; var B: TRC); end;
TX = class(TObject)
  Pad0: array[0..$A4-5] of Byte;
  FA4: TA;
  function dep_004C9D90: Integer;
  function dep_004C9D70(I: Integer): TOb;
  procedure sub_007C501C(P: PRP);
end;
procedure dep_004C4F4C(var L: TR24; V: Integer);
procedure dep_004C4DD8(var A: TRP; const B: TR24);
implementation
function TOb.dep_004CC288: Integer; begin Result := 0; end;
procedure TA.dep_00569BAC(var A: TRP; var B: TRC); begin end;
function TX.dep_004C9D90: Integer; begin Result := 0; end;
function TX.dep_004C9D70(I: Integer): TOb; begin Result := nil; end;
procedure dep_004C4F4C(var L: TR24; V: Integer); begin end;
procedure dep_004C4DD8(var A: TRP; const B: TR24); begin end;
procedure TX.sub_007C501C(P: PRP);
var L: TR24; I: Integer; X: TOb;
begin
  FA4.dep_00569BAC(P^, PRC(Integer(P) + $C)^);
  for I := 1 to dep_004C9D90 - 1 do begin
    X := dep_004C9D70(I);
    X.V23(L);
    dep_004C4F4C(L, X.dep_004CC288);
    dep_004C4DD8(P^, L);
  end;
end;
end.
