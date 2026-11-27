unit GB00543620;
interface
uses GC00543620;
type
TNd = class(TObject)
  function dep_008959F8(const Name: AnsiString): TNd;
  function dep_00895F6C(var S: AnsiString; const Name: AnsiString): Boolean;
  function dep_00895E58(var I: Integer; const Name: AnsiString): Boolean;
  procedure dep_00896550(var V: TVec4; const Name: AnsiString; N: Integer);
  function dep_0089847C(const Name: AnsiString): Boolean;
  function dep_00896A8C(const Name: AnsiString; Def: Integer): Integer;
end;
TDoc = class(TObject)
  constructor dep_008986C0;
  procedure dep_0089917C(N: TNd);
  function dep_0089909C: Integer;
  function dep_008990A4(I: Integer): TNd;
end;
TDocC = class of TDoc;
T34 = class(TObject)
  procedure dep_00425D38;
end;
T4 = class(TObject)
  Pad0: array[0..$2F] of Byte;
  F34: T34;
end;
T18 = class(TObject)
  procedure dep_004EEE8C(O: TObject);
end;
T1C = class(TObject)
  procedure dep_00890CD0(const V: TVec4);
  procedure dep_00890D34(I: Integer; V: Single);
end;
TP = class(TObject)
  Pad0: array[0..$13] of Byte;
  F18: T18;
  F1C: T1C;
  F20: T1C;
  Pad1: array[0..$53] of Byte;
  F78: Integer;
  procedure dep_004F0888(const S: AnsiString);
end;
TV = class(TObject)
  F4: T4;
  function dep_00543488(const A, B: AnsiString): TP;
  procedure dep_0054353C(const S: AnsiString; X: Integer);
  procedure sub_00543620(X: TNd);
end;
var
  dep_00894E68: TDocC;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function TNd.dep_008959F8(const Name: AnsiString): TNd; begin Result := nil; end;
function TNd.dep_00895F6C(var S: AnsiString; const Name: AnsiString): Boolean; begin Result := False; end;
function TNd.dep_00895E58(var I: Integer; const Name: AnsiString): Boolean; begin Result := False; end;
procedure TNd.dep_00896550(var V: TVec4; const Name: AnsiString; N: Integer); begin end;
function TNd.dep_0089847C(const Name: AnsiString): Boolean; begin Result := False; end;
function TNd.dep_00896A8C(const Name: AnsiString; Def: Integer): Integer; begin Result := 0; end;
constructor TDoc.dep_008986C0; begin end;
procedure TDoc.dep_0089917C(N: TNd); begin end;
function TDoc.dep_0089909C: Integer; begin Result := 0; end;
function TDoc.dep_008990A4(I: Integer): TNd; begin Result := nil; end;
procedure T34.dep_00425D38; begin end;
procedure T18.dep_004EEE8C(O: TObject); begin end;
procedure T1C.dep_00890CD0(const V: TVec4); begin end;
procedure T1C.dep_00890D34(I: Integer; V: Single); begin end;
procedure TP.dep_004F0888(const S: AnsiString); begin end;
function TV.dep_00543488(const A, B: AnsiString): TP; begin Result := nil; end;
procedure TV.dep_0054353C(const S: AnsiString; X: Integer); begin end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
procedure TV.sub_00543620(X: TNd);
var I, Tag, W, H: Integer; Doc: TDoc; S1, S2, S3: AnsiString; P: TP; C: TNd; V: TVec4;
begin
  F4.F34.dep_00425D38;
  Doc := dep_00894E68.dep_008986C0;
  Doc.dep_0089917C(X);
  for I := 0 to Doc.dep_0089909C - 1 do
  begin
    X := Doc.dep_008990A4(I);
    X := X.dep_008959F8('Material');
    S2 := '';
    if X.dep_00895F6C(S2, 'name') then
    begin
      X.dep_00895F6C(S3, 'Texture.Image');
      P := dep_00543488(S2, S3);
      if P <> nil then
      begin
        if X.dep_00895E58(Tag, 'Tag') then
          P.F78 := Tag;
        P.F18.dep_004EEE8C(X);
        V := dep_008F4B04;
        X.dep_00896550(V, 'TextureOffset', 3);
        P.F1C.dep_00890CD0(V);
        V := dep_008F4AF4;
        X.dep_00896550(V, 'TextureScale', 3);
        P.F20.dep_00890CD0(V);
        if X.dep_0089847C('TextureCoord') then
        begin
          C := X.dep_008959F8('TextureCoord');
          repeat
          W := C.dep_00896A8C('ImageW', 0);
          H := C.dep_00896A8C('ImageH', 0);
          P.F1C.dep_00890D34(0, C.dep_00896A8C('CoordX', 0) / W);
          P.F1C.dep_00890D34(1, 1 - C.dep_00896A8C('CoordY', 0) / H);
          P.F20.dep_00890D34(0, C.dep_00896A8C('CoordW', 0) / W);
          P.F20.dep_00890D34(1, C.dep_00896A8C('CoordH', 0) / H);
          until True;
        end;
        S1 := '[nil]';
        X.dep_00895F6C(S1, 'Texture2Name');
        if (S1 <> '') and not dep_0040BE30(S1, '[nil]') and not dep_0040BE30(S1, 'null') then
        begin
          dep_0054353C(S1, 0);
          P.dep_004F0888(S1);
        end;
      end;
    end;
  end;
  Doc.Free;
end;
end.
