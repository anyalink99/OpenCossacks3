unit GB00716F68;
interface
type
TPt = packed record X, Y: Integer; end;
TVec = record X, Y, Z: Single; end;
TW1 = class(TObject)
  procedure dep_0073E814(A: Integer; B: Byte; R: TPt; W: Integer);
end;
TW2 = class(TObject)
  procedure dep_00741C00(A: Integer; B: Byte; R: TPt; W: Integer);
end;
TW3 = class(TObject)
  procedure dep_005A6B44(X, Y: Integer);
end;
{$A1}
TV00716F68 = class(TObject)
  Pad0: array[0..95] of Byte;
  F64: TW1;
  F68: TW2;
  Pad1: array[0..7] of Byte;
  F74: Byte;
  Pad2: array[0..30] of Byte;
  F94: Integer;
  F98: Integer;
  Pad3: array[0..7] of Byte;
  FA4: TVec;
  Pad4: array[0..3] of Byte;
  FB4: TVec;
  procedure dep_00716858(X, Y: Integer);
  function dep_007174B4: TW3;
  procedure dep_0071749C;
  procedure sub_00716F68(A: Integer; B: Byte; R: TPt; W: Integer);
end;
{$A8}
procedure dep_004A229C(var A: TVec; const B: TVec);
function dep_008CECB0(const S: AnsiString): AnsiString;
implementation
procedure TW1.dep_0073E814(A: Integer; B: Byte; R: TPt; W: Integer); begin end;
procedure TW2.dep_00741C00(A: Integer; B: Byte; R: TPt; W: Integer); begin end;
procedure TW3.dep_005A6B44(X, Y: Integer); begin end;
procedure TV00716F68.dep_00716858(X, Y: Integer); begin end;
function TV00716F68.dep_007174B4: TW3; begin Result := nil; end;
procedure TV00716F68.dep_0071749C; begin end;
procedure dep_004A229C(var A: TVec; const B: TVec); begin end;
function dep_008CECB0(const S: AnsiString): AnsiString; begin Result := ''; end;
procedure TV00716F68.sub_00716F68(A: Integer; B: Byte; R: TPt; W: Integer);
var SA: Pointer absolute Self; BA: Byte absolute B;
begin
  try
    dep_00716858(F94, F98);
    if F74 = 1 then F64.dep_0073E814(A, B, R, W)
    else if F74 = 2 then F68.dep_00741C00(A, B, R, W);
    dep_004A229C(FA4, FB4);
    dep_007174B4.dep_005A6B44(F94, F98);
  except
    dep_008CECB0('OnException: MouseWheelDown');
    dep_0071749C;
  end;
end;
end.
