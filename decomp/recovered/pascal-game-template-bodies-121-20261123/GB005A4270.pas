unit GB005A4270;
interface
uses GC005A4270;
type
TNd = class(TObject)
  Pad0: array[0..$F] of Byte;
  F14: AnsiString;
  procedure dep_00895F6C(var S: AnsiString; const Name: AnsiString);
  function dep_00895E58(var I: Integer; const Name: AnsiString): Boolean;
  function dep_008959F8(const Name: AnsiString): TObject;
  function dep_00896BAC(const Name, Def: AnsiString): AnsiString;
  function dep_00896A8C(const Name: AnsiString; Def: Integer): Integer;
  function dep_00896CD4(const Name: AnsiString; const Def: TVec4; N: Integer): TVec4;
end;
TL = class(TObject)
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TNd;
end;
TR = class(TObject)
  F4: AnsiString;
  F8: AnsiString;
end;
T4C = class(TObject)
  procedure dep_0053C244;
  function dep_0053C214: TR;
end;
T30 = class(TObject)
  procedure dep_004EEE8C(O: TObject);
end;
TPP = record
  F0: Integer;
  F4: TVec4;
  F14: Integer;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
end;
PPP = ^TPP;
TF = object
  Pad0: array[0..$2F] of Byte;
  F30: T30;
  Pad1: array[0..$13] of Byte;
  F48: Integer;
  F4C: T4C;
  F50: AnsiString;
  function dep_0053CF38(I: Integer): PPP;
end;
PF = ^TF;
TV = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: PF;
  F10: AnsiString;
  F14: AnsiString;
  procedure sub_005A4270(Node: TNd);
end;
procedure dep_0053CF50(var F: TF; I: Integer);
procedure dep_0053CF60(var F: TF; I: Integer);
procedure dep_0053CF08(var F: TF; I: Integer);
function dep_0040C9B4(const S: AnsiString; Def: Integer): Integer;
implementation
procedure TNd.dep_00895F6C(var S: AnsiString; const Name: AnsiString); begin end;
function TNd.dep_00895E58(var I: Integer; const Name: AnsiString): Boolean; begin Result := False; end;
function TNd.dep_008959F8(const Name: AnsiString): TObject; begin Result := nil; end;
function TNd.dep_00896BAC(const Name, Def: AnsiString): AnsiString; begin end;
function TNd.dep_00896A8C(const Name: AnsiString; Def: Integer): Integer; begin Result := 0; end;
function TNd.dep_00896CD4(const Name: AnsiString; const Def: TVec4; N: Integer): TVec4; begin end;
function TL.dep_008959B0: Integer; begin Result := 0; end;
function TL.dep_00895D5C(I: Integer): TNd; begin Result := nil; end;
procedure T4C.dep_0053C244; begin end;
function T4C.dep_0053C214: TR; begin Result := nil; end;
procedure T30.dep_004EEE8C(O: TObject); begin end;
procedure dep_0053CF50(var F: TF; I: Integer); begin end;
procedure dep_0053CF60(var F: TF; I: Integer); begin end;
procedure dep_0053CF08(var F: TF; I: Integer); begin end;
function TF.dep_0053CF38(I: Integer): PPP; begin Result := nil; end;
function dep_0040C9B4(const S: AnsiString; Def: Integer): Integer; begin Result := 0; end;
procedure TV.sub_005A4270(Node: TNd);
var I: Integer; R: TR; L: TL; P: PPP; N: TNd; X: Integer;
begin
  Node := Node;
  if Node <> nil then
  begin
    Node.dep_00895F6C(F10, 'Name');
    FC.F50 := F10;
    Node.dep_00895F6C(F14, 'FontFile');
    if Node.dep_00895E58(I, 'HSpace') then dep_0053CF50(FC^, I);
    if Node.dep_00895E58(I, 'VSpace') then dep_0053CF60(FC^, I);
    if Node.dep_00895E58(I, 'CharHeight') then FC.F48 := I;
    if Node.dep_00895E58(I, 'MaxChar') then dep_0053CF08(FC^, I);
    FC.F4C.dep_0053C244;
    L := TL(Node.dep_008959F8('Family'));
    if L <> nil then
      for I := 0 to L.dep_008959B0 - 1 do
      begin
        N := L.dep_00895D5C(I);
        R := FC.F4C.dep_0053C214;
        R.F4 := N.dep_00896BAC('FontName', '');
        R.F8 := N.dep_00896BAC('StyleName', '');
      end;
    FC.F30.dep_004EEE8C(Node.dep_008959F8('Material'));
    L := TL(Node.dep_008959F8('info'));
    if L <> nil then
      for I := 0 to L.dep_008959B0 - 1 do
      begin
        N := L.dep_00895D5C(I);
        X := dep_0040C9B4(N.F14, -1);
        P := FC^.dep_0053CF38(X);
        if P <> nil then
        begin
          P.F0 := N.dep_00896A8C('Width', 0);
          P.F1C := N.dep_00896A8C('OffsX', 0);
          P.F20 := N.dep_00896A8C('OffsY', 0);
          P.F14 := N.dep_00896A8C('PixelW', 0);
          P.F18 := N.dep_00896A8C('PixelH', 0);
          P.F4 := N.dep_00896CD4('Rect', dep_008F4B04, 4);
        end;
      end;
  end;
end;
end.
