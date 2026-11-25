unit GB00870BDC;
{$G+}
interface
uses GC00870BDC;
type
TN = class(TObject)
  function dep_00896BAC(const Name, Def: AnsiString): AnsiString;
  function dep_00896A8C(const Name: AnsiString; Def: Integer): Integer;
  function dep_008959F8(const Name: AnsiString): TN;
  function dep_00895F6C(var S: AnsiString; const Name: AnsiString): Boolean;
  procedure dep_00896550(var V: TVec4; const Name: AnsiString; N: Integer);
  function dep_0089847C(const Name: AnsiString): Boolean;
  procedure dep_00895E58(var N: Integer; const Name: AnsiString);
end;
TD008986C0 = class(TObject)
  constructor dep_008986C0;
  procedure dep_0089917C(A: TN);
  function dep_0089909C: Integer;
  function dep_008990A4(I: Integer): TN;
end;
TD008986C0C = class of TD008986C0;
TT = class(TObject)
  procedure dep_00890CD0(const V: TVec4);
  procedure dep_00890D34(I: Integer; S: Single);
end;
TF18 = class(TObject)
  procedure dep_004EEE8C(A: TN);
end;
TF80 = class(TObject)
  procedure dep_004EED04(A: TN);
end;
TM = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TF18;
  F1C: TT;
  F20: TT;
  Pad1: array[0..$78-$24-1] of Byte;
  F78: Integer;
  Pad2: array[0..$80-$7C-1] of Byte;
  F80: TF80;
  procedure dep_004F0888(const S: AnsiString);
end;
TX = class(TObject)
  procedure dep_00870AF4;
  function dep_008709E8(const A, B: AnsiString): TM;
  procedure dep_00871168;
  procedure dep_00870734(B: Boolean);
  procedure sub_00870BDC(A: TN);
end;
var dep_00894E68: TD008986C0C;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function TN.dep_00896BAC(const Name, Def: AnsiString): AnsiString; begin end;
function TN.dep_00896A8C(const Name: AnsiString; Def: Integer): Integer; begin Result := 0; end;
function TN.dep_008959F8(const Name: AnsiString): TN; begin Result := nil; end;
function TN.dep_00895F6C(var S: AnsiString; const Name: AnsiString): Boolean; begin Result := False; end;
procedure TN.dep_00896550(var V: TVec4; const Name: AnsiString; N: Integer); begin end;
function TN.dep_0089847C(const Name: AnsiString): Boolean; begin Result := False; end;
procedure TN.dep_00895E58(var N: Integer; const Name: AnsiString); begin end;
constructor TD008986C0.dep_008986C0; begin end;
procedure TD008986C0.dep_0089917C(A: TN); begin end;
function TD008986C0.dep_0089909C: Integer; begin Result := 0; end;
function TD008986C0.dep_008990A4(I: Integer): TN; begin Result := nil; end;
procedure TT.dep_00890CD0(const V: TVec4); begin end;
procedure TT.dep_00890D34(I: Integer; S: Single); begin end;
procedure TF18.dep_004EEE8C(A: TN); begin end;
procedure TF80.dep_004EED04(A: TN); begin end;
procedure TM.dep_004F0888(const S: AnsiString); begin end;
procedure TX.dep_00870AF4; begin end;
function TX.dep_008709E8(const A, B: AnsiString): TM; begin Result := nil; end;
procedure TX.dep_00871168; begin end;
procedure TX.dep_00870734(B: Boolean); begin end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
procedure TX.sub_00870BDC(A: TN);
var
  I: Integer;
  N: Integer;
  W1: Integer;
  H1: Integer;
  D: TD008986C0;
  W: TN;
  S3: AnsiString;
  S1: AnsiString;
  S2: AnsiString;
  T: AnsiString;
  M: TM;
  V: TVec4;
begin W := W; W := W;
  dep_00870AF4;
  D := dep_00894E68.dep_008986C0;
  D.dep_0089917C(A);
  for I := 0 to D.dep_0089909C - 1 do begin
    A := D.dep_008990A4(I);
    A := A.dep_008959F8('Material');
    S1 := '';
    S2 := '';
    if A.dep_00895F6C(S1, 'name') then begin
      T := A.dep_00896BAC('LibTextureName', '');
      if T = '' then begin
        A.dep_00895F6C(S2, 'Texture.Image');
        M := dep_008709E8(S1, S2);
      end else
        M := dep_008709E8(S1, '');
      M.F18.dep_004EEE8C(A);
      V := dep_008F4B04;
      A.dep_00896550(V, 'TextureOffset', 3);
      M.F1C.dep_00890CD0(V);
      V := dep_008F4AF4;
      A.dep_00896550(V, 'TextureScale', 3);
      M.F20.dep_00890CD0(V);
      if A.dep_0089847C('TextureCoord') then begin
        W := A.dep_008959F8('TextureCoord');
        W1 := W.dep_00896A8C('ImageW', 0);
        H1 := W.dep_00896A8C('ImageH', 0);
        M.F1C.dep_00890D34(0, W.dep_00896A8C('CoordX', 0) / W1);
        M.F1C.dep_00890D34(1, 1 - W.dep_00896A8C('CoordY', 0) / H1);
        M.F20.dep_00890D34(0, W.dep_00896A8C('CoordW', 0) / W1);
        M.F20.dep_00890D34(1, W.dep_00896A8C('CoordH', 0) / H1);
      end;
      N := 0;
      A.dep_00895E58(N, 'Tag');
      M.F78 := N;
      S3 := '[nil]';
      A.dep_00895F6C(S3, 'Texture2Name');
      if (S3 <> '') and not dep_0040BE30(S3, '[nil]') and not dep_0040BE30(S3, 'null') then begin
        dep_008709E8(S3, '');
        M.dep_004F0888(S3);
      end;
      M.F80.dep_004EED04(A.dep_008959F8('ShaderTexEx'));
    end;
  end;
  D.Free;
  dep_00871168;
  dep_00870734(True);
end;
end.
