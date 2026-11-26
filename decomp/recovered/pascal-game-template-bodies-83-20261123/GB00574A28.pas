unit GB00574A28;
interface
type
TR = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
end;
TI = class(TObject)
  Pad0: array[0..8-5] of Byte;
  F8: Integer;
  procedure dep_004C06C0;
end;
TD004C05A4 = class(TObject) constructor dep_004C05A4; end;
TD004C05A4C = class of TD004C05A4;
TD0089DD0C = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  constructor dep_0089DD0C;
  procedure dep_0089E0F0(N: Integer);
  function dep_0089DF30(K: Integer): TI;
  procedure dep_0089E030(K: Integer; O: TD004C05A4);
end;
TD0089DD0CC = class of TD0089DD0C;
TX = class(TObject)
  Pad0: array[0..$E8-5] of Byte;
  FE8: Pointer;
  FEC: Integer;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  procedure V17; virtual;
  procedure V18; virtual;
  procedure V19; virtual;
  procedure V20; virtual;
  procedure V21; virtual;
  procedure V22; virtual;
  procedure V23; virtual;
  procedure V24; virtual;
  procedure V25; virtual;
  procedure V26; virtual;
  procedure V27; virtual;
  procedure V28; virtual;
  procedure V29; virtual;
  procedure V30; virtual;
  procedure V31; virtual;
  procedure V32; virtual;
  procedure V33; virtual;
  procedure V34; virtual;
  procedure V35; virtual;
  procedure V36(P: Integer); virtual;
  procedure V37; virtual;
  procedure V38; virtual;
  procedure V39; virtual;
  procedure V40; virtual;
  procedure V41; virtual;
  procedure V42; virtual;
  procedure V43; virtual;
  procedure V44; virtual;
  procedure V45; virtual;
  procedure V46; virtual;
  function V47: TR; virtual;
  function sub_00574A28(P: Integer): Integer;
end;
var
  dep_0089D1DC: TD0089DD0CC;
  dep_004BF33C: TD004C05A4C;
procedure dep_004AFD84(H: Integer; M: Integer); stdcall;
procedure dep_004AFCDC;
implementation
procedure TI.dep_004C06C0; begin end;
constructor TD004C05A4.dep_004C05A4; begin end;
constructor TD0089DD0C.dep_0089DD0C; begin end;
procedure TD0089DD0C.dep_0089E0F0(N: Integer); begin end;
function TD0089DD0C.dep_0089DF30(K: Integer): TI; begin Result := nil; end;
procedure TD0089DD0C.dep_0089E030(K: Integer; O: TD004C05A4); begin end;
procedure TX.V0; begin end;
procedure TX.V1; begin end;
procedure TX.V2; begin end;
procedure TX.V3; begin end;
procedure TX.V4; begin end;
procedure TX.V5; begin end;
procedure TX.V6; begin end;
procedure TX.V7; begin end;
procedure TX.V8; begin end;
procedure TX.V9; begin end;
procedure TX.V10; begin end;
procedure TX.V11; begin end;
procedure TX.V12; begin end;
procedure TX.V13; begin end;
procedure TX.V14; begin end;
procedure TX.V15; begin end;
procedure TX.V16; begin end;
procedure TX.V17; begin end;
procedure TX.V18; begin end;
procedure TX.V19; begin end;
procedure TX.V20; begin end;
procedure TX.V21; begin end;
procedure TX.V22; begin end;
procedure TX.V23; begin end;
procedure TX.V24; begin end;
procedure TX.V25; begin end;
procedure TX.V26; begin end;
procedure TX.V27; begin end;
procedure TX.V28; begin end;
procedure TX.V29; begin end;
procedure TX.V30; begin end;
procedure TX.V31; begin end;
procedure TX.V32; begin end;
procedure TX.V33; begin end;
procedure TX.V34; begin end;
procedure TX.V35; begin end;
procedure TX.V36(P: Integer); begin end;
procedure TX.V37; begin end;
procedure TX.V38; begin end;
procedure TX.V39; begin end;
procedure TX.V40; begin end;
procedure TX.V41; begin end;
procedure TX.V42; begin end;
procedure TX.V43; begin end;
procedure TX.V44; begin end;
procedure TX.V45; begin end;
procedure TX.V46; begin end;
function TX.V47: TR; begin Result := nil; end;
procedure dep_004AFD84(H: Integer; M: Integer); stdcall; begin end;
procedure dep_004AFCDC; begin end;
function TX.sub_00574A28(P: Integer): Integer;
var
  SA: Pointer absolute Self;
begin
  if FE8 = nil then
    FE8 := dep_0089D1DC.dep_0089DD0C;
  if TD0089DD0C(FE8).FC < V47.FC then
    TD0089DD0C(FE8).dep_0089E0F0(V47.FC);
  if TD0089DD0C(FE8).dep_0089DF30(FEC) = nil then
    TD0089DD0C(FE8).dep_0089E030(FEC, dep_004BF33C.dep_004C05A4);
  if TD0089DD0C(FE8).dep_0089DF30(FEC).F8 = 0 then begin
    TD0089DD0C(FE8).dep_0089DF30(FEC).dep_004C06C0;
    dep_004AFD84(TD0089DD0C(FE8).dep_0089DF30(FEC).F8, $1300);
    try
      V36(P);
    finally
      dep_004AFCDC;
    end;
  end;
  Result := TD0089DD0C(FE8).dep_0089DF30(FEC).F8;
end;
end.
