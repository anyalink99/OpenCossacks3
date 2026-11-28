unit GB00707FD4;
interface
type
TI = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: Pointer;
  destructor Destroy; override;
end;
PArr = ^TArr;
TArr = array[0..1000] of TI;
TL = class(TObject)
  F4: Integer;
  F8: PArr;
  FC: Integer;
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
  procedure V17; virtual;
  procedure V18; virtual;
end;
TX = class(TObject)
  Pad0: array[0..$84-5] of Byte;
  F84, F88, F8C: TL;
  procedure dep_0051AA34(X: TI);
  procedure dep_00520418(X: TI);
  procedure dep_00520424(X: TI);
  procedure sub_00707FD4;
end;
implementation
destructor TI.Destroy; begin end;
procedure TL.V0; begin end;
procedure TL.V1; begin end;
procedure TL.V2; begin end;
procedure TL.V3; begin end;
procedure TL.V4; begin end;
procedure TL.V5; begin end;
procedure TL.V6; begin end;
procedure TL.V7; begin end;
procedure TL.V8; begin end;
procedure TL.V9; begin end;
procedure TL.V10; begin end;
procedure TL.V11; begin end;
procedure TL.V12; begin end;
procedure TL.V13; begin end;
procedure TL.V14; begin end;
procedure TL.V15; begin end;
procedure TL.V16; begin end;
procedure TL.V17; begin end;
procedure TL.V18; begin end;
procedure TX.dep_0051AA34(X: TI); begin end;
procedure TX.dep_00520418(X: TI); begin end;
procedure TX.dep_00520424(X: TI); begin end;
procedure TX.sub_00707FD4;
var I: Integer; X1, X2, X3: TI;
begin
  for I := 0 to F84.FC - 1 do begin
    X1 := F84.F8^[I];
    dep_0051AA34(X1);
    if X1.F14 <> nil then FreeMem(X1.F14);
    X1.Destroy;
  end;
  F84.V18;
  repeat
  for I := 0 to F88.FC - 1 do begin
    X2 := F88.F8^[I];
    dep_00520418(X2);
    X2.Destroy;
  end;
  until True;
  F88.V18;
  for I := 0 to F8C.FC - 1 do begin
    X3 := F8C.F8^[I];
    dep_00520424(X3);
    X3.Destroy;
  end;
  F8C.V18;
end;
end.
