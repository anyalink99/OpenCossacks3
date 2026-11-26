unit GB007179A4;
interface
type
TPoint = record X, Y: Integer; end;
TRect = record TopLeft, BottomRight: TPoint; end;
PRect = ^TRect;
TC = class(TObject)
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
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  function GetR: TRect; virtual;
  function dep_0048B64C(const P: TPoint): TPoint;
end;
TF = class(TObject)
  function dep_0057C5A4: TC;
end;
TV = class(TObject)
  Pad0: array[0..$54-5] of Byte;
  F54: TF;
  Pad1: array[0..$1C0-$58-1] of Byte;
  F1C0: TRect;
  procedure sub_007179A4(B: Boolean);
end;
function dep_00408844(R: PRect): LongBool; stdcall;
implementation
procedure TC.V0; begin end;
procedure TC.V1; begin end;
procedure TC.V2; begin end;
procedure TC.V3; begin end;
procedure TC.V4; begin end;
procedure TC.V5; begin end;
procedure TC.V6; begin end;
procedure TC.V7; begin end;
procedure TC.V8; begin end;
procedure TC.V9; begin end;
procedure TC.V10; begin end;
procedure TC.V11; begin end;
procedure TC.V12; begin end;
procedure TC.V13; begin end;
procedure TC.V14; begin end;
procedure TC.V15; begin end;
procedure TC.V16; begin end;
function TC.GetR: TRect; begin end;
function TC.dep_0048B64C(const P: TPoint): TPoint; begin end;
function TF.dep_0057C5A4: TC; begin Result := nil; end;
function dep_00408844(R: PRect): LongBool; stdcall; begin Result := False; end;
procedure TV.sub_007179A4(B: Boolean);
var R: TRect;
begin
  if B and (F54 <> nil) and (F54.dep_0057C5A4 <> nil) then begin
    R := F54.dep_0057C5A4.GetR;
    F1C0 := R;
    F1C0.TopLeft := F54.dep_0057C5A4.dep_0048B64C(F1C0.TopLeft);
    F1C0.BottomRight := F54.dep_0057C5A4.dep_0048B64C(F1C0.BottomRight);
    dep_00408844(@F1C0);
  end else dep_00408844(nil);
end;
end.
