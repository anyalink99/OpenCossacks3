unit GB0080EE48;
interface
type
TR = record A, B, C, D: Integer; end;
TQ = class(TObject)
  procedure dep_007793EC(P1: Integer; P2: Byte; X, Y: Single; const R: TR; A, B: Byte; C: Single);
end;
TW = class(TObject)
  procedure dep_0083171C(I1, I2: Integer; A, B: Byte; P1: Integer; const R: TR; P2: Byte; C: Single);
end;
TZ = class(TObject)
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
  procedure V23; virtual; abstract;
  procedure V24; virtual; abstract;
  procedure V25; virtual; abstract;
  procedure V26; virtual; abstract;
  procedure V27; virtual; abstract;
  procedure V28; virtual; abstract;
  procedure V29; virtual; abstract;
  procedure V30; virtual; abstract;
  procedure V31; virtual; abstract;
  procedure V32; virtual; abstract;
  procedure V33; virtual; abstract;
  procedure V34; virtual; abstract;
  procedure V35; virtual; abstract;
  procedure V36; virtual; abstract;
  procedure V37; virtual; abstract;
  procedure V38; virtual; abstract;
  procedure V39; virtual; abstract;
  procedure V40; virtual; abstract;
end;
TV0080EE48 = class(TObject)
  Pad0: array[0..$C8-5] of Byte;
  FC8: TW;
  FCC: TZ;
  Pad1: array[0..$D4-$D0-1] of Byte;
  FD4: Integer;
  FD8: Integer;
  Pad2: array[0..$E8-$DC-1] of Byte;
  FE8: TQ;
  procedure sub_0080EE48(P1: Integer; P2: Byte; X, Y: Single; R: TR; A, B: Byte; C: Single);
end;
function dep_004A6AA0(S: Single): Integer;
implementation
procedure TQ.dep_007793EC(P1: Integer; P2: Byte; X, Y: Single; const R: TR; A, B: Byte; C: Single); begin end;
procedure TW.dep_0083171C(I1, I2: Integer; A, B: Byte; P1: Integer; const R: TR; P2: Byte; C: Single); begin end;
function dep_004A6AA0(S: Single): Integer; begin Result := 0; end;
procedure TV0080EE48.sub_0080EE48(P1: Integer; P2: Byte; X, Y: Single; R: TR; A, B: Byte; C: Single);
var I1, I2: Integer;
begin
  while False and (@P2 = nil) do ;
  P1 := P1;
  P1 := P1;
  P1 := P1;
  P1 := P1;
  FE8.dep_007793EC(P1, P2, X, Y, R, A, B, C);
  I1 := dep_004A6AA0(2 * X + FD4);
  I1 := I1;
  I2 := dep_004A6AA0(-Y * 2 + FD8);
  FC8.dep_0083171C(I1, I2, A, B, P1, R, P2, C);
  FCC.V40;
end;
end.
