unit GB00709C28;
interface
uses Classes;
type
TIt = class(TObject)
  F4: Integer;
  F8: string;
  FC: Integer;
  F10: string;
  F14: string;
  F18: string;
  F1C: string;
  F20: string;
end;
TL = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_0070EE18(I: Integer): TIt;
  procedure dep_0089E128(I: Integer);
end;
TV = class(TObject)
  Pad0: array[0..$94-5] of Byte;
  F94: TV;
  Pad1: array[0..3] of Byte;
  F9C: TStrings;
  FA0: TStrings;
  FA4: TStrings;
  Pad2: array[0..$B8-$A8-1] of Byte;
  FB8: TL;
  function dep_0051FCA4(const S: string): TObject;
  function dep_0051FCB0(const S: string): TObject;
  function dep_0051FC8C(const S: string): TObject;
  procedure sub_00709C28;
end;
implementation
function TL.dep_0070EE18(I: Integer): TIt; begin Result := nil; end;
procedure TL.dep_0089E128(I: Integer); begin end;
function TV.dep_0051FCA4(const S: string): TObject; begin Result := nil; end;
function TV.dep_0051FCB0(const S: string): TObject; begin Result := nil; end;
function TV.dep_0051FC8C(const S: string): TObject; begin Result := nil; end;
function dep_008CECB0(const S: string): string; begin end;
procedure TV.sub_00709C28;
var
  I: Integer;
  S: string;
  It: TIt;
begin
  for I := FA0.Count - 1 downto 0 do
  begin
    S := FA0[I];
    if (dep_0051FCA4(S) = nil) and (F94.dep_0051FCA4(S) = nil) then
    begin
      dep_008CECB0('CleanFrameworkInvalidObjects() - unknown protected object: ' + S);
      FA0.Delete(I);
    end;
  end;
  for I := F9C.Count - 1 downto 0 do
  begin
    S := F9C[I];
    if (dep_0051FCA4(S) = nil) and (F94.dep_0051FCA4(S) = nil) then
    begin
      dep_008CECB0('CleanFrameworkInvalidObjects() - unknown private object: ' + S);
      F9C.Delete(I);
    end;
  end;
  for I := FA4.Count - 1 downto 0 do
  begin
    S := FA4[I];
    if (dep_0051FCA4(S) = nil) and (F94.dep_0051FCA4(S) = nil) then
    begin
      dep_008CECB0('CleanFrameworkInvalidObjects() - unknown serialized object: ' + S);
      FA4.Delete(I);
    end;
  end;
  if FB8 <> nil then
    for I := FB8.FC - 1 downto 0 do
    begin
      It := FB8.dep_0070EE18(I);
      if (dep_0051FCB0(It.F8) = nil) and (F94.dep_0051FCB0(It.F8) = nil) then
      begin
        dep_008CECB0('CleanFrameworkInvalidObjects() - unknown serialized type: ' + It.F8);
        FB8.dep_0089E128(I);
      end
      else
      begin
        if (It.F10 <> '') and (dep_0051FC8C(It.F10) = nil) and (F94.dep_0051FC8C(It.F10) = nil) then
          dep_008CECB0('CleanFrameworkInvalidObjects() - unknown serialize function: ' + It.F10);
        if (It.F14 <> '') and (dep_0051FC8C(It.F14) = nil) and (F94.dep_0051FC8C(It.F14) = nil) then
          dep_008CECB0('CleanFrameworkInvalidObjects() - unknown unserialize function: ' + It.F14);
        if (It.F18 <> '') and (dep_0051FC8C(It.F18) = nil) and (F94.dep_0051FC8C(It.F18) = nil) then
          dep_008CECB0('CleanFrameworkInvalidObjects() - unknown serialize size function: ' + It.F18);
        if (It.F1C <> '') and (dep_0051FC8C(It.F1C) = nil) and (F94.dep_0051FC8C(It.F1C) = nil) then
          dep_008CECB0('CleanFrameworkInvalidObjects() - unknown unserialize post function: ' + It.F1C);
        if (It.F20 <> '') and (dep_0051FC8C(It.F20) = nil) and (F94.dep_0051FC8C(It.F20) = nil) then
          dep_008CECB0('CleanFrameworkInvalidObjects() - unknown unserialize seek function: ' + It.F20);
      end;
    end;
end;
end.
