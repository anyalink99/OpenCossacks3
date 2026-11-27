unit GB0089489C;
interface
type
TNd = class(TObject)
  function dep_00896BAC(const Name, Def: AnsiString): AnsiString;
  function dep_00896A8C(const Name: AnsiString; Def: Integer): Integer;
  function dep_008967B4(const Name: AnsiString; Def: Boolean): Boolean;
  function dep_00897A90(const Name, Def: AnsiString; B: Boolean): AnsiString;
end;
TD008986C0 = class(TObject)
  constructor dep_008986C0;
  procedure dep_008990CC(const S: AnsiString);
  function dep_008990A4(I: Integer): TNd;
end;
TD008986C0C = class of TD008986C0;
TSL = class(TObject)
  procedure dep_004270C4(const S: AnsiString);
end;
TV0089489C = class(TObject)
  F4: AnsiString;
  F8: Int64;
  F10: Integer;
  F14: Integer;
  F18: AnsiString;
  F1C: AnsiString;
  F20: Int64;
  F28: Integer;
  F2C: Integer;
  F30: Integer;
  F34: Boolean;
  F38: AnsiString;
  F3C: AnsiString;
  F40: AnsiString;
  F44: TSL;
  F48: AnsiString;
  F4C: Integer;
  F50: Integer;
  F54: AnsiString;
  F58: Integer;
  F5C: Boolean;
  procedure sub_0089489C(const FileName: AnsiString);
end;
var dep_00894E68: TD008986C0C;
function dep_004A1708(const S: AnsiString): Boolean;
function dep_0040C9EC(const S: AnsiString; Def: Int64): Int64;
implementation
function dep_004A1708(const S: AnsiString): Boolean; begin Result := False; end;
function dep_0040C9EC(const S: AnsiString; Def: Int64): Int64; begin Result := 0; end;
function TNd.dep_00896BAC(const Name, Def: AnsiString): AnsiString; begin end;
function TNd.dep_00896A8C(const Name: AnsiString; Def: Integer): Integer; begin Result := 0; end;
function TNd.dep_008967B4(const Name: AnsiString; Def: Boolean): Boolean; begin Result := False; end;
function TNd.dep_00897A90(const Name, Def: AnsiString; B: Boolean): AnsiString; begin end;
constructor TD008986C0.dep_008986C0; begin end;
procedure TD008986C0.dep_008990CC(const S: AnsiString); begin end;
function TD008986C0.dep_008990A4(I: Integer): TNd; begin Result := nil; end;
procedure TSL.dep_004270C4(const S: AnsiString); begin end;
procedure TV0089489C.sub_0089489C(const FileName: AnsiString);
var D: TD008986C0; N: TNd;
begin
  try
    if dep_004A1708(FileName) then
    begin
      D := dep_00894E68.dep_008986C0;
      D.dep_008990CC(FileName);
      N := D.dep_008990A4(0);
      if N <> nil then
      begin
        F8 := dep_0040C9EC(N.dep_00896BAC('publishedfileid', ''), 0);
        F10 := N.dep_00896A8C('creatorappid', 0);
        F14 := N.dep_00896A8C('consumerappid:', 0);
        F18 := N.dep_00896BAC('contentfolder', '');
        F1C := N.dep_00896BAC('previewfile', '');
        F20 := dep_0040C9EC(N.dep_00896BAC('ownersteamid', ''), 0);
        F28 := N.dep_00896A8C('timecreated', 0);
        F2C := N.dep_00896A8C('timeupdated', 0);
        F30 := N.dep_00896A8C('visibility', 0);
        F34 := N.dep_008967B4('banned', False);
        F38 := N.dep_00896BAC('title', '');
        F3C := N.dep_00897A90('description', '', True);
        F40 := N.dep_00897A90('metadata', '', True);
        F44.dep_004270C4(N.dep_00896BAC('tags', ''));
        F48 := N.dep_00896BAC('filename', '');
        F4C := N.dep_00896A8C('filesize', 0);
        F50 := N.dep_00896A8C('previewfilesize', 0);
        F54 := N.dep_00896BAC('url', '');
        F58 := N.dep_00896A8C('filetype', 0);
        F5C := N.dep_008967B4('acceptedforuse', False);
        F4 := N.dep_00897A90('changenote', '', True);
      end;
    end;
  except
  end;
end;
end.
