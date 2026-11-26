unit GB008C7808;
interface
type
TB = (b0, b1, b2, b3, b4, b5, b6, b7, b8, b9, b10);
TBS = set of TB;
TX = class(TObject)
  Pad0: array[0..$501-5] of Byte;
  F501: Boolean;
  procedure sub_008C7808(Sender: TObject; const ASearch, AReplace: AnsiString; Line, Column: Integer; var Action: Byte);
end;
function dep_00440A98(const Msg: AnsiString; DlgType: Byte; Buttons: TBS; HelpCtx: Integer): Integer;
implementation
function dep_00440A98(const Msg: AnsiString; DlgType: Byte; Buttons: TBS; HelpCtx: Integer): Integer; begin Result := 0; end;
procedure TX.sub_008C7808(Sender: TObject; const ASearch, AReplace: AnsiString; Line, Column: Integer; var Action: Byte);
begin
  Action := 2;
  if F501 then
    case dep_00440A98('Replace it?', 3, [b0, b1, b3, b7], 0) of
      7: Action := 1;
      2: Action := 0;
      8: begin
        Action := 3;
        F501 := False;
      end;
    end;
end;
end.
