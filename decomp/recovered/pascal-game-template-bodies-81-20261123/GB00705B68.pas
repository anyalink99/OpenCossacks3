unit GB00705B68;
{$G+}
interface
uses GC00705B68;
type
TCrd = record X, Y: SmallInt; end;
TInfo = record Size, Cur: TCrd; Attr: Word; Win: array[0..3] of SmallInt; Max: TCrd; end;
var dep_00905138: AnsiString;
function dep_004082C4(N: Integer): Cardinal; stdcall;
function dep_0040822C(H: Cardinal; var I: TInfo): LongBool; stdcall;
function dep_004083DC(H: Cardinal; C: TCrd): LongBool; stdcall;
function dep_00405ADC(var T: TextFile; const S: AnsiString): Pointer;
procedure dep_00403E68(P: Pointer);
procedure sub_00705B68;
implementation
function dep_004082C4(N: Integer): Cardinal; stdcall; begin Result := 0; end;
function dep_0040822C(H: Cardinal; var I: TInfo): LongBool; stdcall; begin Result := False; end;
function dep_004083DC(H: Cardinal; C: TCrd): LongBool; stdcall; begin Result := False; end;
function dep_00405ADC(var T: TextFile; const S: AnsiString): Pointer; begin Result := nil; end;
procedure dep_00403E68(P: Pointer); begin end;
procedure sub_00705B68;
var C: TCrd; Info: TInfo; H: Cardinal; I: Integer;
begin
  H := dep_004082C4(-11);
  dep_0040822C(H, Info);
  for I := 1 to Info.Size.Y do
    dep_00403E68(dep_00405ADC(dep_008FD21C, ''));
  C.X := 0;
  C.Y := 0;
  dep_004083DC(H, C);
  dep_00905138 := '';
end;
end.
