unit GB00610750;
interface
type
TCanv = class(TObject)
  function dep_00432BBC(X, Y: Integer): Integer;
end;
TBmp = class(TObject)
  procedure V00; virtual;
  procedure V04; virtual;
  procedure V08; virtual;
  procedure V0C; virtual;
  procedure V10; virtual;
  procedure V14; virtual;
  procedure V18; virtual;
  procedure V1C; virtual;
  function V20: Integer; virtual;
  procedure V24; virtual;
  procedure V28; virtual;
  function V2C: Integer; virtual;
  function dep_004376EC: Byte;
  function dep_00437770(Y: Integer): Pointer;
  function dep_00437600: TCanv;
end;
TBytes = array[0..MaxInt div 2] of Byte;
PBytes = ^TBytes;
function dep_00431368(C: Integer): Integer;
function dep_00891324(C: Integer): Byte;
function dep_00891328(C: Integer): Byte;
function dep_0089132C(C: Integer): Byte;
function dep_00891330(C: Integer): Byte;
procedure sub_00610750(Bmp: TBmp; X, Y: Integer; var R, G, B, A: Single); stdcall;
implementation
function TCanv.dep_00432BBC(X, Y: Integer): Integer; begin Result := 0; end;
procedure TBmp.V00; begin end; procedure TBmp.V04; begin end; procedure TBmp.V08; begin end; procedure TBmp.V0C; begin end;
procedure TBmp.V10; begin end; procedure TBmp.V14; begin end; procedure TBmp.V18; begin end; procedure TBmp.V1C; begin end;
function TBmp.V20: Integer; begin Result := 0; end;
procedure TBmp.V24; begin end; procedure TBmp.V28; begin end;
function TBmp.V2C: Integer; begin Result := 0; end;
function TBmp.dep_004376EC: Byte; begin Result := 0; end;
function TBmp.dep_00437770(Y: Integer): Pointer; begin Result := nil; end;
function TBmp.dep_00437600: TCanv; begin Result := nil; end;
function dep_00431368(C: Integer): Integer; begin Result := 0; end;
function dep_00891324(C: Integer): Byte; begin Result := 0; end;
function dep_00891328(C: Integer): Byte; begin Result := 0; end;
function dep_0089132C(C: Integer): Byte; begin Result := 0; end;
function dep_00891330(C: Integer): Byte; begin Result := 0; end;
procedure sub_00610750(Bmp: TBmp; X, Y: Integer; var R, G, B, A: Single); stdcall;
var P: PBytes; C: Integer;
begin
  try
    if (Bmp <> nil) and (X >= 0) and (X < Bmp.V2C) and (Y >= 0) and (Y < Bmp.V20) then
      if Bmp.dep_004376EC = 7 then
      begin
        P := Bmp.dep_00437770(Y);
        B := P[X * 4] / 255;
        G := P[X * 4 + 1] / 255;
        R := P[X * 4 + 2] / 255;
        A := P[X * 4 + 3] / 255;
      end
      else
      begin
        C := dep_00431368(Bmp.dep_00437600.dep_00432BBC(X, Y));
        R := dep_00891324(C) / 255;
        G := dep_00891328(C) / 255;
        B := dep_0089132C(C) / 255;
        A := dep_00891330(C) / 255;
      end;
  except
  end;
end;
end.
