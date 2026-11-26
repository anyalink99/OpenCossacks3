unit GB004EB25C;
//sym TC004E7644.Assign
//keep ["TC004E7644"]
//binds {"GB004EB25C.TP.Assign": 4347544}
interface
type
TE = (e0, e1, e2, e3, e4, e5);
TP = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure Assign(Source: TObject); virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
end;
TC004E7644 = class(TP)
  Pad0: array[0..$30-5] of Byte;
  F30: array[TE] of TP;
  F48: array[TE] of AnsiString;
  procedure Assign(Source: TObject); override;
end;
implementation
procedure TP.V0; begin end;
procedure TP.V1; begin end;
procedure TP.Assign(Source: TObject); begin end;
procedure TP.V3; begin end;
procedure TP.V4; begin end;
procedure TP.V5; begin end;
procedure TP.V6; begin end;
procedure TP.V7; begin end;
procedure TP.V8; begin end;
procedure TP.V9; begin end;
procedure TP.V10; begin end;
procedure TP.V11; begin end;
procedure TP.V12; begin end;
procedure TP.V13; begin end;
procedure TC004E7644.Assign(Source: TObject);
var I: TE;
begin
  if Source <> nil then begin
    if Source is TC004E7644 then begin
      for I := Low(TE) to High(TE) do begin
        F30[I].Assign(TC004E7644(Source).F30[I]);
        F48[I] := TC004E7644(Source).F48[I];
      end;
      V13;
    end else
      inherited Assign(Source);
  end else
    inherited Assign(Source);
end;
end.
