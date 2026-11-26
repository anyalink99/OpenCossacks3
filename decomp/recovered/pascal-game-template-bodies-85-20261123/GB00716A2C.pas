unit GB00716A2C;
interface
type
TR16 = record A, B, C, D: Integer; end;
TW64 = class(TObject)
  procedure dep_0073DC30(P: Integer; C: Byte; A, B: Integer);
end;
TW68 = class(TObject)
  procedure dep_007415B4(P: Integer; C: Byte; A, B: Integer);
end;
TOb = class(TObject)
  procedure dep_005A6B44(A, B: Integer);
end;
TX = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: TW64;
  F68: TW68;
  Pad1: array[0..$74-$6C-1] of Byte;
  F74: Byte;
  Pad2: array[0..$94-$75-1] of Byte;
  F94: Integer;
  F98: Integer;
  F9C: Integer;
  FA0: Integer;
  FA4: TR16;
  FB4: TR16;
  Pad3: array[0..$D0-$C4-1] of Byte;
  FD0: Byte;
  Pad4: array[0..$17D-$D1-1] of Byte;
  F17D: Boolean;
  procedure dep_00716858(A, B: Integer);
  function dep_00717594: Boolean;
  function dep_007174B4: TOb;
  procedure dep_0071749C;
  procedure sub_00716A2C(P: Integer; C: Byte; A, B: Integer);
end;
procedure dep_004A229C(var D: TR16; const S: TR16);
function dep_008CECB0(const S: AnsiString): AnsiString;
implementation
procedure TW64.dep_0073DC30(P: Integer; C: Byte; A, B: Integer); begin end;
procedure TW68.dep_007415B4(P: Integer; C: Byte; A, B: Integer); begin end;
procedure TOb.dep_005A6B44(A, B: Integer); begin end;
procedure TX.dep_00716858(A, B: Integer); begin end;
function TX.dep_00717594: Boolean; begin Result := False; end;
function TX.dep_007174B4: TOb; begin Result := nil; end;
procedure TX.dep_0071749C; begin end;
procedure dep_004A229C(var D: TR16; const S: TR16); begin end;
function dep_008CECB0(const S: AnsiString): AnsiString; begin Result := ''; end;
procedure TX.sub_00716A2C(P: Integer; C: Byte; A, B: Integer);
begin
  P := P; A := A; A := A; B := B;
  try
    FD0 := C;
    F9C := F94;
    FA0 := F98;
    dep_00716858(A, B);
    F17D := False;
    if F74 = 1 then F64.dep_0073DC30(P, C, A, B)
    else if F74 = 2 then F68.dep_007415B4(P, C, A, B);
    dep_004A229C(FA4, FB4);
    if not dep_00717594 then dep_007174B4.dep_005A6B44(A, B);
  except
    dep_008CECB0('OnException: MouseMove');
    dep_0071749C;
  end;
end;
end.
