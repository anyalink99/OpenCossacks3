unit GB53R;
interface
type
TCharSet = set of Char;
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
  function dep_0053D098(const S: string): TX;
  function dep_0053C340(C: Integer): Integer;
  procedure sub_0053CBAC(const S: string; MaxW: Integer; UseRE: Boolean; var Res: string);
end;
function dep_0040BE30(const A, B: string): Boolean;
function dep_00411A28(const S: string; I: Integer): Integer;
function dep_0040D800(P, Q: PChar; N: Integer): Integer;
var dep_00903000: string;
  dep_008FCD8C: ^TCharSet;
implementation
constructor TC004AAC98.dep_004AB874; begin end;
procedure TC004AAC98.dep_004AB9EC(const S: string); begin end;
procedure TC004AAC98.dep_004AEDE8(const S: string); begin end;
function TC004AAC98.dep_004AEDE0(I: Integer): Boolean; begin Result := False; end;
function TC004AAC98.dep_004ABAC0(I: Integer): Integer; begin Result := 0; end;
function TC004AAC98.dep_004ABAF4(I: Integer): Integer; begin Result := 0; end;
function TC004AAC98.dep_004ABB24(I: Integer): string; begin Result := ''; end;
function TX.dep_0053D098(const S: string): TX; begin Result := nil; end;
function TX.dep_0053C340(C: Integer): Integer; begin Result := 0; end;
function dep_0040BE30(const A, B: string): Boolean; begin Result := False; end;
function dep_00411A28(const S: string; I: Integer): Integer; begin Result := 0; end;
function dep_0040D800(P, Q: PChar; N: Integer): Integer; begin Result := 0; end;
procedure TX.sub_0053CBAC(const S: string; MaxW: Integer; UseRE: Boolean; var Res: string);
var Font: TX; Start, Len, SepLen, LastBreak: Integer; Found: Boolean; W: Integer; Sep: string; RE: TC004AAC98; Delims: record S: TCharSet; Z: Integer; end;
  I, CW: Integer; C: Char;
begin
  if UseRE then begin
    RE := TC004AAC98.dep_004AB874;
    RE.dep_004AB9EC('%([\w]*?)\((.*?)\)%');
    RE.dep_004AEDE8(S);
  end;
  Font := Self;
  Res := '';
  Sep := #13#10;
  Delims.S := [#9, ' '];
  I := 1;
  W := 0;
  Start := 1;
  LastBreak := 0;
  Found := False;
  Len := Length(S);
  SepLen := Length(Sep);
  while I <= Len do begin
    C := S[I];
    if UseRE and (C = '%') and RE.dep_004AEDE0(I) and (I = RE.dep_004ABAC0(0)) then begin
      I := RE.dep_004ABAC0(0) + RE.dep_004ABAF4(0);
      if dep_0040BE30(dep_00903000, RE.dep_004ABB24(1)) then Font := dep_0053D098(RE.dep_004ABB24(2));
      Continue;
    end;
    if C = #9 then begin
      if Font.dep_0053C340(9) <= 0 then CW := Font.dep_0053C340($20) else CW := Font.dep_0053C340(9);
    end else if C < ' ' then CW := 0
    else CW := Font.dep_0053C340(Ord(C));
    if CW > 0 then W := CW + W + Font.F34;
    if C in dep_008FCD8C^ then
      Inc(I, dep_00411A28(S, I) - 1)
    else begin
      if C = Sep[1] then begin
        Found := dep_0040D800(Pointer(Sep), @PChar(Pointer(S))[I - 1], SepLen) = 0;
        if Found then begin
          Inc(I, SepLen - 1);
          LastBreak := I;
        end;
      end;
      if not Found and (C in Delims.S) then LastBreak := I;
    end;
    Inc(I);
    if Found or ((W > MaxW) and (LastBreak > Start)) then begin
      W := 0;
      if Found then Res := Res + Copy(S, Start, LastBreak - Start + 1)
      else Res := Res + Copy(S, Start, LastBreak - Start);
      if (Start <= Len) and not Found then Res := Res + Sep;
      Inc(LastBreak);
      Start := LastBreak;
      I := Start;
      Found := False;
    end;
  end;
  Res := Res + Copy(S, Start, MaxInt);
  if UseRE then RE.Free;
end;
end.
