//sym TV00716CE0.sub_00716CE0
unit GB00716CE0;
interface
type
TPt = record X, Y: Integer; end;
TVec = record X, Y, Z: Single; end;
TW1 = class(TObject)
  procedure dep_0073E7D4(A: Integer; B: Byte; P3: Byte; X, Y: Integer);
end;
TW2 = class(TObject)
  procedure dep_0074191C(A: Integer; B: Byte; P3: Byte; X, Y: Integer);
end;
TW3 = class(TObject)
  procedure dep_005A6B44(X, Y: Integer);
end;
{$A1}
TV00716CE0 = class(TObject)
  Pad0: array[0..95] of Byte;
  F64: TW1;
  F68: TW2;
  Pad1: array[0..7] of Byte;
  F74: Byte;
  Pad2: array[0..46] of Byte;
  FA4: TVec;
  Pad3: array[0..3] of Byte;
  FB4: TVec;
  Pad4: array[0..15] of Byte;
  FD0: Byte;
  Pad5: array[0..23] of Byte;
  FE9: Boolean;
  Pad6: array[0..138] of Byte;
  F175: TPt;
  procedure dep_00716858(X, Y: Integer);
  function dep_007174B4: TW3;
  procedure dep_0071749C;
  procedure sub_00716CE0(A: Integer; B: Byte; P3: Byte; X, Y: Integer);
end;
{$A8}
function dep_00423680(X, Y: Integer): TPt;
procedure dep_004A229C(var A: TVec; const B: TVec);
function dep_008CECB0(const S: AnsiString): AnsiString;
implementation
procedure TW1.dep_0073E7D4(A: Integer; B: Byte; P3: Byte; X, Y: Integer); begin end;
procedure TW2.dep_0074191C(A: Integer; B: Byte; P3: Byte; X, Y: Integer); begin end;
procedure TW3.dep_005A6B44(X, Y: Integer); begin end;
procedure TV00716CE0.dep_00716858(X, Y: Integer); begin end;
function TV00716CE0.dep_007174B4: TW3; begin Result := nil; end;
procedure TV00716CE0.dep_0071749C; begin end;
function dep_00423680(X, Y: Integer): TPt; begin Result.X := 0; end;
procedure dep_004A229C(var A: TVec; const B: TVec); begin end;
function dep_008CECB0(const S: AnsiString): AnsiString; begin Result := ''; end;
procedure TV00716CE0.sub_00716CE0(A: Integer; B: Byte; P3: Byte; X, Y: Integer);
begin
  try
    FD0 := P3;
    F175 := dep_00423680(X, Y);
    dep_00716858(X, Y);
    if F74 = 1 then F64.dep_0073E7D4(A, B, P3, X, Y)
    else if F74 = 2 then F68.dep_0074191C(A, B, P3, X, Y);
    FE9 := True;
    dep_004A229C(FA4, FB4);
    dep_007174B4.dep_005A6B44(X, Y);
  except
    dep_008CECB0('OnException: MouseUp');
    dep_0071749C;
  end;
end;
end.
