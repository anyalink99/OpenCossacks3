unit GB00712E88;
interface
type
TR = record L, T, R, B: Integer; end;
TW0 = class(TObject)
  Pad0: array[0..95] of Byte;
  F64: Byte;
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual;
  procedure V4; virtual; procedure V5; virtual; procedure V6; virtual; procedure V7; virtual;
  procedure V8; virtual; procedure V9; virtual; procedure V10; virtual; procedure V11; virtual;
  procedure V12; virtual; procedure V13; virtual;
  procedure V14(B: Byte); virtual;
end;
TW2 = class(TObject)
  procedure dep_004328B8(const R: TR; G: TObject);
end;
TW1 = class(TObject)
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual;
  procedure V4; virtual; procedure V5; virtual; procedure V6; virtual; procedure V7; virtual;
  function V8: Integer; virtual; procedure V9; virtual; procedure V10; virtual;
  function V11: Integer; virtual;
  procedure V12; virtual;
  procedure V13(I: Integer); virtual;
  procedure V14; virtual; procedure V15; virtual;
  procedure V16(I: Integer); virtual;
  procedure dep_004386F4(B: Byte);
  function dep_00437600: TW2;
end;
TW3 = class(TObject)
  procedure dep_004D24D8(I: Integer);
  function dep_004D15B8: TObject;
end;
TW4 = class(TObject)
  function dep_0057C968: TW3;
end;
TV00712E88 = class(TObject)
  Pad0: array[0..79] of Byte;
  F54: TW4;
  Pad1: array[0..315] of Byte;
  F194: TW1;
  function dep_00710248: TW0;
  procedure dep_0071749C;
  procedure sub_00712E88(A: Boolean);
end;
function dep_004236A8(A, B, C, D: Integer): TR;
implementation
procedure TW0.V0; begin end; procedure TW0.V1; begin end; procedure TW0.V2; begin end; procedure TW0.V3; begin end;
procedure TW0.V4; begin end; procedure TW0.V5; begin end; procedure TW0.V6; begin end; procedure TW0.V7; begin end;
procedure TW0.V8; begin end; procedure TW0.V9; begin end; procedure TW0.V10; begin end; procedure TW0.V11; begin end;
procedure TW0.V12; begin end; procedure TW0.V13; begin end; procedure TW0.V14(B: Byte); begin end;
procedure TW2.dep_004328B8(const R: TR; G: TObject); begin end;
procedure TW1.V0; begin end; procedure TW1.V1; begin end; procedure TW1.V2; begin end; procedure TW1.V3; begin end;
procedure TW1.V4; begin end; procedure TW1.V5; begin end; procedure TW1.V6; begin end; procedure TW1.V7; begin end;
function TW1.V8: Integer; begin Result := 0; end; procedure TW1.V9; begin end; procedure TW1.V10; begin end;
function TW1.V11: Integer; begin Result := 0; end; procedure TW1.V12; begin end; procedure TW1.V13(I: Integer); begin end;
procedure TW1.V14; begin end; procedure TW1.V15; begin end; procedure TW1.V16(I: Integer); begin end;
procedure TW1.dep_004386F4(B: Byte); begin end;
function TW1.dep_00437600: TW2; begin Result := nil; end;
procedure TW3.dep_004D24D8(I: Integer); begin end;
function TW3.dep_004D15B8: TObject; begin Result := nil; end;
function TW4.dep_0057C968: TW3; begin Result := nil; end;
function TV00712E88.dep_00710248: TW0; begin Result := nil; end;
procedure TV00712E88.dep_0071749C; begin end;
function dep_004236A8(A, B, C, D: Integer): TR; begin Result.L := 0; end;
procedure TV00712E88.sub_00712E88(A: Boolean);
var Old: Byte; Bmp: TObject; C: TW1;
begin
  try
    try
      Bmp := nil;
      Old := dep_00710248.F64;
      if A then dep_00710248.V14(0);
      F54.dep_0057C968.dep_004D24D8(0);
      Bmp := F54.dep_0057C968.dep_004D15B8;
      C := F194;
      C.V16($100);
      C.V13($C0);
      C.dep_004386F4(6);
      C.dep_00437600.dep_004328B8(dep_004236A8(0, 0, C.V11, C.V8), Bmp);
    finally
      if A then dep_00710248.V14(Old);
      Bmp.Free;
    end;
  except
    dep_0071749C;
  end;
end;
end.
