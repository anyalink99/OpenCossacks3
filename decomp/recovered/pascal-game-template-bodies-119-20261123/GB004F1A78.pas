unit GB004F1A78;
interface
{$G+}
uses GC004F1A78;
type
TMat = class;
TN = class(TObject)
  function dep_00895F6C(var V: AnsiString; const Name: AnsiString): Boolean;
  procedure dep_00895E58(var V: Integer; const Name: AnsiString);
  function dep_00896A8C(const Name: AnsiString; Def: Integer): Integer;
  procedure dep_00896550(var V: TVec4; const Name: AnsiString; N: Integer);
  function dep_0089847C(const Name: AnsiString): Boolean;
  function dep_008959F8(const Name: AnsiString): TN;
end;
TDoc = class(TObject)
  constructor dep_008986C0;
  procedure dep_008990CC(X: TMat);
  function dep_0089909C: Integer;
  function dep_008990A4(I: Integer): TN;
end;
TDocC = class of TDoc;
TV24 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9(const S: AnsiString); virtual;
end;
TQ158 = class(TObject)
  Pad0: array[0..31] of Byte;
  F24: TV24;
end;
TM18 = class(TObject)
  function dep_004EF158: TQ158;
  procedure dep_004EEE8C(N: TN);
end;
TTex = class(TObject)
  procedure dep_00890CD0(const V: TVec4);
  procedure dep_00890D34(I: Integer; V: Single);
end;
T80 = class(TObject)
  procedure dep_004EED04(N: TN);
end;
TMat = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TM18;
  F1C: TTex;
  F20: TTex;
  Pad1: array[0..83] of Byte;
  F78: Integer;
  Pad2: array[0..3] of Byte;
  F80: T80;
  procedure dep_004F08F8(X: TObject);
  procedure dep_004F0888(const S: AnsiString);
end;
TL = class(TObject)
  procedure dep_00425D38;
end;
TX = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: TL;
  Pad1: array[0..71] of Byte;
  F80: T80;
  function dep_004F20B4(const S: AnsiString): TMat;
  function dep_004F1EF4(const A, B: AnsiString; C: Integer): TMat;
  procedure sub_004F1A78(Q: TMat);
end;
var dep_00894E68: TDocC;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function TN.dep_00895F6C(var V: AnsiString; const Name: AnsiString): Boolean; begin Result := False; end;
procedure TN.dep_00895E58(var V: Integer; const Name: AnsiString); begin end;
function TN.dep_00896A8C(const Name: AnsiString; Def: Integer): Integer; begin Result := 0; end;
procedure TN.dep_00896550(var V: TVec4; const Name: AnsiString; N: Integer); begin end;
function TN.dep_0089847C(const Name: AnsiString): Boolean; begin Result := False; end;
function TN.dep_008959F8(const Name: AnsiString): TN; begin Result := nil; end;
constructor TDoc.dep_008986C0; begin end;
procedure TDoc.dep_008990CC(X: TMat); begin end;
function TDoc.dep_0089909C: Integer; begin Result := 0; end;
function TDoc.dep_008990A4(I: Integer): TN; begin Result := nil; end;
procedure TV24.V0; begin end;
procedure TV24.V1; begin end;
procedure TV24.V2; begin end;
procedure TV24.V3; begin end;
procedure TV24.V4; begin end;
procedure TV24.V5; begin end;
procedure TV24.V6; begin end;
procedure TV24.V7; begin end;
procedure TV24.V8; begin end;
procedure TV24.V9(const S: AnsiString); begin end;
function TM18.dep_004EF158: TQ158; begin Result := nil; end;
procedure TM18.dep_004EEE8C(N: TN); begin end;
procedure TTex.dep_00890CD0(const V: TVec4); begin end;
procedure TTex.dep_00890D34(I: Integer; V: Single); begin end;
procedure TMat.dep_004F08F8(X: TObject); begin end;
procedure TMat.dep_004F0888(const S: AnsiString); begin end;
procedure TL.dep_00425D38; begin end;
procedure T80.dep_004EED04(N: TN); begin end;
function TX.dep_004F20B4(const S: AnsiString): TMat; begin Result := nil; end;
function TX.dep_004F1EF4(const A, B: AnsiString; C: Integer): TMat; begin Result := nil; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
procedure TX.sub_004F1A78(Q: TMat);
var N: TN; S, Name, Lib: AnsiString; Doc: TDoc; I, V, W, H: Integer; R: TVec4; M: TN;
begin
  F34.dep_00425D38;
  Doc := dep_00894E68.dep_008986C0;
  Doc.dep_008990CC(Q);
  for I := 0 to Doc.dep_0089909C - 1 do begin
    Name := '';
    Lib := '';
    N := Doc.dep_008990A4(I);
    N := N.dep_008959F8('Material');
    if N.dep_00895F6C(Name, 'Name') then begin
      N.dep_00895F6C(Lib, 'Texture.Image');
      Q := dep_004F20B4(Name);
      if Q = nil then
        Q := dep_004F1EF4(Name, Lib, 0)
      else
        Q.F18.dep_004EF158.F24.V9(Lib);
      Q.dep_004F08F8(nil);
      Q := Q; Q := Q; Q := Q;
      Q.F18.dep_004EEE8C(N);
      R := dep_008F4B04;
      N.dep_00896550(R, 'TextureOffset', 3);
      Q.F1C.dep_00890CD0(R);
      R := dep_008F4AF4;
      N.dep_00896550(R, 'TextureScale', 3);
      Q.F20.dep_00890CD0(R);
      if N.dep_0089847C('TextureCoord') then begin
        M := N.dep_008959F8('TextureCoord');
        W := M.dep_00896A8C('ImageW', 0);
        H := M.dep_00896A8C('ImageH', 0);
        Q.F1C.dep_00890D34(0, M.dep_00896A8C('CoordX', 0) / W);
        Q.F1C.dep_00890D34(1, 1 - M.dep_00896A8C('CoordY', 0) / H);
        Q.F20.dep_00890D34(0, M.dep_00896A8C('CoordW', 0) / W);
        Q.F20.dep_00890D34(1, M.dep_00896A8C('CoordH', 0) / H);
      end;
      V := 0;
      N.dep_00895E58(V, 'Tag');
      Q.F78 := V;
      S := '[nil]';
      N.dep_00895F6C(S, 'Texture2Name');
      if (S <> '') and not dep_0040BE30(S, '[nil]') and not dep_0040BE30(S, 'null') then begin
        M := TN(dep_004F20B4(S));
        if M = nil then M := TN(dep_004F1EF4(Name, '', 0));
        Q.dep_004F0888(S);
        TMat(M).dep_004F08F8(nil);
      end;
      Q.F80.dep_004EED04(N.dep_008959F8('ShaderTexEx'));
    end;
  end;
  Doc.Free;
end;
end.
