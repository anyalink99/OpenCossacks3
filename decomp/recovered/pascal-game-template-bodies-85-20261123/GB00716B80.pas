unit GB00716B80;
interface
type
TPt = packed record X, Y: Integer; end;
TR30 = record A: Integer; end;
TRA4 = record A: array[0..3] of Integer; end;
TQ = class(TObject)
  procedure dep_005A6B44(A, B: Integer);
end;
TM1 = class(TObject)
  procedure dep_0073E7BC(P1: Pointer; P2: Byte; A1: Byte; A2, A3: Integer);
end;
TM2 = class(TObject)
  procedure dep_007417E4(P1: Pointer; P2: Byte; A1: Byte; A2, A3: Integer);
end;
TX = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TR30;
  Pad1: array[0..$64-$34-1] of Byte;
  F64: TM1;
  F68: TM2;
  Pad2: array[0..$74-$6C-1] of Byte;
  F74: Byte;
  Pad3: array[0..$A4-$75-1] of Byte;
  FA4: TRA4;
  FB4: TRA4;
  Pad4: array[0..$D0-$C4-1] of Byte;
  FD0: Byte;
  Pad5: array[0..$E8-$D1-1] of Byte;
  FE8: Boolean;
  FE9: Boolean;
  Pad6: array[0..$16D-$EA-1] of Byte;
  F16D: TPt;
  procedure dep_00716858(A, B: Integer);
  function dep_007174B4: TQ;
  procedure dep_0071749C;
  procedure sub_00716B80(P1: Pointer; P2: Byte; A1: Byte; A2, A3: Integer);
end;
procedure dep_0057A980(var R: TR30);
function dep_00423680(A, B: Integer): TPt;
procedure dep_004A229C(var A: TRA4; var B: TRA4);
function dep_008CECB0(const S: AnsiString): AnsiString;
implementation
procedure TQ.dep_005A6B44(A, B: Integer); begin end;
procedure TM1.dep_0073E7BC(P1: Pointer; P2: Byte; A1: Byte; A2, A3: Integer); begin end;
procedure TM2.dep_007417E4(P1: Pointer; P2: Byte; A1: Byte; A2, A3: Integer); begin end;
procedure TX.dep_00716858(A, B: Integer); begin end;
function TX.dep_007174B4: TQ; begin Result := nil; end;
procedure TX.dep_0071749C; begin end;
procedure dep_0057A980(var R: TR30); begin end;
function dep_00423680(A, B: Integer): TPt; begin end;
procedure dep_004A229C(var A: TRA4; var B: TRA4); begin end;
function dep_008CECB0(const S: AnsiString): AnsiString; begin end;
procedure TX.sub_00716B80(P1: Pointer; P2: Byte; A1: Byte; A2, A3: Integer);
begin
  try
    dep_0057A980(F30);
    FD0 := A1;
    F16D := dep_00423680(A2, A3);
    dep_00716858(A2, A3);
    if F74 = 1 then
      F64.dep_0073E7BC(P1, P2, A1, A2, A3)
    else if F74 = 2 then
      F68.dep_007417E4(P1, P2, A1, A2, A3);
    FE8 := True;
    FE9 := False;
    dep_004A229C(FA4, FB4);
    dep_007174B4.dep_005A6B44(A2, A3);
  except
    dep_008CECB0('OnException: MouseDown');
    dep_0071749C;
  end;
end;
end.
