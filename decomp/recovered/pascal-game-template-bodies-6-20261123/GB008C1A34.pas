unit GB008C1A34;
interface
type
TV008C1A34 = class;
TW008C1A34 = class;
TV008C1A34 = class(TObject) Pad0: array[0..807] of Byte; FX: TW008C1A34; procedure sub_008C1A34; end;
TW008C1A34 = class(TObject) Pad0: array[0..75] of Byte; FY: TW008C1A34; Pad1: array[0..243] of Byte; FZ: Pointer; procedure dep_00707DDC(P, Q: Pointer); end;
function dep_00705944: TW008C1A34;
implementation
function dep_00705944: TW008C1A34;
begin Result := nil; end;
procedure TW008C1A34.dep_00707DDC(P, Q: Pointer);
begin end;
procedure TV008C1A34.sub_008C1A34;
begin if FX <> nil then dep_00705944.dep_00707DDC(FX.FY.FZ, nil); end;
end.
