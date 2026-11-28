unit GB007C39E0;
interface
type
TEv = procedure(Sender: TObject) of object;
TR12 = record A, B, C: Integer; end;
TC007C3160 = class(TObject) end;
TV = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure Assign(Src: TV); virtual;
end;
TA4 = class(TV)
  Pad0: array[0..$D8-5] of Byte;
  OnA: TEv;
  OnB: TEv;
  OnC: TEv;
end;
TG44 = class(TObject)
  function dep_00890D28: TR12;
end;
TCC = class(TObject)
  destructor Destroy; override;
  constructor dep_007D2B88(AOwner: TObject);
  procedure dep_007D2E38(Src: TCC);
end;
TCCClass = class of TCC;
TDD = class(TObject)
  destructor Destroy; override;
  constructor dep_0084A3E8;
  procedure dep_0084A480(Src: TDD);
end;
TDDClass = class of TDD;
TD4 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  procedure dep_0086F5F4(Src: TD4);
  procedure dep_0086EDB8(O: TObject);
end;
T194 = class(TObject)
  procedure dep_00858E88(Src: T194);
end;
T198 = class(TObject)
  procedure dep_0082BB94(Src: T198);
end;
{$A1}
TXGameObject = class(TObject)
  Pad0: array[0..$44-$4-1] of Byte;
  F44: TG44;
  F48: TV;
  F4C: TV;
  F50: TV;
  Pad1: array[0..$A0-$54-1] of Byte;
  FA0: Boolean;
  Pad2: array[0..$A4-$A1-1] of Byte;
  FA4: TA4;
  FA8: TObject;
  Pad3: array[0..$B0-$AC-1] of Byte;
  FB0: Integer;
  FB4: Integer;
  FB8: Integer;
  FBC: Integer;
  FC0: Integer;
  FC4: Integer;
  FC8: TObject;
  FCC: TCC;
  FD0: TDD;
  FD4: TD4;
  Pad4: array[0..$DC-$D8-1] of Byte;
  FDC: Integer;
  FE0: Integer;
  FE4: Integer;
  Pad5: array[0..$F4-$E8-1] of Byte;
  FF4: Integer;
  FF8: Integer;
  FFC: Integer;
  F100: Integer;
  F104: Integer;
  F108: Integer;
  F10C: Boolean;
  Pad6: array[0..$110-$10D-1] of Byte;
  F110: Double;
  F118: Double;
  F120: Double;
  F128: AnsiString;
  F12C: AnsiString;
  F130: AnsiString;
  F134: Integer;
  F138: Integer;
  F13C: Integer;
  F140: Integer;
  Pad7: array[0..$148-$144-1] of Byte;
  F148: Integer;
  F14C: Integer;
  F150: Boolean;
  Pad8: array[0..$154-$151-1] of Byte;
  F154: Integer;
  F158: Integer;
  Pad9: array[0..$160-$15C-1] of Byte;
  F160: Integer;
  F164: Integer;
  Pad10: array[0..$170-$168-1] of Byte;
  F170: Integer;
  Pad11: array[0..$180-$174-1] of Byte;
  F180: Integer;
  F184: Integer;
  Pad12: array[0..$194-$188-1] of Byte;
  F194: T194;
  F198: T198;
  F19C: Boolean;
  Pad13: array[0..$1B0-$19D-1] of Byte;
  F1B0: Integer;
  F1B4: Integer;
  procedure dep_007C7300(P: TObject);
  procedure dep_007C6E28(O: TObject; R: TR12; P1, P2, P3, P4, P5, P6, P7: TObject);
  function dep_007CBE5C: Integer;
  procedure dep_007CFA24(B: Boolean);
  procedure dep_007CCE70(Sender: TObject);
  procedure dep_007CCED4(Sender: TObject);
  procedure dep_007CCF38(Sender: TObject);
  procedure Assign(Source: TObject);
end;
{$A8}
var
  dep_008FA5D8: TCC;
  dep_008FA5DC: TDD;
  dep_007D07F0: TCCClass;
  dep_00849A4C: TDDClass;
