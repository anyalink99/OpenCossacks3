unit GB0053C8E0;
interface
uses Windows;
type
TC004AAC98 = class(TObject)
  constructor dep_004AB874;
  procedure dep_004AB9EC(const S: string);
  procedure dep_004AEDE8(const S: string);
  function dep_004AEDE0(I: Integer): Boolean;
  function dep_004ABAC0(I: Integer): Integer;
  function dep_004ABAF4(I: Integer): Integer;
  function dep_004ABB24(I: Integer): string;
end;
TX = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: Integer;
  F38: Integer;
  Pad1: array[0..$48-$3C-1] of Byte;
  F48: Integer;
  function dep_0053C774(const S: string; From: Integer; A, B: Boolean): Integer;
  function dep_0053C850(const S: string; A, B: Boolean): Integer;
  procedure dep_0053D1A0(const S: string; var X: Integer; var Cur: TX);
  function dep_0053C340(C: Integer): Integer;
  procedure sub_0053C8E0(const S: string; Len: Integer; var A, B, C: Integer; var ROut: TRect; Flag: Boolean; var RIn: TRect; X, P18, P14, P10: Integer; F1, F2: Boolean);
end;
var
  dep_00903000, dep_00903004: string;
function dep_0040BE30(const A, B: string): Boolean;
function dep_0053BECC(const S: string; var R: TRect; const X; A, B, C: Integer; const R2: TRect): TRect;
implementation
constructor TC004AAC98.dep_004AB874; begin end;
procedure TC004AAC98.dep_004AB9EC(const S: string); begin end;
procedure TC004AAC98.dep_004AEDE8(const S: string); begin end;
function TC004AAC98.dep_004AEDE0(I: Integer): Boolean; begin Result := False; end;
function TC004AAC98.dep_004ABAC0(I: Integer): Integer; begin Result := 0; end;
function TC004AAC98.dep_004ABAF4(I: Integer): Integer; begin Result := 0; end;
function TC004AAC98.dep_004ABB24(I: Integer): string; begin Result := ''; end;
function TX.dep_0053C774(const S: string; From: Integer; A, B: Boolean): Integer; begin Result := 0; end;
function TX.dep_0053C850(const S: string; A, B: Boolean): Integer; begin Result := 0; end;
procedure TX.dep_0053D1A0(const S: string; var X: Integer; var Cur: TX); begin end;
function TX.dep_0053C340(C: Integer): Integer; begin Result := 0; end;
function dep_0040BE30(const A, B: string): Boolean; begin Result := False; end;
function dep_0053BECC(const S: string; var R: TRect; const X; A, B, C: Integer; const R2: TRect): TRect; begin end;
procedure TX.sub_0053C8E0(const S: string; Len: Integer; var A, B, C: Integer; var ROut: TRect; Flag: Boolean; var RIn: TRect; X, P18, P14, P10: Integer; F1, F2: Boolean);
var
  Last: Integer;
  Cur: TX;
  I, W: Integer;
  List: TC004AAC98;
  Ch: Char;
begin
  Cur := Self;
  C := -1;
  ROut := RIn;
  A := dep_0053C774(S, 1, F1, Flag);
  B := dep_0053C850(S, F2, Flag);
  if S <> '' then begin
    if Flag then begin
      List := TC004AAC98.dep_004AB874;
      List.dep_004AB9EC('%([\w]*?)\((.*?)\)%');
      List.dep_004AEDE8(S);
    end;
    I := 1;
    if Length(S) >= Len then Last := Len else Last := Length(S);
    if I <= Last then repeat
      if Flag and (S[I] = '%') and List.dep_004AEDE0(I) and (List.dep_004ABAC0(0) = I) then begin
        if dep_0040BE30(dep_00903000, List.dep_004ABB24(1)) then
          dep_0053D1A0(List.dep_004ABB24(2), C, Cur);
        if dep_0040BE30(dep_00903004, List.dep_004ABB24(1)) then
          ROut := dep_0053BECC(List.dep_004ABB24(2), RIn, Pointer(X)^, P18, P14, P10, ROut);
        I := List.dep_004ABAC0(0) + List.dep_004ABAF4(0);
      end else begin
        Ch := S[I];
        if Ch = #13 then begin
          A := Cur.dep_0053C774(S, I + 1, F1, Flag);
          W := 0;
          B := B - (Cur.F48 + Cur.F38);
        end else if Ch = #9 then begin
          if Cur.dep_0053C340(9) <= 0 then W := Cur.dep_0053C340(32)
          else W := Cur.dep_0053C340(9);
        end else if Ch < #32 then W := 0
        else W := Cur.dep_0053C340(Ord(Ch));
        if W > 0 then A := W + A + Cur.F34;
        Inc(I);
      end;
    until I > Last;
    if Flag then List.Free;
  end;
end;
end.
