unit GB0053D3B8;
interface
type
TV2 = record X, Y: Single; end; PV2 = ^TV2;
TVec4 = record X, Y, Z, W: Single; end;
PVec4 = ^TVec4;
TGlyph = record
  F0: Integer;
  Pad0: array[4..$13] of Byte;
  F14, F18, F1C, F20: Integer;
end;
PGlyph = ^TGlyph;
TP = packed record Pad: array[0..$FF] of Byte; end;
TF30 = class(TObject)
  procedure dep_004EF810(const P: TP);
  procedure dep_004EFAFC(const P: TP);
end;
TD004AB874 = class(TObject)
  constructor dep_004AB874;
  procedure dep_004AB9EC(const S: string);
  procedure dep_004AEDE8(const S: string);
  function dep_004AEDE0(I: Integer): Boolean;
  function dep_004ABAC0(I: Integer): Integer;
  function dep_004ABAF4(I: Integer): Integer;
  function dep_004ABB24(I: Integer): string;
end;
TD004AB874C = class of TD004AB874;
TCB = procedure(Sender: TObject; I: Integer; G: PGlyph; var Pos: TVec4) of object;
TFont = class(TObject)
  Pad0: array[4..$2F] of Byte;
  F30: TF30;
  F34: Integer;
  F38: Integer;
  Pad1: array[$3C..$47] of Byte;
  F48: Integer;
  function dep_0053C340(C: Integer): Integer;
  function dep_0053CF38(C: Integer): PGlyph;
  procedure dep_0053D8D8(C: Char; var A, B: TV2);
  function dep_0053D098(const Name: string): TFont;
  procedure sub_0053D3B8(const P2: TP; const S: string; U1, U2: Integer; P28: PVec4; P24: Boolean;
    P20, P1C, P18, P14: Integer; P10: PV2; CB: TCB);
end;
var
  dep_004AAC98: TD004AB874C;
  dep_0090302C: TObject;
  dep_00903000: string;
  dep_00903004: string;
procedure dep_004A96C4(O: TObject);
function dep_0040BE30(const A, B: string): Boolean;
procedure dep_004A22B4(var V: TVec4; X, Y, Z: Single);
function dep_0053BECC(const S: string; C: PVec4; A, B, D, E: Integer; const Cur: TVec4): TVec4;
procedure dep_004AFCA4(P: Pointer); stdcall;
procedure dep_004AFC6C(M: Cardinal); stdcall;
procedure dep_004AFCD4; stdcall;
procedure dep_004AFE04(P: Pointer); stdcall;
procedure dep_004AFEAC(P: Pointer); stdcall;
procedure dep_004AFDFC(S, T: Single); stdcall;
procedure dep_004AFE7C(X, Y: Single); stdcall;
implementation
procedure dep_004A96C4(O: TObject); begin end;
function dep_0040BE30(const A, B: string): Boolean; begin Result := False; end;
procedure dep_004A22B4(var V: TVec4; X, Y, Z: Single); begin end;
function dep_0053BECC(const S: string; C: PVec4; A, B, D, E: Integer; const Cur: TVec4): TVec4; begin end;
procedure dep_004AFCA4(P: Pointer); stdcall; begin end;
procedure dep_004AFC6C(M: Cardinal); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure dep_004AFE04(P: Pointer); stdcall; begin end;
procedure dep_004AFEAC(P: Pointer); stdcall; begin end;
procedure dep_004AFDFC(S, T: Single); stdcall; begin end;
procedure dep_004AFE7C(X, Y: Single); stdcall; begin end;
procedure TF30.dep_004EF810(const P: TP); begin end;
procedure TF30.dep_004EFAFC(const P: TP); begin end;
constructor TD004AB874.dep_004AB874; begin end;
procedure TD004AB874.dep_004AB9EC(const S: string); begin end;
procedure TD004AB874.dep_004AEDE8(const S: string); begin end;
function TD004AB874.dep_004AEDE0(I: Integer): Boolean; begin Result := False; end;
function TD004AB874.dep_004ABAC0(I: Integer): Integer; begin Result := 0; end;
function TD004AB874.dep_004ABAF4(I: Integer): Integer; begin Result := 0; end;
function TD004AB874.dep_004ABB24(I: Integer): string; begin end;
function TFont.dep_0053C340(C: Integer): Integer; begin Result := 0; end;
function TFont.dep_0053CF38(C: Integer): PGlyph; begin Result := nil; end;
procedure TFont.dep_0053D8D8(C: Char; var A, B: TV2); begin end;
function TFont.dep_0053D098(const Name: string): TFont; begin Result := nil; end;
procedure TFont.sub_0053D3B8(const P2: TP; const S: string; U1, U2: Integer; P28: PVec4; P24: Boolean;
  P20, P1C, P18, P14: Integer; P10: PV2; CB: TCB);
