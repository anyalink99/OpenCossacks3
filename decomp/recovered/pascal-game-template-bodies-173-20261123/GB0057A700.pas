unit GB0057A700;
interface
type
TVideoMode = packed record
  Width: Word;
  Height: Word;
  Bits: Byte;
  Pad: Byte;
  Name: AnsiString;
end;
TS = class(TObject)
  function dep_0047A1D0: Integer;
  function dep_0047A1C4: Integer;
end;
PS = ^TS;
TDM = packed record
  Pad0: array[0..$23] of Byte;
  dmSize: Word;
  Pad1: Word;
  dmFields: Cardinal;
  Pad2: array[0..$67-$2C] of Byte;
  BitsPerPel: Cardinal;
  PelsWidth: Cardinal;
  PelsHeight: Cardinal;
  Pad3: array[0..$9B-$74] of Byte;
end;
TM5 = packed record
  W: Word;
  H: Word;
  B: Byte;
end;
var
  dep_008F701C: Integer;
  dep_00903874: array of TVideoMode;
  dep_008FCD5C: PS;
  dep_008F7024: array[0..13] of TM5;
function dep_004089EC(W: Cardinal): Cardinal; stdcall;
function dep_004085CC(DC: Cardinal; I: Integer): Integer; stdcall;
function dep_00408CFC(W: Cardinal; DC: Cardinal): Integer; stdcall;
function dep_00408954(N: PChar; I: Cardinal; var DM: TDM): LongBool; stdcall;
function dep_004087E4(var DM: TDM; F: Cardinal): Integer; stdcall;
procedure dep_0057A5A4(var DM: TDM);
procedure sub_0057A700;
implementation
function dep_00408954(N: PChar; I: Cardinal; var DM: TDM): LongBool; stdcall; begin Result := False; end;
function dep_004087E4(var DM: TDM; F: Cardinal): Integer; stdcall; begin Result := 0; end;
procedure dep_0057A5A4(var DM: TDM); begin end;
function TS.dep_0047A1D0: Integer; begin Result := 0; end;
function TS.dep_0047A1C4: Integer; begin Result := 0; end;
function dep_004089EC(W: Cardinal): Cardinal; stdcall; begin Result := 0; end;
function dep_004085CC(DC: Cardinal; I: Integer): Integer; stdcall; begin Result := 0; end;
function dep_00408CFC(W: Cardinal; DC: Cardinal): Integer; stdcall; begin Result := 0; end;
procedure sub_0057A700;
var
  DC: Cardinal;
  DM: TDM;
  I: Cardinal;
  Done: Boolean;
  J: Integer;
begin
  if dep_008F701C <= 0 then begin
    SetLength(dep_00903874, $400);
    dep_008F701C := 1;
    DC := dep_004089EC(0);
    with dep_00903874[0] do
    try
      Bits := dep_004085CC(DC, 12) * dep_004085CC(DC, 14);
      Width := dep_008FCD5C^.dep_0047A1D0;
      Height := dep_008FCD5C^.dep_0047A1C4;
      Name := 'default';
    finally
      dep_00408CFC(0, DC);
    end;
    I := 0;
    repeat
      Done := not dep_00408954(nil, I, DM);
      dep_0057A5A4(DM);
      Inc(I);
    until Done or (dep_008F701C >= $400);
    DM.BitsPerPel := 8;
    DM.PelsWidth := $2A;
    DM.PelsHeight := $25;
    DM.dmFields := $1C0000;
    if dep_004087E4(DM, 6) <> 0 then begin
      J := 0;
      while (J < 14) and (dep_008F701C < $400) do begin
        DM.dmSize := $9C;
        with dep_008F7024[J] do begin
          DM.BitsPerPel := B;
          DM.PelsWidth := W;
          DM.PelsHeight := H;
        end;
        DM.dmFields := $1C0000;
        dep_0057A5A4(DM);
        Inc(J);
      end;
    end;
  end;
end;
end.
