unit GB008C4138;
interface
type
TMsgDlgType = (mtWarning, mtError, mtInformation, mtConfirmation, mtCustom);
TMsgDlgBtn = (mbYes, mbNo, mbOK, mbCancel, mbAbort, mbRetry, mbIgnore, mbAll, mbNoToAll, mbYesToAll, mbHelp);
TMsgDlgButtons = set of TMsgDlgBtn;
TNm = class(TObject)
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual;
  procedure V4; virtual; procedure V5; virtual; procedure V6; virtual;
  function GetName: AnsiString; virtual;
end;
TCur = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: TNm;
end;
TGame = class(TObject)
  function dep_00705CA0: TCur;
  procedure dep_00709724(const S: AnsiString);
end;
TDoc = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: AnsiString;
  function dep_00864544: Boolean;
  function dep_00863AA0(I: Integer): TCur;
end;
TCtl = class(TObject)
  procedure dep_0043FB00;
end;
TV008C4138 = class(TObject)
  Pad0: array[0..$3C8-5] of Byte;
  F3C8: TCtl;
  Pad1: array[0..$40C-$3CC-1] of Byte;
  F40C: TCtl;
  Pad2: array[0..$4EC-$410-1] of Byte;
  F4EC: Byte;
  Pad3: array[0..$500-$4ED-1] of Byte;
  F500: Boolean;
  F504: TDoc;
  procedure dep_008C46D4;
  procedure dep_008C3A50;
  procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
end;
function dep_00440A98(const Msg: AnsiString; DlgType: TMsgDlgType; Buttons: TMsgDlgButtons; HelpCtx: Longint): Integer;
function dep_00705944: TGame;
implementation
procedure TNm.V0; begin end; procedure TNm.V1; begin end; procedure TNm.V2; begin end; procedure TNm.V3; begin end;
procedure TNm.V4; begin end; procedure TNm.V5; begin end; procedure TNm.V6; begin end;
function TNm.GetName: AnsiString; begin Result := ''; end;
function TGame.dep_00705CA0: TCur; begin Result := nil; end;
procedure TGame.dep_00709724(const S: AnsiString); begin end;
function TDoc.dep_00864544: Boolean; begin Result := False; end;
function TDoc.dep_00863AA0(I: Integer): TCur; begin Result := nil; end;
procedure TCtl.dep_0043FB00; begin end;
procedure TV008C4138.dep_008C46D4; begin end;
procedure TV008C4138.dep_008C3A50; begin end;
function dep_00440A98(const Msg: AnsiString; DlgType: TMsgDlgType; Buttons: TMsgDlgButtons; HelpCtx: Longint): Integer; begin Result := 0; end;
function dep_00705944: TGame; begin Result := nil; end;
procedure TV008C4138.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if F504 <> nil then begin
    if F500 or F504.dep_00864544 then begin
      case dep_00440A98('Save changes?'#13#10 + F504.F20, mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
        6: begin
             dep_008C46D4;
             F504 := nil;
             CanClose := True;
             F3C8.dep_0043FB00;
             F40C.dep_0043FB00;
             dep_008C3A50;
           end;
        7: begin
             if (F4EC = 1) and (F504.dep_00863AA0(0) = dep_00705944.dep_00705CA0) then
               dep_00705944.dep_00709724(dep_00705944.dep_00705CA0.F20.GetName);
             F504 := nil;
             CanClose := True;
             F3C8.dep_0043FB00;
             F40C.dep_0043FB00;
             dep_008C3A50;
           end;
        2: CanClose := False;
      end;
    end else begin
      F504 := nil;
      CanClose := True;
      F3C8.dep_0043FB00;
      F40C.dep_0043FB00;
      dep_008C3A50;
    end;
  end else begin
    F504 := nil;
    CanClose := True;
    F3C8.dep_0043FB00;
    F40C.dep_0043FB00;
    dep_008C3A50;
  end;
end;
end.
