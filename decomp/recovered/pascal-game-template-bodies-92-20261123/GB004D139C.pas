unit GB004D139C;
interface
type
TQ = class(TObject)
  procedure dep_0088F0F0(B: Integer);
  procedure dep_0088F148(B: Integer);
end;
TP = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TQ;
  procedure Outer;
end;
procedure dep_004AFB8C(C: Cardinal); stdcall;
procedure dep_004AFB6C(C: Cardinal); stdcall;
implementation
procedure TQ.dep_0088F0F0(B: Integer); begin end;
procedure TQ.dep_0088F148(B: Integer); begin end;
procedure dep_004AFB8C(C: Cardinal); stdcall; begin end;
procedure dep_004AFB6C(C: Cardinal); stdcall; begin end;
procedure TP.Outer;
  procedure sub_004D139C(A: Boolean; B: Integer; C: Cardinal);
  begin
    if A then
    begin
      F18.dep_0088F0F0(B);
      dep_004AFB8C(C);
    end
    else
    begin
      F18.dep_0088F148(B);
      dep_004AFB6C(C);
    end;
  end;
begin
  sub_004D139C(False, 0, 0);
end;
end.
