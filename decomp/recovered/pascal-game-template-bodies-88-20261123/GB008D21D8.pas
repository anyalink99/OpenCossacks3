unit GB008D21D8;
//sym TXVideoPlayer.slot21
interface
type
I54 = interface(IUnknown)
    procedure D0; stdcall;
    procedure D1; stdcall;
    procedure D2; stdcall;
    procedure D3; stdcall;
    procedure D4; stdcall;
    function M(A, B: Integer): HResult; stdcall;
end;
I50 = interface(IUnknown)
    procedure D0; stdcall;
    procedure D1; stdcall;
    procedure D2; stdcall;
    procedure D3; stdcall;
    procedure D4; stdcall;
    procedure D5; stdcall;
    function M: HResult; stdcall;
end;
I5C = interface(IUnknown)
    procedure D0; stdcall;
    procedure D1; stdcall;
    procedure D2; stdcall;
    procedure D3; stdcall;
    procedure D4; stdcall;
    procedure D5; stdcall;
    procedure D6; stdcall;
    procedure D7; stdcall;
    procedure D8; stdcall;
    procedure D9; stdcall;
    procedure D10; stdcall;
    procedure D11; stdcall;
    procedure D12; stdcall;
    procedure D13; stdcall;
    procedure D14; stdcall;
    procedure D15; stdcall;
    procedure D16; stdcall;
    procedure D17; stdcall;
    procedure D18; stdcall;
    procedure D19; stdcall;
    procedure D20; stdcall;
    procedure D21; stdcall;
    procedure D22; stdcall;
    procedure D23; stdcall;
    procedure D24; stdcall;
    procedure D25; stdcall;
    procedure D26; stdcall;
    procedure D27; stdcall;
    procedure D28; stdcall;
    procedure D29; stdcall;
    procedure D30; stdcall;
    procedure D31; stdcall;
    procedure D32; stdcall;
    procedure D33; stdcall;
    procedure D34; stdcall;
    procedure D35; stdcall;
    procedure D36; stdcall;
    procedure D37; stdcall;
    procedure D38; stdcall;
    procedure D39; stdcall;
    procedure D40; stdcall;
    function M(A: Integer): HResult; stdcall;
end;
TXVideoPlayer = class(TObject)
  Pad: array[0..$40-5] of Byte;
  F40: Boolean;
  F44: Integer;
  F48: WideString;
  F4C: IUnknown;
  F50: I50;
  F54: I54;
  F58: IUnknown;
  F5C: I5C;
  procedure dep_008D1D18;
  procedure slot21;
end;
implementation
procedure TXVideoPlayer.dep_008D1D18; begin end;
procedure TXVideoPlayer.slot21;
begin
  if F40 and (F48 <> '') and (F54 <> nil) and (F50 <> nil) then begin
    dep_008D1D18;
    F54.M(0, 0);
    F50.M;
    F48 := '';
    if F5C <> nil then F5C.M(0);
    F4C := nil;
    F50 := nil;
    F54 := nil;
    F58 := nil;
    F5C := nil;
  end;
end;
end.
