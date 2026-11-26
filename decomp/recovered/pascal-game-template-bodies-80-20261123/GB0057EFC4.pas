unit GB0057EFC4;
interface
type
{$A1}
TX = class(TObject)
  Pad0: array[0..$268-$4-1] of Byte;
  F268: TObject;
  F26C: TObject;
  F270: TObject;
  F274: TObject;
  Pad1: array[0..$27C-$278-1] of Byte;
  F27C: TObject;
  Pad2: array[0..$2A6-$280-1] of Byte;
  F2A6: Boolean;
  procedure V000; virtual; abstract;
  procedure V004; virtual; abstract;
  procedure V008; virtual; abstract;
  procedure V00C; virtual; abstract;
  procedure V010; virtual; abstract;
  procedure V014; virtual; abstract;
  procedure V018; virtual; abstract;
  procedure V01C; virtual; abstract;
  procedure V020; virtual; abstract;
  procedure V024; virtual; abstract;
  procedure V028; virtual; abstract;
  procedure V02C; virtual; abstract;
  procedure V030; virtual; abstract;
  procedure V034; virtual; abstract;
  procedure V038; virtual; abstract;
  procedure V03C; virtual; abstract;
  procedure V040; virtual; abstract;
  procedure V044; virtual; abstract;
  procedure V048; virtual; abstract;
  procedure V04C; virtual; abstract;
  procedure V050; virtual; abstract;
  procedure V054; virtual; abstract;
  procedure V058; virtual; abstract;
  procedure V05C; virtual; abstract;
  procedure V060; virtual; abstract;
  procedure V064; virtual; abstract;
  procedure V068; virtual; abstract;
  procedure V06C; virtual; abstract;
  procedure V070; virtual; abstract;
  procedure V074; virtual; abstract;
  procedure V078; virtual; abstract;
  procedure V07C; virtual; abstract;
  procedure V080; virtual; abstract;
  procedure V084; virtual; abstract;
  procedure V088; virtual; abstract;
  procedure V08C; virtual; abstract;
  procedure V090; virtual; abstract;
  procedure V094; virtual; abstract;
  procedure V098; virtual; abstract;
  procedure V09C; virtual; abstract;
  procedure V0A0; virtual; abstract;
  procedure V0A4; virtual; abstract;
  procedure V0A8; virtual; abstract;
  procedure V0AC; virtual; abstract;
  procedure V0B0; virtual; abstract;
  procedure V0B4; virtual; abstract;
  procedure V0B8; virtual; abstract;
  procedure V0BC; virtual; abstract;
  procedure V0C0; virtual; abstract;
  procedure V0C4; virtual; abstract;
  procedure V0C8; virtual; abstract;
  procedure V0CC; virtual; abstract;
  procedure V0D0; virtual; abstract;
  procedure V0D4; virtual; abstract;
  procedure V0D8; virtual; abstract;
  procedure V0DC; virtual; abstract;
  procedure V0E0; virtual; abstract;
  procedure V0E4; virtual; abstract;
  procedure V0E8; virtual; abstract;
  procedure V0EC; virtual; abstract;
  procedure V0F0; virtual; abstract;
  procedure V0F4; virtual; abstract;
  procedure V0F8; virtual; abstract;
  procedure V0FC; virtual; abstract;
  procedure V100; virtual; abstract;
  procedure V104; virtual; abstract;
  procedure V108; virtual; abstract;
  procedure V10C; virtual; abstract;
  procedure V110; virtual; abstract;
  procedure V114; virtual; abstract;
  procedure V118; virtual; abstract;
  procedure V11C; virtual; abstract;
  procedure V120; virtual; abstract;
  procedure V124; virtual; abstract;
  procedure V128; virtual; abstract;
  procedure V12C; virtual; abstract;
  procedure V130; virtual; abstract;
  procedure V134; virtual; abstract;
  procedure V138; virtual; abstract;
  procedure V13C; virtual; abstract;
  procedure V140; virtual; abstract;
  procedure V144; virtual; abstract;
  procedure V148; virtual; abstract;
  procedure V14C; virtual; abstract;
  procedure V150; virtual; abstract;
  procedure V154; virtual; abstract;
  procedure V158; virtual; abstract;
  procedure V15C; virtual; abstract;
  procedure V160; virtual; abstract;
  procedure V164; virtual; abstract;
  procedure V168; virtual; abstract;
  procedure V16C; virtual; abstract;
  procedure V170(B: Boolean); virtual; abstract;
  procedure sub_0057EFC4(P: TObject);
end;
{$A8}
implementation
procedure TX.sub_0057EFC4(P: TObject);
begin
  if P = F268 then
  begin
    V170(True);
    F27C := F268;
  end
  else if P = F270 then
  begin
    V170(True);
    F2A6 := False;
    F27C := F270;
  end
  else if P = F274 then
  begin
    V170(False);
    F27C := F274;
  end
  else if P = F26C then
  begin
    V170(True);
    F2A6 := True;
    F27C := F270;
  end;
end;
end.
