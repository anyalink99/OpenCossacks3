unit GB00893AA0;
interface
type
TQ = Int64;
TN = class(TObject)
  function dep_00895430(const Name: AnsiString): TN;
  procedure dep_008971C4(const Name: AnsiString; const V: AnsiString);
  procedure dep_00896E90(const Name: AnsiString; V: Boolean);
  procedure dep_008970B0(const Name: AnsiString; V: Integer);
  procedure dep_00897C50(const Name: AnsiString; V: Integer; B: Boolean);
end;
TD = class(TObject)
  F4: Integer;
  Pad0: array[0..$20-$8-1] of Byte;
  F20: TQ;
  F28: Integer;
  F2C: Integer;
  F30: Integer;
  F34: Boolean;
  Pad1: array[0..$38-$35-1] of Byte;
  F38: AnsiString;
  F3C: Integer;
  Pad2: array[0..$44-$40-1] of Byte;
  F44: Integer;
  Pad3: array[0..$54-$48-1] of Byte;
  F54: AnsiString;
  Pad4: array[0..$5C-$58-1] of Byte;
  F5C: Boolean;
end;
TI = class(TObject)
  F4: AnsiString;
  F8: TQ;
  F10: TD;
  F14: Boolean;
end;
TIArr = array[0..0] of TI;
PIArr = ^TIArr;
TL = class(TObject)
  F4: Integer;
  F8: PIArr;
  FC: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$24-$4-1] of Byte;
  F24: TL;
  procedure sub_00893AA0(P: TN; B: Boolean);
end;
function dep_0040C928(V: Int64): AnsiString;
function dep_004266CC(V: Integer): AnsiString;
implementation
function TN.dep_00895430(const Name: AnsiString): TN; begin Result := nil; end;
procedure TN.dep_008971C4(const Name: AnsiString; const V: AnsiString); begin end;
procedure TN.dep_00896E90(const Name: AnsiString; V: Boolean); begin end;
procedure TN.dep_008970B0(const Name: AnsiString; V: Integer); begin end;
procedure TN.dep_00897C50(const Name: AnsiString; V: Integer; B: Boolean); begin end;
function dep_0040C928(V: Int64): AnsiString; begin Result := ''; end;
function dep_004266CC(V: Integer): AnsiString; begin Result := ''; end;
procedure TX.sub_00893AA0(P: TN; B: Boolean);
var I: Integer; Root, N: TN; Q1, Q2: TQ; It: TI;
begin
  try
    Root := P.dep_00895430('mods');
    for I := 0 to F24.FC - 1 do begin
      It := F24.F8^[I];
      N := Root.dep_00895430('*');
      Q1 := It.F8;
      N.dep_008971C4('tag', dep_0040C928(Q1 + 0));
      N.dep_00896E90('dis', It.F14);
      N.dep_008971C4('dir', It.F4);
      if It.F10 <> nil then N.dep_008971C4('tit', It.F10.F38);
      if B and (It.F10 <> nil) then begin
        Q2 := It.F10.F20;
        N.dep_008971C4('ownersteamid', dep_0040C928(Q2 + 0));
        N.dep_008970B0('timecreated', It.F10.F28);
        N.dep_008970B0('timeupdated', It.F10.F2C);
        N.dep_008970B0('visibility', It.F10.F30);
        N.dep_00896E90('banned', It.F10.F34);
        N.dep_00897C50('description', It.F10.F3C, True);
        N.dep_008971C4('tags', dep_004266CC(It.F10.F44));
        N.dep_008971C4('url', It.F10.F54);
        N.dep_00896E90('acceptedforuse', It.F10.F5C);
        N.dep_00897C50('changenote', It.F10.F4, True);
      end;
    end;
  except
  end;
end;
end.
