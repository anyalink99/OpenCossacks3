unit GB007759D4;
{$G+}
interface
uses GC007759D4;
type
TR = class(TObject)
  function dep_00896BAC(const Name, Def: AnsiString): AnsiString;
  function dep_00896B1C(const Name: AnsiString; Def: Single): Single;
  function dep_00896A8C(const Name: AnsiString; Def: Integer): Integer;
  function dep_008967B4(const Name: AnsiString; Def: Boolean): Boolean;
  function dep_00896CD4(const Name: AnsiString; const Def: TVec4; N: Integer): TVec4;
  function dep_008959F8(const Name: AnsiString): TObject;
end;
TD008986C0 = class(TObject)
  constructor dep_008986C0;
  procedure dep_0089917C(R: TR);
  function dep_0089909C: Integer;
  function dep_008990A4(I: Integer): TR;
end;
TD008986C0C = class of TD008986C0;
TG = class(TObject)
  procedure dep_00890CD0(const V: TVec4);
end;
TP = class(TObject)
  procedure dep_008776B8(O: TObject);
end;
TQ = class(TObject)
  procedure dep_005A2028(O: TObject);
end;
TV = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TG;
  Pad1: array[0..$1FC-$48-1] of Byte;
  F1FC: Boolean;
  Pad2: array[0..$200-$1FD-1] of Byte;
  F200: TP;
  Pad3: array[0..$20C-$204-1] of Byte;
  F20C, F20D: Byte;
  Pad4: array[0..$21C-$20E-1] of Byte;
  F21C: TQ;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14(B: Boolean); virtual;
  procedure dep_00774020(A: Integer);
  procedure dep_0077402C(A: Integer);
  procedure dep_00876B7C(A: Single);
  procedure dep_00876B9C(A: Single);
  procedure sub_007759D4(R: TR);
end;
var dep_00894E68: TD008986C0C;
function dep_00895358(const A: array of AnsiString; const S: AnsiString; D: Integer): Byte;
implementation
function TR.dep_00896BAC(const Name, Def: AnsiString): AnsiString; begin Result := ''; end;
function TR.dep_00896B1C(const Name: AnsiString; Def: Single): Single; begin Result := 0; end;
function TR.dep_00896A8C(const Name: AnsiString; Def: Integer): Integer; begin Result := 0; end;
function TR.dep_008967B4(const Name: AnsiString; Def: Boolean): Boolean; begin Result := False; end;
function TR.dep_00896CD4(const Name: AnsiString; const Def: TVec4; N: Integer): TVec4; begin end;
function TR.dep_008959F8(const Name: AnsiString): TObject; begin Result := nil; end;
constructor TD008986C0.dep_008986C0; begin end;
procedure TD008986C0.dep_0089917C(R: TR); begin end;
function TD008986C0.dep_0089909C: Integer; begin Result := 0; end;
function TD008986C0.dep_008990A4(I: Integer): TR; begin Result := nil; end;
procedure TG.dep_00890CD0(const V: TVec4); begin end;
procedure TP.dep_008776B8(O: TObject); begin end;
procedure TQ.dep_005A2028(O: TObject); begin end;
procedure TV.V0; begin end;
procedure TV.V1; begin end;
procedure TV.V2; begin end;
procedure TV.V3; begin end;
procedure TV.V4; begin end;
procedure TV.V5; begin end;
procedure TV.V6; begin end;
procedure TV.V7; begin end;
procedure TV.V8; begin end;
procedure TV.V9; begin end;
procedure TV.V10; begin end;
procedure TV.V11; begin end;
procedure TV.V12; begin end;
procedure TV.V13; begin end;
procedure TV.V14(B: Boolean); begin end;
procedure TV.dep_00774020(A: Integer); begin end;
procedure TV.dep_0077402C(A: Integer); begin end;
procedure TV.dep_00876B7C(A: Single); begin end;
procedure TV.dep_00876B9C(A: Single); begin end;
function dep_00895358(const A: array of AnsiString; const S: AnsiString; D: Integer): Byte; begin Result := 0; end;
procedure TV.sub_007759D4(R: TR);
var I: Integer; L: TD008986C0;
begin
  if R <> nil then begin
    L := dep_00894E68.dep_008986C0;
    L.dep_0089917C(R);
    for I := 0 to L.dep_0089909C - 1 do begin
      R := L.dep_008990A4(I);
      dep_00774020(R.dep_00896A8C('ImageWidth', 256));
      dep_0077402C(R.dep_00896A8C('ImageHeight', 256));
      F1FC := R.dep_008967B4('FrustumVisible', False);
      dep_00876B7C(R.dep_00896B1C('Width', 256));
      dep_00876B9C(R.dep_00896B1C('Height', 256));
      F20C := dep_00895358(dep_008FACF4, R.dep_00896BAC('VAlign', ''), F20C);
      F20D := dep_00895358(dep_008FACD4, R.dep_00896BAC('HAlign', ''), F20D);
      F44.dep_00890CD0(R.dep_00896CD4('Position', dep_008F4B04, 4));
      V14(R.dep_008967B4('Visible', False));
      F200.dep_008776B8(R.dep_008959F8('FrustumLineStyle'));
      F21C.dep_005A2028(R.dep_008959F8('PrimitiveCollection'));
    end;
    L.Free;
  end;
end;

end.
