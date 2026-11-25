unit GB00622C00;
interface
type
TN = class(TObject)
  function dep_00895430(const Name: AnsiString): TN;
  procedure dep_008971C4(const Name, V: AnsiString);
  procedure dep_00896E90(const Name: AnsiString; B: Boolean);
  procedure dep_008970B0(const Name: AnsiString; V: Integer);
end;
TI = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: Boolean;
  Pad1: array[0..$174-$A1-1] of Byte;
  F174: Integer;
  function dep_007C7E58: AnsiString;
  function dep_007C7D48: AnsiString;
end;
TV = class(TObject)
  F4: Integer;
  F8: AnsiString;
  Pad0: array[0..$14-$C-1] of Byte;
  F14: TI;
  function dep_00622824: Integer;
  function dep_00622818(I: Integer): TI;
  function sub_00622C00(W: TN): Boolean;
end;
implementation
function TN.dep_00895430(const Name: AnsiString): TN; begin Result := nil; end;
procedure TN.dep_008971C4(const Name, V: AnsiString); begin end;
procedure TN.dep_00896E90(const Name: AnsiString; B: Boolean); begin end;
procedure TN.dep_008970B0(const Name: AnsiString; V: Integer); begin end;
function TI.dep_007C7E58: AnsiString; begin end;
function TI.dep_007C7D48: AnsiString; begin end;
function TV.dep_00622824: Integer; begin Result := 0; end;
function TV.dep_00622818(I: Integer): TI; begin Result := nil; end;
function TV.sub_00622C00(W: TN): Boolean;
var I: Integer; E, N: TN;
begin
  Result := False;
  if W <> nil then begin
    W.dep_008971C4('ClassName', ClassName);
    W.dep_008971C4('Name', F8);
    if dep_00622824 > 0 then begin
      N := W.dep_00895430('Objects');
      for I := 0 to dep_00622824 - 1 do begin
        E := N.dep_00895430('*');
        E.dep_00896E90('IsChild', not dep_00622818(I).FA0);
        E.dep_008970B0('UniqId', dep_00622818(I).F174);
        E.dep_008971C4('PlayerName', dep_00622818(I).dep_007C7E58);
        E.dep_008971C4('CustomName', dep_00622818(I).dep_007C7D48);
      end;
    end;
    if F14 <> nil then begin
      W.dep_00896E90('TLFObjectChild', not F14.FA0);
      W.dep_008970B0('TLFObjectID', F14.F174);
      W.dep_008971C4('TLFObjectCustom', F14.dep_007C7D48);
      W.dep_008971C4('TLFObjectPlayer', F14.dep_007C7E58);
    end else begin
      W.dep_00896E90('TLFObjectChild', False);
      W.dep_008970B0('TLFObjectID', 0);
      W.dep_008971C4('TLFObjectCustom', '');
      W.dep_008971C4('TLFObjectPlayer', '');
    end;
    Result := True;
  end;
end;

end.