var
  Len: Integer;
  R1, R2: TV2;
  F24, F28: Single;
  Ch: Char;
  CurFont: TFont;
  Pos: TVec4;
  A, B, Color: TVec4;
  I: Integer;
  NF: TFont;
  RE: TD004AB874;
  G: PGlyph;
  function dep_0053D210(I: Integer; F: TFont): Single;
  begin
    Result := 0;
    if S = '' then Exit;
    if Self = nil then Exit;
    if P2.Pad[0] = 0 then Exit;
    if Len = 0 then Exit;
    if R1.X = 0 then Exit;
    if R2.X = 0 then Exit;
    if F24 = 0 then Exit;
    if F28 = 0 then Exit;
    if Ch = #0 then Exit;
    if CurFont = nil then Exit;
    if Pos.X = 0 then Exit;
  end;
  function dep_0053D314(F: TFont): Single;
  begin
    Result := 0;
    if Self = nil then Exit;
  end;
begin
  if S <> '' then begin
    CurFont := Self;
    Color := P28^;
    if P10 <> nil then
      dep_004A22B4(Pos, dep_0053D210(1, CurFont) + P10^.X, dep_0053D314(CurFont) + P10^.Y, 0)
    else
      dep_004A22B4(Pos, dep_0053D210(1, CurFont), dep_0053D314(CurFont), 0);
    F24 := -(CurFont.F48 + CurFont.F38);
    F28 := CurFont.dep_0053C340(32);
    if P24 then begin
      dep_004A96C4(dep_0090302C);
      RE := dep_004AAC98.dep_004AB874;
      RE.dep_004AB9EC('%([\w]*?)\((.*?)\)%');
      RE.dep_004AEDE8(S);
    end;
    CurFont.F30.dep_004EF810(P2);
    if not P24 then dep_004AFCA4(@Color);
    dep_004AFC6C(7);
    I := 1;
    Len := Length(S);
    while I <= Len do begin
      Ch := S[I];
      if P24 and (S[I] = '%') and RE.dep_004AEDE0(I) and (RE.dep_004ABAC0(0) = I) then begin
        if dep_0040BE30(dep_00903000, RE.dep_004ABB24(1)) then begin
          NF := dep_0053D098(RE.dep_004ABB24(2));
          if NF <> CurFont then begin
            dep_004AFCD4;
            CurFont.F30.dep_004EFAFC(P2);
            CurFont := NF;
            F24 := -(CurFont.F48 + CurFont.F38);
            F28 := CurFont.dep_0053C340(32);
            CurFont.F30.dep_004EF810(P2);
            dep_004AFC6C(7);
          end;
        end
        else if dep_0040BE30(dep_00903004, RE.dep_004ABB24(1)) then begin
          Color := dep_0053BECC(RE.dep_004ABB24(2), P28, P20, P1C, P18, P14, Color);
          Color.W := P28^.W;
        end;
        I := RE.dep_004ABAC0(0) + RE.dep_004ABAF4(0);
        Continue;
      end;
      G := CurFont.dep_0053CF38(Ord(Ch));
      case Ch of
        #13: begin
          if P10 <> nil then Pos.X := dep_0053D210(I + 1, CurFont) + P10^.X
          else Pos.X := dep_0053D210(I + 1, CurFont);
          Pos.Y := Pos.Y + F24;
        end;
        #9, ' ': begin
          Pos.X := Pos.X + F28;
          if Assigned(CB) then CB(Self, I, G, Pos);
        end;
        #0..#8, #10..#12, #14..#31: ;
      else
        if G = nil then Continue;
        A := Pos;
        A.X := A.X - G.F1C;
        A.Y := A.Y - G.F20;
        B := A;
        B.X := B.X + G.F14;
        B.Y := B.Y - G.F18;
        CurFont.dep_0053D8D8(Ch, R1, R2);
        if P24 then dep_004AFCA4(@Color);
        dep_004AFE04(@R1);
        dep_004AFEAC(@A);
        if P24 then dep_004AFCA4(@Color);
        dep_004AFDFC(R1.X, R2.Y);
        dep_004AFE7C(A.X, B.Y);
        if P24 then dep_004AFCA4(@Color);
        dep_004AFE04(@R2);
        dep_004AFEAC(@B);
        if P24 then dep_004AFCA4(@Color);
        dep_004AFDFC(R2.X, R1.Y);
        dep_004AFE7C(B.X, A.Y);
        if G.F0 > 0 then Pos.X := G.F0 + Pos.X + F34;
        if Assigned(CB) then CB(Self, I, G, Pos);
      end;
      Inc(I);
    end;
    dep_004AFCD4;
    CurFont.F30.dep_004EFAFC(P2);
    if P24 then RE.Free;
  end;
end;
end.
