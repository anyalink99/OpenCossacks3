unit GB008CE250;
interface
type
TR = record A, B: Integer; end;
TBtns = set of 0..15;
TW3 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  function V14: Integer; virtual;
end;
TW2 = class(TObject)
  Pad0: array[0..$218-5] of Byte;
  F218: TW3;
  procedure D0; virtual; abstract;
  procedure D1; virtual; abstract;
  procedure D2; virtual; abstract;
  procedure D3; virtual; abstract;
  procedure D4; virtual; abstract;
  procedure D5; virtual; abstract;
  procedure D6; virtual; abstract;
  procedure D7; virtual; abstract;
  procedure D8; virtual; abstract;
  procedure D9; virtual; abstract;
  procedure D10; virtual; abstract;
  procedure D11; virtual; abstract;
  procedure D12; virtual; abstract;
  procedure D13; virtual; abstract;
  procedure D14; virtual; abstract;
  procedure D15; virtual; abstract;
  procedure D16; virtual; abstract;
  procedure D17; virtual; abstract;
  procedure D18; virtual; abstract;
  procedure D19; virtual; abstract;
  procedure D20; virtual; abstract;
  procedure D21; virtual; abstract;
  procedure D22; virtual; abstract;
  procedure D23; virtual; abstract;
  procedure D24; virtual; abstract;
  procedure D25; virtual; abstract;
  procedure D26; virtual; abstract;
  procedure D27; virtual; abstract;
  procedure D28; virtual; abstract;
  procedure D29; virtual; abstract;
  procedure D30; virtual; abstract;
  procedure D31; virtual; abstract;
  procedure D32; virtual; abstract;
  procedure D33; virtual; abstract;
  procedure D34; virtual; abstract;
  procedure D35; virtual; abstract;
  procedure D36; virtual; abstract;
  procedure D37; virtual; abstract;
  procedure D38; virtual; abstract;
  procedure D39; virtual; abstract;
  procedure D40; virtual; abstract;
  procedure D41; virtual; abstract;
  procedure D42; virtual; abstract;
  procedure D43; virtual; abstract;
  procedure D44; virtual; abstract;
  procedure D45; virtual; abstract;
  procedure D46; virtual; abstract;
  procedure D47; virtual; abstract;
  procedure D48; virtual; abstract;
  procedure D49; virtual; abstract;
  procedure D50; virtual; abstract;
  procedure D51; virtual; abstract;
  procedure VD0(I: Integer); virtual; abstract;
end;
TW1 = class(TObject)
  Pad0: array[0..$2F8-5] of Byte;
  F2F8: TW2;
  procedure dep_008CED18(const S: AnsiString; const R: TR);
end;
var
  dep_00905C38: Boolean;
  dep_00905C04: Boolean;
  dep_00905C18: TW1;
  dep_008FB860: TR;
  dep_008FB868: AnsiString;
procedure dep_008CFE94(const S, T: AnsiString);
procedure dep_008CEF64(B: Boolean);
function dep_00440A98(const Msg: AnsiString; DlgType: Byte; Buttons: TBtns; HelpCtx: Longint): Integer;
procedure sub_008CE250(B: Boolean; S: AnsiString);
implementation
procedure TW3.V0; begin end;
procedure TW3.V1; begin end;
procedure TW3.V2; begin end;
procedure TW3.V3; begin end;
procedure TW3.V4; begin end;
function TW3.V14: Integer; begin Result := 0; end;
procedure TW1.dep_008CED18(const S: AnsiString; const R: TR); begin end;
procedure dep_008CFE94(const S, T: AnsiString); begin end;
procedure dep_008CEF64(B: Boolean); begin end;
function dep_00440A98(const Msg: AnsiString; DlgType: Byte; Buttons: TBtns; HelpCtx: Longint): Integer; begin Result := 0; end;
procedure sub_008CE250(B: Boolean; S: AnsiString);
begin
  if not B then begin
    S := 'ASSERT'#10#13'-----------------------'#10#13 + S + #10#13'-----------------------'#10#13'Debug It?';
    if dep_00905C38 then begin
      if dep_00905C18 <> nil then begin
        dep_00905C18.dep_008CED18(S, dep_008FB860);
        dep_00905C18.F2F8.VD0(dep_00905C18.F2F8.F218.V14 - 1);
      end;
      if dep_00905C04 then dep_008CFE94(S, dep_008FB868);
    end else begin
      case dep_00440A98(S + #10#13 + 'Cancel to disable assertion', 1, [0, 3, 6], 0) of
        6: dep_008CEF64(True);
        2: dep_00905C38 := True;
      end;
    end;
  end;
end;
end.
