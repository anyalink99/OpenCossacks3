unit GB00625AC8;
interface
type
TW0 = class(TObject)
  procedure dep_008971C4(const P0: AnsiString; const P1: AnsiString);
  procedure dep_00896E90(const P0: AnsiString; P1: Boolean);
  procedure dep_008970B0(const P0: AnsiString; P1: Integer);
  function dep_00895430(const P0: AnsiString): TW0;
end;
TW1 = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: Boolean;
  Pad1: array[$A1..$173] of Byte;
  F174: Integer;
  function dep_007C7D48: AnsiString;
  function dep_007C7E58: AnsiString;
end;
TV = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: AnsiString;
  Pad1: array[$C..$13] of Byte;
  F14: TW1;
  function dep_006256EC: Integer;
  function dep_006256E0(I: Integer): TW1;
  function sub_00625AC8(A: TW0): Boolean;
end;
implementation
procedure TW0.dep_008971C4(const P0: AnsiString; const P1: AnsiString); begin end;
procedure TW0.dep_00896E90(const P0: AnsiString; P1: Boolean); begin end;
procedure TW0.dep_008970B0(const P0: AnsiString; P1: Integer); begin end;
function TW0.dep_00895430(const P0: AnsiString): TW0; begin Result := nil; end;
function TW1.dep_007C7D48: AnsiString; begin Result := ''; end;
function TW1.dep_007C7E58: AnsiString; begin Result := ''; end;
function TV.dep_006256EC: Integer; begin Result := 0; end;
function TV.dep_006256E0(I: Integer): TW1; begin Result := nil; end;
function TV.sub_00625AC8(A: TW0): Boolean;
var I: Integer; Node, Child: TW0;
begin
  Result := False;
  if A <> nil then begin
    A.dep_008971C4('ClassName', ClassName);
    A.dep_008971C4('Name', F8);
    if dep_006256EC > 0 then begin
      Node := A.dep_00895430('Objects');
      for I := 0 to dep_006256EC - 1 do begin
        Child := Node.dep_00895430('*');
        Child.dep_00896E90('IsChild', not dep_006256E0(I).FA0);
        Child.dep_008970B0('UniqId', dep_006256E0(I).F174);
        Child.dep_008971C4('PlayerName', dep_006256E0(I).dep_007C7E58);
        Child.dep_008971C4('CustomName', dep_006256E0(I).dep_007C7D48);
      end;
    end;
    if F14 <> nil then begin
      A.dep_00896E90('TLFObjectChild', not F14.FA0);
      A.dep_008970B0('TLFObjectID', F14.F174);
      A.dep_008971C4('TLFObjectCustom', F14.dep_007C7D48);
      A.dep_008971C4('TLFObjectPlayer', F14.dep_007C7E58);
    end else begin
      A.dep_00896E90('TLFObjectChild', False);
      A.dep_008970B0('TLFObjectID', 0);
      A.dep_008971C4('TLFObjectCustom', '');
      A.dep_008971C4('TLFObjectPlayer', '');
    end;
    Result := True;
  end;
end;
end.
