unit GB005A730C;
interface
{$G+}
uses Windows;
type
TF44 = class(TObject)
  Pad0: array[0..$1C-$4-1] of Byte;
  F1C: Single;
  F20: Single;
end;
TSet8 = set of 0..7;
TPR = record A, B, C, D: Integer; end;
TX = class(TObject)
  Pad0: array[0..$44-$4-1] of Byte;
  F44: TF44;
  Pad1: array[$48..$5B] of Byte;
  F5C: TObject;
  Pad2: array[$60..$A7] of Byte;
  FA8: Integer;
  FAC: Integer;
  Pad3: array[$B0..$D3] of Byte;
  FD4: TSet8;
  Pad4: array[$D5..$F3] of Byte;
  FF4: Single;
  FF8: Single;
  Pad5: array[$FC..$193] of Byte;
  F194: Pointer;
  F198: Pointer;
  F19C: TRect;
  F1AC: TRect;
  Pad6: array[$1BC..$1BF] of Byte;
  F1C0: AnsiString;
  Pad7: array[$1C4..$277] of Byte;
  F278: Integer;
  F27C: Char;
  Pad8: array[$27D..$287] of Byte;
  F288: Single;
  function dep_0086C89C: AnsiString;
  function dep_0086914C: Boolean;
  function dep_0086A1CC: Boolean;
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
  procedure V41; virtual; abstract;
  procedure V42; virtual; abstract;
  procedure V43; virtual; abstract;
  procedure V44; virtual; abstract;
  procedure V45; virtual; abstract;
  procedure V46; virtual; abstract;
  procedure V47; virtual; abstract;
  procedure V48; virtual; abstract;
  procedure V49; virtual; abstract;
  procedure V50; virtual; abstract;
  procedure V51; virtual; abstract;
  procedure V52; virtual; abstract;
  procedure V53; virtual; abstract;
  procedure V54; virtual; abstract;
  procedure V55; virtual; abstract;
  procedure V56; virtual; abstract;
  procedure V57; virtual; abstract;
  procedure V58; virtual; abstract;
  procedure V59; virtual; abstract;
  procedure V60; virtual; abstract;
  procedure V61; virtual; abstract;
  procedure V62; virtual; abstract;
  procedure V63; virtual; abstract;
  procedure V64; virtual; abstract;
  procedure V65; virtual; abstract;
  procedure V66; virtual; abstract;
  procedure V67; virtual; abstract;
  procedure V68; virtual; abstract;
  procedure V69; virtual; abstract;
  procedure V70; virtual; abstract;
  procedure V71; virtual; abstract;
  procedure V72; virtual; abstract;
  procedure V73; virtual; abstract;
  procedure V74; virtual; abstract;
  procedure V75; virtual; abstract;
  procedure V76; virtual; abstract;
  procedure V77; virtual; abstract;
  procedure V78; virtual; abstract;
  procedure V79; virtual; abstract;
  procedure V80; virtual; abstract;
  procedure V81; virtual; abstract;
  procedure V82(const P: TPR; R: TRect; A: Single; B: Integer; const S: AnsiString; C, D: Integer; O: TObject; Proc: Pointer); virtual; abstract;
  procedure V83; virtual; abstract;
  procedure V84; virtual; abstract;
  procedure V85; virtual; abstract;
  procedure V86; virtual; abstract;
  procedure V87; virtual; abstract;
  procedure V88; virtual; abstract;
  procedure V89; virtual; abstract;
  procedure V90; virtual; abstract;
  procedure V91(const P: TPR); virtual; abstract;
  procedure sub_005A730C(const P: TPR);
end;
function dep_004A6A5C(S: Single): Integer;
function dep_00867DC4: Integer;
procedure dep_00867F14(var R: TRect);
procedure dep_00867DCC(var R: TRect; O: TObject; const C: TRect);
procedure dep_00867E84(const C: TRect; O: TObject);
procedure dep_005A7B14(A, B, C, D: Integer);
function dep_00408B8C(var D: TRect; const A, B: TRect): BOOL; stdcall;
var dep_00903F98: Boolean;
implementation
function TX.dep_0086C89C: AnsiString; begin end;
function TX.dep_0086914C: Boolean; begin end;
function TX.dep_0086A1CC: Boolean; begin end;
function dep_004A6A5C(S: Single): Integer; begin end;
function dep_00867DC4: Integer; begin end;
procedure dep_00867F14(var R: TRect); begin end;
procedure dep_00867DCC(var R: TRect; O: TObject; const C: TRect); begin end;
procedure dep_00867E84(const C: TRect; O: TObject); begin end;
procedure dep_005A7B14(A, B, C, D: Integer); begin end;
function dep_00408B8C(var D: TRect; const A, B: TRect): BOOL; stdcall; begin end;
procedure TX.sub_005A730C(const P: TPR);
var S: AnsiString; R, Rc, Clip: TRect; Ok: Boolean;
begin
  if dep_0086C89C <> '' then V91(P);
  if (F194 <> nil) or (F198 <> nil) then
  begin
    Ok := (FA8 > 0) and (FAC > 0);
    if Ok then
    begin
      Rc.Left := dep_004A6A5C(F44.F1C);
      Rc.Top := dep_004A6A5C(F44.F20);
      Rc.Right := dep_004A6A5C(Rc.Left + FA8 * FF4);
      Rc.Bottom := dep_004A6A5C(Rc.Top + FAC * FF8);
      if dep_00867DC4 > 0 then
      begin
        dep_00867F14(Clip);
        if not dep_00408B8C(Rc, Rc, Clip) then Exit;
      end;
      dep_00867DCC(Rc, F5C, Clip);
    end;
    if (1 in FD4) and (2 in FD4) and dep_0086914C then
      R := F1AC
    else
      R := F19C;
    if dep_0086A1CC and dep_00903F98 then
    begin
      S := F1C0;
      Insert(F27C, S, F278);
      V82(P, R, F288, 0, S, -1, -1, Self, @dep_005A7B14);
    end
    else
      V82(P, R, F288, 0, F1C0, -1, -1, Self, @dep_005A7B14);
    if Ok then dep_00867E84(Clip, F5C);
  end;
end;
end.