implementation
procedure TV.V0; begin end;
procedure TV.V1; begin end;
procedure TV.Assign(Src: TV); begin end;
function TG44.dep_00890D28: TR12; begin end;
destructor TCC.Destroy; begin end;
constructor TCC.dep_007D2B88(AOwner: TObject); begin end;
procedure TCC.dep_007D2E38(Src: TCC); begin end;
destructor TDD.Destroy; begin end;
constructor TDD.dep_0084A3E8; begin end;
procedure TDD.dep_0084A480(Src: TDD); begin end;
procedure TD4.dep_0086F5F4(Src: TD4); begin end;
procedure TD4.dep_0086EDB8(O: TObject); begin end;
procedure T194.dep_00858E88(Src: T194); begin end;
procedure T198.dep_0082BB94(Src: T198); begin end;
procedure TXGameObject.dep_007C7300(P: TObject); begin end;
procedure TXGameObject.dep_007C6E28(O: TObject; R: TR12; P1, P2, P3, P4, P5, P6, P7: TObject); begin end;
function TXGameObject.dep_007CBE5C: Integer; begin Result := 0; end;
procedure TXGameObject.dep_007CFA24(B: Boolean); begin end;
procedure TXGameObject.dep_007CCE70(Sender: TObject); begin end;
procedure TXGameObject.dep_007CCED4(Sender: TObject); begin end;
procedure TXGameObject.dep_007CCF38(Sender: TObject); begin end;
procedure TXGameObject.Assign(Source: TObject);
var
  S: TXGameObject;
begin
  if Source is TC007C3160 then
  begin
    with TXGameObject(Source) do begin
    Self.FA0 := FA0;
    Self.dep_007C7300(FA8);
    Self.dep_007C6E28(FC8, F44.dep_00890D28, nil, nil, nil, nil, nil, nil, nil);
    Self.FA4.Assign(FA4);
    Self.FA4.OnA := Self.dep_007CCE70;
    Self.FA4.OnB := Self.dep_007CCED4;
    Self.FA4.OnC := Self.dep_007CCF38;
    Self.FB0 := FB0;
    Self.FB4 := FB4;
    Self.FB8 := FB8;
    Self.FBC := FBC;
    Self.FC0 := FC0;
    Self.FC4 := FC4;
    if FCC <> dep_008FA5D8 then
    begin
      if Self.FCC = dep_008FA5D8 then Self.FCC := dep_007D07F0.dep_007D2B88(Self);
      Self.FCC.dep_007D2E38(FCC);
    end
    else if Self.FCC <> dep_008FA5D8 then
    begin
      Self.FCC.Destroy;
      Self.FCC := dep_008FA5D8;
    end;
    if FD0 <> dep_008FA5DC then
    begin
      if Self.FD0 = dep_008FA5DC then Self.FD0 := dep_00849A4C.dep_0084A3E8;
      Self.FD0.dep_0084A480(FD0);
    end
    else if TObject(Self.FD0) <> dep_008FA5DC then
    begin
      TObject(Self.FD0).Destroy;
      Self.FD0 := dep_008FA5DC;
    end;
    Self.FD4.dep_0086F5F4(FD4);
    Self.FD4.dep_0086EDB8(Self);
    Self.FD4.FC := Self.dep_007CBE5C;
    Self.FDC := FDC;
    Self.FE0 := FE0;
    Self.FE4 := FE4;
    Self.FF4 := FF4;
    Self.FF8 := FF8;
    Self.FFC := FFC;
    Self.F100 := F100;
    Self.F104 := F104;
    Self.F108 := F108;
    Self.F10C := F10C;
    Self.F110 := 0;
    Self.F118 := 0;
    Self.F120 := 0;
    Self.F128 := F128;
    Self.F12C := F12C;
    Self.F130 := F130;
    Self.F134 := F134;
    Self.F138 := F138;
    Self.F13C := F13C;
    Self.F140 := F140;
    Self.F148 := F148;
    Self.F14C := F14C;
    Self.F150 := F150;
    Self.F154 := F154;
    Self.F158 := F158;
    Self.F4C.Assign(F4C);
    Self.F48.Assign(F48);
    Self.F50.Assign(F50);
    Self.F160 := F160;
    Self.F164 := F164;
    Self.F170 := F170;
    Self.F180 := F180;
    Self.F184 := F184;
    if Self.F194 <> nil then Self.F194.dep_00858E88(F194);
    Self.dep_007CFA24(F19C);
    if Self.F198 <> nil then Self.F198.dep_0082BB94(F198);
    Self.F1B0 := F1B0;
    Self.F1B4 := F1B4;
  end;
  end;
end;
end.
