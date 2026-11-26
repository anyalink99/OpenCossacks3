unit GB008C1CF4;
interface
type
TEv = procedure(Sender: TObject) of object;
TL = class(TObject)
  F4: Integer;
end;
TD0042861C = class(TL) constructor dep_0042861C(A: Integer); end;
TD0042861CC = class of TD0042861C;
TF = class(TObject)
  function dep_00899DBC(A, B, C, D: Integer): Integer;
  procedure dep_00899ADC(L: TL);
end;
TD008986C0 = class(TF) constructor dep_008986C0; end;
TD008986C0C = class of TD008986C0;
TW = class(TObject)
  procedure dep_0070ABEC(X: Integer; const S: AnsiString);
end;
TE = class(TObject)
  Pad0: array[0..$318-5] of Byte;
  F318: TEv;
  procedure dep_0089EDDC(A: Integer);
  procedure dep_00479174;
end;
TFormStateMachines = class(TObject)
  procedure dep_008C1B78(Sender: TObject);
  procedure ButtonWatchConstsClick(Sender: TObject);
end;
var dep_00422D78: TD0042861CC;
  dep_00894E68: TD008986C0C;
function dep_00440ED0(const ACaption, APrompt, ADefault: AnsiString): AnsiString;
function dep_00705944: TW;
function dep_0089ED84: TE;
implementation
constructor TD0042861C.dep_0042861C(A: Integer); begin end;
function TF.dep_00899DBC(A, B, C, D: Integer): Integer; begin Result := 0; end;
procedure TF.dep_00899ADC(L: TL); begin end;
constructor TD008986C0.dep_008986C0; begin end;
procedure TW.dep_0070ABEC(X: Integer; const S: AnsiString); begin end;
procedure TE.dep_0089EDDC(A: Integer); begin end;
procedure TE.dep_00479174; begin end;
procedure TFormStateMachines.dep_008C1B78(Sender: TObject); begin end;
function dep_00440ED0(const ACaption, APrompt, ADefault: AnsiString): AnsiString; begin end;
function dep_00705944: TW; begin Result := nil; end;
function dep_0089ED84: TE; begin Result := nil; end;
procedure TFormStateMachines.ButtonWatchConstsClick(Sender: TObject);
var S: AnsiString; X: Integer; L: TL; F: TF;
begin
  S := dep_00440ED0('Watch constants', 'Enter name of constant', '');
  L := dep_00422D78.dep_0042861C(0);
  F := dep_00894E68.dep_008986C0;
  X := F.dep_00899DBC(0, 0, 0, 0);
  dep_00705944.dep_0070ABEC(X, S);
  F.dep_00899ADC(L);
  dep_0089ED84.dep_0089EDDC(L.F4);
  dep_0089ED84.F318 := dep_008C1B78;
  dep_0089ED84.dep_00479174;
  F.Free;
  L.Free;
end;
end.
