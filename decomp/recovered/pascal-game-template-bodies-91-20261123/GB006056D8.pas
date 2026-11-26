unit GB006056D8;
interface
type
TBR = record B: Boolean; end;
{$A4}
TDR = record V: Double; end;
{$A8}
TNotify = procedure(Sender: TObject) of object;
TItem = class(TObject)
  Pad: array[0..$3C-4-1] of Byte;
  F3C: Single;
end;
TL = class(TObject)
  function dep_00425DDC: Integer;
  function dep_00604B34(I: Integer): TItem;
end;
TX = class(TObject)
  Pad: array[0..$14-4-1] of Byte;
  F14: TL;
  Pad1: array[0..$28-$18-1] of Byte;
  F28: Double;
  Pad2: array[0..$34-$30-1] of Byte;
  F34: Boolean;
  Pad3: array[0..$3C-$35-1] of Byte;
  F3C: TObject; F40: TObject; F44: TObject;
  F48: TNotify; F50: TNotify;
  function dep_006053D4: Boolean;
  procedure dep_00605438;
  function dep_00605164(A, B: TItem): Double;
  procedure sub_006056D8(Value: TBR);
end;
procedure dep_00412B18(var Obj);
implementation
function TL.dep_00425DDC: Integer; begin Result := 0; end;
function TL.dep_00604B34(I: Integer): TItem; begin Result := nil; end;
function TX.dep_006053D4: Boolean; begin Result := False; end;
procedure TX.dep_00605438; begin end;
function TX.dep_00605164(A, B: TItem): Double; begin Result := 0; end;
procedure dep_00412B18(var Obj); begin end;
procedure TX.sub_006056D8(Value: TBR);
var I: Integer;
begin
  if (F34 <> Value.B) and (F14.dep_00425DDC <> 0) then
    if not Value.B or dep_006053D4 then
    begin
      F34 := Value.B;
      if F34 then
      begin
        dep_00605438;
        F28 := 0;
        for I := 1 to F14.dep_00425DDC - 1 do
        begin
          F28 := F28 + dep_00605164(F14.dep_00604B34(I), F14.dep_00604B34(I - 1)) / F14.dep_00604B34(I - 1).F3C;
        end;
        if Assigned(F48) then F48(Self);
      end
      else
      begin
        dep_00412B18(F3C);
        dep_00412B18(F40);
        dep_00412B18(F44);
        if Assigned(F50) then F50(Self);
      end;
    end;
end;
end.