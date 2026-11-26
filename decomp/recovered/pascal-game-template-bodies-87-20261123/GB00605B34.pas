unit GB00605B34;
interface
type
TQ = class(TObject)
  Pad0: array[0..$35-5] of Byte;
  F35: Boolean;
end;
TE28 = procedure(Sender: TObject; A: TQ; var B: Boolean) of object;
TNE = procedure(Sender: TObject) of object;
TC = class(TObject)
  function dep_00425DDC: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TC;
  F10: Boolean;
  Pad1: array[0..$14-$11-1] of Byte;
  F14: Integer;
  F18: TNE;
  Pad2: array[0..$28-$20-1] of Byte;
  F28: TE28;
  procedure dep_00605E80;
  procedure M(A: TObject);
end;
implementation
function TC.dep_00425DDC: Integer; begin Result := 0; end;
procedure TX.dep_00605E80; begin end;
procedure TX.M(A: TObject);
begin
  if Assigned(F28) then F28(Self, TQ(A), TQ(A).F35);
  if TQ(A).F35 then dep_00605E80
  else begin
    if F14 = FC.dep_00425DDC - 1 then begin
      if Assigned(F18) then F18(Self);
    end else if F10 then begin
      Inc(F14);
      dep_00605E80;
    end;
  end;
end;
end.
