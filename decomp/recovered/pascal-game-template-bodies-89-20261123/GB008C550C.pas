unit GB008C550C;
interface
type
TRect = record Left, Top, Right, Bottom: Integer; end;
TODE = (odSelected, odGrayed, odDisabled, odChecked, odFocused, odDefault, odHotLight, odInactive,
  odNoAccel, odNoFocusRect, odReserved1, odReserved2, odComboBoxEdit);
TODS = set of TODE;
TSL = class(TObject)
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual;
  function Get(I: Integer): AnsiString; virtual;
  procedure V4; virtual; procedure V5; virtual;
  function GetObject(I: Integer): TObject; virtual;
end;
TFnt = class(TObject)
  procedure dep_00432038(C: Integer);
end;
TCnv = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: TFnt;
  procedure dep_004326D0(const R: TRect);
  procedure dep_00432920(X, Y: Integer; const S: AnsiString);
end;
TC00466498 = class(TObject)
  Pad0: array[0..$218-5] of Byte;
  F218: TSL;
  Pad21C: array[0..$228-$21C-1] of Byte;
  F228: TCnv;
end;
TX = class(TObject)
  procedure sub_008C550C(Control: TObject; Index: Integer; Rect: TRect; State: TODS);
end;
implementation
procedure TSL.V0; begin end; procedure TSL.V1; begin end; procedure TSL.V2; begin end;
function TSL.Get(I: Integer): AnsiString; begin end;
procedure TSL.V4; begin end; procedure TSL.V5; begin end;
function TSL.GetObject(I: Integer): TObject; begin Result := nil; end;
procedure TFnt.dep_00432038(C: Integer); begin end;
procedure TCnv.dep_004326D0(const R: TRect); begin end;
procedure TCnv.dep_00432920(X, Y: Integer; const S: AnsiString); begin end;
procedure TX.sub_008C550C(Control: TObject; Index: Integer; Rect: TRect; State: TODS);
var LB: TC00466498;
begin
  LB := Control as TC00466498;
  if not (odSelected in State) then begin
    if Integer(LB.F218.GetObject(Index)) = 1 then LB.F228.F14.dep_00432038($FF)
    else if Integer(LB.F218.GetObject(Index)) = 1 then LB.F228.F14.dep_00432038($FFFFFF);
  end;
  LB.F228.dep_004326D0(Rect);
  LB.F228.dep_00432920(Rect.Left + 2, Rect.Top, LB.F218.Get(Index));
end;
end.