unit GB0057B550;
interface
type TS = class(TObject)
  procedure dep_004D12D8;
end;
TW = class(TObject)
  procedure dep_0048BD40(B: Boolean);
  procedure dep_0048BAEC(B: Boolean);
end;
TX = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TS;
  Pad1: array[0..$5C-$34-1] of Byte;
  F5C: TW;
  F60: Integer;
  F64: Byte;
  F65: Boolean;
  F66: Boolean;
  procedure dep_0057B2CC;
  procedure sub_0057B550;
end;
function dep_0040897C(C, W: PChar): Integer; stdcall;
function dep_00408E5C(H, N: Integer): Boolean; stdcall;

implementation
procedure TS.dep_004D12D8; begin end;
procedure TW.dep_0048BD40(B: Boolean); begin end;
procedure TW.dep_0048BAEC(B: Boolean); begin end;
procedure TX.dep_0057B2CC; begin end;
function dep_0040897C(C, W: PChar): Integer; stdcall; begin Result := 0; end;
function dep_00408E5C(H, N: Integer): Boolean; stdcall; begin Result := False; end;
procedure TX.sub_0057B550;
var SA: Pointer absolute Self;
begin
  if F65 then
  begin
    try
      F30.dep_004D12D8;
      if F5C <> nil then
      begin
        F5C.dep_0048BD40(False);
        F5C.dep_0048BAEC(False);
      end;
    finally
      if F66 then dep_0057B2CC;
      dep_00408E5C(dep_0040897C('Shell_TrayWnd', nil), 9);
      F65 := False;
    end;
  end;
end;
end.
