unit GB005A1470;
interface
type
TD008986C0 = class(TObject)
  constructor dep_008986C0;
end;
TD008986C0C = class of TD008986C0;
TT = class(TObject)
  procedure dep_004ED970(P: TObject);
end;
TS = class(TObject)
  Pad0: array[0..187] of Byte;
  FC0: TT;
  Pad1: array[0..23] of Byte;
  FDC: TT;
  Pad2: array[0..3] of Byte;
  FE4: TT;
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
  procedure V14(B: Boolean); virtual;
  procedure dep_0058253C(I: Integer);
  procedure dep_00582564(I: Integer);
  procedure dep_0058449C(I: Integer);
  procedure dep_0058257C(B: Boolean);
end;
TV005A1470 = class(TObject)
  Pad0: array[0..187] of Byte;
  FC0: TS;
  procedure sub_005A1470(A: Integer);
end;
var dep_00894E68: TD008986C0C;
procedure dep_0089917C(P0: TObject; P1: Integer);
function dep_008990A4(P0: TObject; P1: Integer): TObject;
function dep_00895DFC(P0: TObject; var P1; const P2: AnsiString): Boolean;
function dep_00895E58(P0: TObject; var P1; const P2: AnsiString): Boolean;
function dep_008959F8(P0: TObject; const P1: AnsiString): TObject;
implementation
constructor TD008986C0.dep_008986C0; begin end;
procedure TT.dep_004ED970(P: TObject); begin end;
procedure TS.V0; begin end;
procedure TS.V1; begin end;
procedure TS.V2; begin end;
procedure TS.V3; begin end;
procedure TS.V4; begin end;
procedure TS.V5; begin end;
procedure TS.V6; begin end;
procedure TS.V7; begin end;
procedure TS.V8; begin end;
procedure TS.V9; begin end;
procedure TS.V10; begin end;
procedure TS.V11; begin end;
procedure TS.V12; begin end;
procedure TS.V13; begin end;
procedure TS.V14(B: Boolean); begin end;
procedure TS.dep_0058253C(I: Integer); begin end;
procedure TS.dep_00582564(I: Integer); begin end;
procedure TS.dep_0058449C(I: Integer); begin end;
procedure TS.dep_0058257C(B: Boolean); begin end;
procedure dep_0089917C(P0: TObject; P1: Integer); begin end;
function dep_008990A4(P0: TObject; P1: Integer): TObject; begin Result := nil; end;
function dep_00895DFC(P0: TObject; var P1; const P2: AnsiString): Boolean; begin Result := False; end;
function dep_00895E58(P0: TObject; var P1; const P2: AnsiString): Boolean; begin Result := False; end;
function dep_008959F8(P0: TObject; const P1: AnsiString): TObject; begin Result := nil; end;
procedure TV005A1470.sub_005A1470(A: Integer);
var I: Integer; B: Boolean; L: TD008986C0; N: TObject;
begin
  L := dep_00894E68.dep_008986C0;
  dep_0089917C(L, A);
  N := dep_008990A4(L, 0);
  if N <> nil then begin
    I := 50;
    dep_00895E58(N, I, 'size');
    FC0.dep_0058253C(I);
    I := 50;
    dep_00895E58(N, I, 'numsecs');
    FC0.dep_00582564(I);
    I := 50;
    dep_00895E58(N, I, 'seed');
    FC0.dep_0058449C(I);
    B := True;
    dep_00895DFC(N, B, 'autoztest');
    FC0.dep_0058257C(B);
    B := True;
    dep_00895DFC(N, B, 'visible');
    FC0.V14(B);
    FC0.FE4.dep_004ED970(dep_008959F8(N, 'imgglow'));
    FC0.FDC.dep_004ED970(dep_008959F8(N, 'imgrays'));
    FC0.FC0.dep_004ED970(dep_008959F8(N, 'imgsecondaries'));
  end;
  L.Free;
end;
end.
