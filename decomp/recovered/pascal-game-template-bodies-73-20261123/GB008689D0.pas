unit GB008689D0;
interface
type
TR = class(TObject)
  function dep_00896BAC(const Name, Def: AnsiString): AnsiString;
  function dep_00896A8C(const Name: AnsiString; Def: Integer): Integer;
  function dep_008967B4(const Name: AnsiString; Def: Boolean): Boolean;
  function dep_00896B1C(const Name: AnsiString; Def: Single): Single;
end;
TV = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: Boolean;
  Pad1: array[0..$A0-$65-1] of Byte;
  FA0, FA4, FA8, FAC, FB0: Integer;
  FB4, FB5: Byte;
  FB8, FBC: Integer;
  FC0: Single;
  FC4, FC5: Boolean;
  Pad2: array[0..$DC-$C6-1] of Byte;
  FDC: Single;
  Pad3: array[0..$FC-$E0-1] of Byte;
  FFC: AnsiString;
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
  procedure SetVisible(V: Boolean); virtual;
  procedure sub_008689D0(A: TR; Reset: Boolean);
end;
var
  dep_008FACD4: array[0..7] of AnsiString;
  dep_008FACF4: array[0..7] of AnsiString;
function dep_00895358(const Names: array of AnsiString; const S: AnsiString; Def: Integer): Byte;
implementation
function TR.dep_00896BAC(const Name, Def: AnsiString): AnsiString; begin end;
function TR.dep_00896A8C(const Name: AnsiString; Def: Integer): Integer; begin Result := 0; end;
function TR.dep_008967B4(const Name: AnsiString; Def: Boolean): Boolean; begin Result := False; end;
function TR.dep_00896B1C(const Name: AnsiString; Def: Single): Single; begin Result := 0; end;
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
procedure TV.SetVisible(V: Boolean); begin end;
function dep_00895358(const Names: array of AnsiString; const S: AnsiString; Def: Integer): Byte; begin Result := 0; end;
procedure TV.sub_008689D0(A: TR; Reset: Boolean);
begin
  if A <> nil then begin
    if Reset then begin
      FA0 := 0;
      FA4 := 0;
      FB0 := 0;
      FB8 := 0;
      FBC := 0;
      FA8 := 0;
      FAC := 0;
      FC4 := False;
      FC0 := 0;
      SetVisible(True);
      FC5 := True;
      FDC := 1;
      FFC := '';
    end;
    FA0 := A.dep_00896A8C('Width', FA0);
    FA4 := A.dep_00896A8C('Height', FA4);
    FB0 := A.dep_00896A8C('Cursor', FB0);
    FB8 := A.dep_00896A8C('PositionX', FB8);
    FBC := A.dep_00896A8C('PositionY', FBC);
    FB5 := dep_00895358(dep_008FACD4, A.dep_00896BAC('HAlign', ''), FB5);
    FB4 := dep_00895358(dep_008FACF4, A.dep_00896BAC('VAlign', ''), FB4);
    FA8 := A.dep_00896A8C('LogicWidth', FA8);
    FAC := A.dep_00896A8C('LogicHeight', FAC);
    FC4 := A.dep_008967B4('NoZWrite', FC4);
    FC0 := A.dep_00896B1C('Rotation', FC0);
    SetVisible(A.dep_008967B4('Visible', F64));
    FC5 := A.dep_008967B4('AllowScroll', FC5);
    FDC := A.dep_00896B1C('UserBlend', FDC);
    FFC := A.dep_00896BAC('StringTag', FFC);
  end;
end;
end.
