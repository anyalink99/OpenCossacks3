unit GB0053F068;
interface
type
TGlyph = record
  F0, F4, F8, FC, F10, F14: Single;
end;
TGlyphArr = array[0..0] of TGlyph;
PGlyphArr = ^TGlyphArr;
TFont = class(TObject)
  Pad0: array[0..31] of Byte;
  F24: PGlyphArr;
end;
TR = class(TObject)
  procedure dep_00540B9C(F: TFont; const WS: WideString);
end;
TX = class(TObject)
  Pad0: array[0..167] of Byte;
  FAC: AnsiString;
  Pad1: array[0..35] of Byte;
  FD4: Single;
  Pad2: array[0..19] of Byte;
  FEC: TFont;
  FF0: Single;
  FF4: Single;
  procedure dep_005400D4(var First, Last: Integer);
  procedure sub_0053F068(const S: AnsiString; W: PSingle; var H: Single);
end;
function dep_0053EC18: TR;
function dep_004056C0(const S: AnsiString): Integer;
function dep_0043A23C(A, B: Single): Single;
implementation
procedure TR.dep_00540B9C(F: TFont; const WS: WideString); begin end;
procedure TX.dep_005400D4(var First, Last: Integer); begin end;
function dep_004056C0(const S: AnsiString): Integer; begin Result := 0; end;
function dep_0053EC18: TR; begin Result := nil; end;
function dep_0043A23C(A, B: Single): Single; begin Result := 0; end;
procedure TX.sub_0053F068(const S: AnsiString; W: PSingle; var H: Single);
var I, First, Last: Integer; Str: AnsiString; LW: Single; G: TGlyph; C: Char;
begin
  W := W;
  W^ := 0;
  H := FD4;
  if FEC = nil then Exit;
  dep_005400D4(First, Last);
  if S = '' then Str := FAC else Str := S;
  LW := 0;
  C := #0;
  for I := 1 to dep_004056C0(Str) do begin
    if C = #13 then H := H + FD4 + FF4;
    C := Str[I];
    case C of
      #10: ;
      #13: begin
        LW := dep_0043A23C(LW, W^);
        W^ := 0;
      end;
    else
      if FEC.F24^[Ord(C) - First].F10 = 0 then
        dep_0053EC18.dep_00540B9C(FEC, WideString(Str));
      G := FEC.F24^[Ord(C) - First];
      W^ := W^ + G.F10 + FF0;
    end;
  end;
  W^ := dep_0043A23C(LW, W^);
end;
end.
