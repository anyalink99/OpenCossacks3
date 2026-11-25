unit GB006D62EC;
interface
type
TQ = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: Single;
  Pad1: array[0..$74-$48-1] of Byte;
  F74: Integer;
end;
TE = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Single;
  Pad1: array[0..$5D-$14-1] of Byte;
  F5D: Boolean;
  function dep_006CD9F4: Single;
  function dep_006CDA30: Single;
  function dep_006CD708: TQ;
  function dep_006CD744: TQ;
  function dep_006D2B5C: Integer;
  function dep_006D2AF0(I: Integer): TQ;
  function dep_006D2B14: TQ;
end;
TNode = class(TObject)
  function dep_004C9D90: Integer;
  function dep_004C9D70(I: Integer): TNode;
end;
TC007C3160 = class(TNode)
end;
TV006D62EC = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: Integer;
  F28: Single;
  Pad1: array[0..$40-$2C-1] of Byte;
  F40: Boolean;
  function dep_006D6040(N: TNode): TE;
  function sub_006D62EC(N: TNode): TE;
end;
function dep_004A2B6C(A, B, C: Single): Single;
implementation
function TE.dep_006CD9F4: Single; begin Result := 0; end;
function TE.dep_006CDA30: Single; begin Result := 0; end;
function TE.dep_006CD708: TQ; begin Result := nil; end;
function TE.dep_006CD744: TQ; begin Result := nil; end;
function TE.dep_006D2B5C: Integer; begin Result := 0; end;
function TE.dep_006D2AF0(I: Integer): TQ; begin Result := nil; end;
function TE.dep_006D2B14: TQ; begin Result := nil; end;
function TNode.dep_004C9D90: Integer; begin Result := 0; end;
function TNode.dep_004C9D70(I: Integer): TNode; begin Result := nil; end;
function TV006D62EC.dep_006D6040(N: TNode): TE; begin Result := nil; end;
function dep_004A2B6C(A, B, C: Single): Single; begin Result := 0; end;
function TV006D62EC.sub_006D62EC(N: TNode): TE;
var I: Integer; F: Single; Q: TQ;
begin
  Result := dep_006D6040(N);
  if (Result <> nil) and not Result.F5D then
  begin
    F := dep_004A2B6C(Result.dep_006CD9F4, Result.dep_006CDA30, Result.F10);
    if Result.dep_006CD708 <> nil then
      Result.dep_006CD708.F74 := 0;
    if Result.dep_006CD744 <> nil then
      Result.dep_006CD744.F44 := F;
    Q := Result.dep_006D2AF0(Result.dep_006D2B5C - 1);
    if Q <> nil then
      Q.F74 := F24;
    Q := Result.dep_006D2B14;
    Q.F44 := F28;
    Q.F74 := 0;
    Result.F5D := True;
  end;
  if F40 and (N <> nil) then
    if N is TC007C3160 then
    begin
      for I := 1 to N.dep_004C9D90 - 1 do
        sub_006D62EC(N.dep_004C9D70(I));
    end
    else
      for I := 0 to N.dep_004C9D90 - 1 do
        sub_006D62EC(N.dep_004C9D70(I));
end;
end.
