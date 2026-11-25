unit GB0057C668;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TS16 = set of 0..15;
TWR = packed record W: TS16; end;
TQ = class(TObject)
  Pad0: array[0..$120-5] of Byte;
  F120: Byte;
  procedure dep_004D12D8;
  procedure dep_004D2824(B: Byte);
end;
T38 = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TQ;
  procedure dep_004D2B84(I: Integer);
end;
T30 = class(T38)
  Pad1: array[0..$66-$34-1] of Byte;
  F66: Boolean;
  Pad2: array[0..$E1-$67-1] of Byte;
  FE1: Byte;
  procedure dep_0057B3A4(B: Boolean);
  procedure dep_0057B2CC;
  procedure dep_0057B814(I: Integer);
  procedure dep_0057B2DC;
end;
T34 = class(TObject)
  Pad0: array[0..$208-5] of Byte;
  F208: TQ;
  F20C: Byte;
  procedure dep_00579FA0(I: Integer);
  procedure dep_0048BA54(B: Boolean);
  procedure dep_0048FA58(P: Pointer);
  procedure dep_00579EF0;
end;
TW = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TVec4;
  procedure dep_004E9A90(const V: TVec4);
end;
TX = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Integer;
  F20: Single;
  F24: Single;
  Pad1: Byte;
  F29: Byte;
  procedure dep_004D0BB0(I: Integer);
  procedure dep_004D0BC8(S: Single);
  procedure dep_004D0BE4(S: Single);
  procedure dep_004D0CA8(B: Byte);
end;
{$A1}
TV = class(TObject)
  Pad0: array[0..$111-5] of Byte;
  F111: Byte;
  Pad1: array[0..1] of Byte;
  F114: Integer;
  Pad2: array[0..3] of Byte;
  F11C: TW;
  Pad3: array[0..2] of Byte;
  F123: TS16;
  F125: Byte;
  Pad4: array[0..$12C-$126-1] of Byte;
  F12C: TX;
  procedure dep_004D274C(I: Integer);
  procedure dep_004D286C(B: Byte);
  procedure dep_004D285C(B: Byte);
  procedure dep_004D27B4(W: TS16);
end;
{$A8}
TS = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: T30;
  F34: T34;
  F38: T38;
  F3C: Byte;
  Pad1: array[0..2] of Byte;
  F40: Integer;
  Pad2: array[0..3] of Byte;
  F48: Integer;
  Pad3: array[0..$B8-$4C-1] of Byte;
  FB8: Byte;
  FB9: Byte;
  function dep_0057C968: TV;
  procedure dep_0057C260;
  function dep_0057C5B4: Pointer;
  procedure SetViewerMode(M: Byte);
end;
TL = packed record
  S0, S4: Single;
  B8, B9, BA: Byte;
  WB: TWR;
  FD: Boolean;
  Pad: Word;
  V: TVec4;
end;
implementation
procedure TQ.dep_004D12D8; begin end;
procedure TQ.dep_004D2824(B: Byte); begin end;
procedure T38.dep_004D2B84(I: Integer); begin end;
procedure T30.dep_0057B3A4(B: Boolean); begin end;
procedure T30.dep_0057B2CC; begin end;
procedure T30.dep_0057B814(I: Integer); begin end;
procedure T30.dep_0057B2DC; begin end;
procedure T34.dep_00579FA0(I: Integer); begin end;
procedure T34.dep_0048BA54(B: Boolean); begin end;
procedure T34.dep_0048FA58(P: Pointer); begin end;
procedure T34.dep_00579EF0; begin end;
procedure TW.dep_004E9A90(const V: TVec4); begin end;
procedure TX.dep_004D0BB0(I: Integer); begin end;
procedure TX.dep_004D0BC8(S: Single); begin end;
procedure TX.dep_004D0BE4(S: Single); begin end;
procedure TX.dep_004D0CA8(B: Byte); begin end;
procedure TV.dep_004D274C(I: Integer); begin end;
procedure TV.dep_004D286C(B: Byte); begin end;
procedure TV.dep_004D285C(B: Byte); begin end;
procedure TV.dep_004D27B4(W: TS16); begin end;
function TS.dep_0057C968: TV; begin Result := nil; end;
procedure TS.dep_0057C260; begin end;
function TS.dep_0057C5B4: Pointer; begin Result := nil; end;
procedure TS.SetViewerMode(M: Byte);
var S0, S4: Single; B8, B9, BA: Byte; WB: TWR; FD: Boolean; V: TVec4; A, B: Integer;
begin
  if M <> F3C then begin
    if dep_0057C968 <> nil then begin
      A := dep_0057C968.F12C.F1C;
      S0 := dep_0057C968.F12C.F20;
      S4 := dep_0057C968.F12C.F24;
      B8 := dep_0057C968.F12C.F29;
      B := dep_0057C968.F114;
      V := dep_0057C968.F11C.F18;
      B9 := dep_0057C968.F111;
      BA := dep_0057C968.F125;
      WB.W := dep_0057C968.F123;
      FD := True;
    end else FD := False;
    if F3C = 1 then begin
      F34.dep_00579FA0(0);
      F34.dep_0048BA54(False);
      F34.F208.dep_004D12D8;
    end else if F3C = 2 then begin
      F30.dep_004D2B84(0);
      F30.dep_0057B3A4(False);
      if F30.F66 then F30.dep_0057B2CC;
    end else if F3C = 3 then begin
      F38.dep_004D2B84(0);
      F38.F30.dep_004D12D8;
    end;
    F3C := M;
    dep_0057C260;
    if F3C = 1 then begin
      if F34.F208.F120 <> FB8 then F34.F208.dep_004D2824(FB8);
      if F34.F20C <> FB9 then F34.F20C := FB9;
      F34.dep_0048FA58(dep_0057C5B4);
      F34.dep_00579EF0;
      F34.dep_0048BA54(True);
      F34.dep_00579FA0(F40);
    end else if F3C = 2 then begin
      if F30.F30.F120 <> FB8 then F30.F30.dep_004D2824(FB8);
      if F30.FE1 <> FB9 then F30.FE1 := FB9;
      F30.dep_0057B814(F48);
      F30.dep_004D2B84(F40);
      F30.dep_0057B2DC;
      F30.dep_0057B3A4(True);
    end else if F3C = 3 then
      F38.dep_004D2B84(F40);
    if FD and (dep_0057C968 <> nil) then begin
      dep_0057C968.F12C.dep_004D0BB0(A);
      dep_0057C968.F12C.dep_004D0BC8(S0);
      dep_0057C968.F12C.dep_004D0BE4(S4);
      dep_0057C968.F12C.dep_004D0CA8(B8);
      dep_0057C968.dep_004D274C(B);
      dep_0057C968.F11C.dep_004E9A90(V);
      dep_0057C968.dep_004D286C(B9);
      dep_0057C968.dep_004D285C(BA);
      dep_0057C968.dep_004D27B4(WB.W);
    end;
  end;
end;
end.
