unit GB00828264;
interface
type
TT = record A, B: Double; end;
TEvt = procedure(Sender: TObject; A, B: Double) of object;
TCell = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  Pad1: array[0..$29-$10-1] of Byte;
  F29: Boolean;
  procedure dep_008214B0(const T: TT);
end;
TCells = array of array of TCell;
TItem = class(TObject)
  procedure dep_0081F7F0(const T: TT);
end;
TItems = array[0..1023] of TItem;
PItems = ^TItems;
TLst = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: PItems;
  FC: Integer;
end;
TQ = class(TObject)
  procedure dep_004CC900(const T: TT);
end;
TF1DC = class(TObject)
  procedure V00; virtual;
  procedure V04; virtual;
  procedure V08; virtual;
  procedure V0C; virtual;
  procedure V10; virtual;
  procedure V14; virtual;
  procedure V18; virtual;
  procedure V1C; virtual;
  procedure V20; virtual;
  procedure V24; virtual;
  procedure V28; virtual;
  procedure V2C; virtual;
  procedure V30; virtual;
  procedure V34; virtual;
  procedure V38; virtual;
  procedure V3C; virtual;
  procedure V40; virtual;
  procedure V44; virtual;
  procedure V48; virtual;
  procedure V4C; virtual;
end;
TV00828264 = class(TObject)
  Pad0: array[0..$78-5] of Byte;
  F78: TEvt;
  Pad1: array[0..$BC-$80-1] of Byte;
  FBC: TCells;
  Pad2: array[0..3] of Byte;
  FC4: TLst;
  FC8: Integer;
  FCC: Integer;
  FD0: Integer;
  FD4: Integer;
  Pad3: array[0..$148-$D8-1] of Byte;
  F148: Byte;
  F149: Byte;
  Pad4: array[0..$154-$14A-1] of Byte;
  F154: Integer;
  Pad5: array[0..$160-$158-1] of Byte;
  F160: Boolean;
  Pad6: array[0..$1DC-$161-1] of Byte;
  F1DC: TF1DC;
  procedure dep_004CBB04(const T: TT);
  function dep_004CC3E4: TQ;
  procedure sub_00828264(const T: TT);
end;
implementation
procedure TCell.dep_008214B0(const T: TT); begin end;
procedure TItem.dep_0081F7F0(const T: TT); begin end;
procedure TQ.dep_004CC900(const T: TT); begin end;
procedure TF1DC.V00; begin end;
procedure TF1DC.V04; begin end;
procedure TF1DC.V08; begin end;
procedure TF1DC.V0C; begin end;
procedure TF1DC.V10; begin end;
procedure TF1DC.V14; begin end;
procedure TF1DC.V18; begin end;
procedure TF1DC.V1C; begin end;
procedure TF1DC.V20; begin end;
procedure TF1DC.V24; begin end;
procedure TF1DC.V28; begin end;
procedure TF1DC.V2C; begin end;
procedure TF1DC.V30; begin end;
procedure TF1DC.V34; begin end;
procedure TF1DC.V38; begin end;
procedure TF1DC.V3C; begin end;
procedure TF1DC.V40; begin end;
procedure TF1DC.V44; begin end;
procedure TF1DC.V48; begin end;
procedure TF1DC.V4C; begin end;
procedure TV00828264.dep_004CBB04(const T: TT); begin end;
function TV00828264.dep_004CC3E4: TQ; begin Result := nil; end;
procedure TV00828264.sub_00828264(const T: TT);
var I, J: Integer; C: TCell;
begin

  if FBC = nil then Exit;
  F160 := True;
  if (F148 = 1) or (F149 <> 1) then
  begin
    Inc(F154);
    dep_004CBB04(T);
  end
  else if (F148 = 2) and (FBC <> nil) then
  begin
    Inc(F154);
    for J := FCC to FD4 do
      for I := FC8 to FD0 do
      begin
        C := FBC[I][J];
        if C.F29 and (C.FC > 0) then
          C.dep_008214B0(T);
      end;
    for I := FC4.FC - 1 downto 0 do
      FC4.F8^[I].dep_0081F7F0(T);
    if dep_004CC3E4 <> nil then
      dep_004CC3E4.dep_004CC900(T);
    if Assigned(F78) then
      F78(Self, T.A, T.B);
  end;
  F1DC.V4C;
  F160 := False;
end;
end.
