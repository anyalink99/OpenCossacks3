unit GB00889060;
interface
type
TPt = record X, Y: Integer; end;
TItem = class(TObject)
  F4: Integer;
  F8: Integer;
  Pad0: array[0..$30-$C-1] of Byte;
  F30: TPt;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  constructor Create; virtual;
end;
TItemClass = class of TItem;
TEv = procedure(Sender: TObject; I: TItem) of object;
TS = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: TPt;
end;
TL = class(TObject)
  procedure dep_00888F08(I: TItem);
end;
TX = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TS;
  Pad1: array[0..$3C-$34-1] of Byte;
  F3C: TL;
  F40: Integer;
  Pad2: array[0..3] of Byte;
  F48: TEv;
  procedure W00; virtual;
  procedure W01; virtual;
  procedure W02; virtual;
  procedure W03; virtual;
  procedure W04; virtual;
  procedure W05; virtual;
  procedure W06; virtual;
  procedure W07; virtual;
  procedure W08; virtual;
  procedure W09; virtual;
  procedure W0A; virtual;
  procedure W0B; virtual;
  procedure W0C; virtual;
  procedure W0D; virtual;
  procedure W0E; virtual;
  procedure W0F; virtual;
  procedure W10; virtual;
  procedure W11; virtual;
  class function ItemClass: TItemClass; virtual;
  function sub_00889060: TItem;
end;
implementation
procedure TItem.V0; begin end;
procedure TItem.V1; begin end;
procedure TItem.V2; begin end;
constructor TItem.Create; begin end;
procedure TL.dep_00888F08(I: TItem); begin end;
procedure TX.W00; begin end;
procedure TX.W01; begin end;
procedure TX.W02; begin end;
procedure TX.W03; begin end;
procedure TX.W04; begin end;
procedure TX.W05; begin end;
procedure TX.W06; begin end;
procedure TX.W07; begin end;
procedure TX.W08; begin end;
procedure TX.W09; begin end;
procedure TX.W0A; begin end;
procedure TX.W0B; begin end;
procedure TX.W0C; begin end;
procedure TX.W0D; begin end;
procedure TX.W0E; begin end;
procedure TX.W0F; begin end;
procedure TX.W10; begin end;
procedure TX.W11; begin end;
class function TX.ItemClass: TItemClass; begin Result := nil; end;
function TX.sub_00889060: TItem;
begin
  Result := ItemClass.Create;
  Result.F8 := F40;
  if F30 <> nil then
    Result.F30 := F30.F50;
  Inc(F40);
  F3C.dep_00888F08(Result);
  if Assigned(F48) then F48(Self, Result);
end;
end.
