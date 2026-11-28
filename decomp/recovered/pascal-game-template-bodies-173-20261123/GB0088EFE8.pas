unit GB0088EFE8;
interface
type
  TE = (e0, e1, e2, e3, e4, e5, e6, e7, e8, e9, e10, e11, e12, e13, e14, e15, e16, e17, e18, e19, e20, e21, e22, e23, e24, e25, e26, e27, e28, e29, e30, e31, e32, e33, e34, e35, e36, e37, e38, e39);
  TR = 0..127;
  TSt = set of e0..e31;
  TX = class;
  TXArr = array[1..16] of TX;
  TX = class(TObject)
    FPad: array[0..33] of Integer;
    FStates: TSt;
    FPad2: array[0..20] of Integer;
    FDepth: Integer;
    FStack: TXArr;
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
    procedure M(S: TE); virtual;
  end;
var
  dep_008FB0DC: array[TE] of Cardinal;
procedure dep_004AFB6C(Cap: Cardinal); stdcall;
implementation
procedure dep_004AFB6C(Cap: Cardinal); stdcall; begin end;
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
procedure TX.M(S: TE);
begin
  if S in FStates then
  begin
    Exclude(FStates, S);
    if FDepth > 0 then
      FStack[FDepth].M(S)
    else
      dep_004AFB6C(dep_008FB0DC[S]);
  end;
end;
end.