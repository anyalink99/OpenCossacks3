unit GB008C46D4;
interface
type
TBtn = (mbYes, mbNo, mbOK, mbCancel, mbAbort, mbRetry, mbIgnore, mbAll, mbNoToAll, mbYesToAll, mbHelp);
TBtns = set of TBtn;
TW4 = class(TObject)
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual; procedure V4; virtual; procedure V5; virtual; procedure V6; virtual; function V7: AnsiString; virtual;
end;
TW3 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Boolean;
  Pad1: array[0..6] of Byte;
  F20: TW4;
  F24: Integer;
end;
TW2 = class(TObject)
  Pad0: array[0..143] of Byte;
  F94: Integer;
  function dep_00705CA0: TW3;
  procedure dep_00709724(const S: AnsiString);
  procedure dep_007098A8(I: Integer);
end;
TW1 = class(TObject)
  function dep_00863AA0(I: Integer): TW3;
  procedure dep_008627F4(I: Integer);
end;
TW5 = class(TObject)
  procedure dep_008C1940(O: TObject);
end;
TV008C46D4 = class(TObject)
  Pad0: array[0..1255] of Byte;
  F4EC: Byte;
  Pad1: array[0..18] of Byte;
  F500: Boolean;
  Pad2: array[0..2] of Byte;
  F504: TW1;
  Pad3: array[0..7] of Byte;
  F510: TObject;
  F514: Integer;
  procedure dep_008C4FCC(Sender: TObject);
  procedure dep_008C3EF0;
  procedure dep_008C4858;
  procedure sub_008C46D4;
end;
function dep_00705944: TW2;
function dep_008C1740: TW5;
function dep_00440A98(const Msg: AnsiString; DlgType: Byte; Buttons: TBtns; HelpCtx: Integer): Integer;
implementation
procedure TW4.V0; begin end;
procedure TW4.V1; begin end;
procedure TW4.V2; begin end;
procedure TW4.V3; begin end;
procedure TW4.V4; begin end;
procedure TW4.V5; begin end;
procedure TW4.V6; begin end;
function TW4.V7: AnsiString; begin Result := ''; end;
function TW2.dep_00705CA0: TW3; begin Result := nil; end;
procedure TW2.dep_00709724(const S: AnsiString); begin end;
procedure TW2.dep_007098A8(I: Integer); begin end;
function TW1.dep_00863AA0(I: Integer): TW3; begin Result := nil; end;
procedure TW1.dep_008627F4(I: Integer); begin end;
procedure TW5.dep_008C1940(O: TObject); begin end;
procedure TV008C46D4.dep_008C4FCC(Sender: TObject); begin end;
procedure TV008C46D4.dep_008C3EF0; begin end;
procedure TV008C46D4.dep_008C4858; begin end;
function dep_00705944: TW2; begin Result := nil; end;
function dep_008C1740: TW5; begin Result := nil; end;
function dep_00440A98(const Msg: AnsiString; DlgType: Byte; Buttons: TBtns; HelpCtx: Integer): Integer; begin Result := 0; end;
procedure TV008C46D4.sub_008C46D4;
begin
  if F504 = nil then Exit;
  if (F4EC = 1) and (F504.dep_00863AA0(0) = dep_00705944.dep_00705CA0) then begin
    if dep_00705944.dep_00705CA0.F18 and (dep_00705944.dep_00705CA0.F24 <> dep_00705944.F94) then
      if dep_00440A98('Compile framework library?', 3, [mbYes, mbNo], 0) = 6 then dep_008C4FCC(Self);
    dep_00705944.dep_00709724(dep_00705944.dep_00705CA0.F20.V7);
    dep_00705944.dep_007098A8(0);
    dep_00705944.dep_00705CA0.F18 := False;
    F500 := False;
    dep_008C3EF0;
    Exit;
  end;
  if F514 = 0 then begin
    dep_008C4858;
    Exit;
  end;
  F504.dep_008627F4(F514);
  F500 := False;
  dep_008C3EF0;
  if F510 <> nil then dep_008C1740.dep_008C1940(F510);
end;
end.
