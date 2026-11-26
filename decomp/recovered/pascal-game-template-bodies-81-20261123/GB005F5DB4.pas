unit GB005F5DB4;
//SYM TX.sub_005F5DB4
interface
type
TQ = class(TObject)
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  procedure V3; virtual; abstract;
  procedure V4; virtual; abstract;
  procedure V5; virtual; abstract;
  procedure V6; virtual; abstract;
  procedure V7; virtual; abstract;
  procedure V8(I: Integer; const S: AnsiString); virtual; abstract;
  procedure dep_0053E4E8(I: Integer; const W: WideString);
end;
TX = class(TObject)
  Pad0: array[0..$270-5] of Byte;
  F270: TQ;
  Pad1: array[0..$2B4-$274-1] of Byte;
  F2B4: Boolean;
  function dep_005F5AE4: Integer;
  procedure sub_005F5DB4(I: Integer; const S: AnsiString);
end;
implementation
procedure TQ.dep_0053E4E8(I: Integer; const W: WideString); begin end;
function TX.dep_005F5AE4: Integer; begin Result := 0; end;
procedure TX.sub_005F5DB4(I: Integer; const S: AnsiString);
begin
  if (I < dep_005F5AE4) and (I >= 0) then
    if F2B4 then
      F270.dep_0053E4E8(I, S)
    else
      F270.V8(I, S);
end;
end.
