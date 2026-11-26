//5F5728 142 XGuiComboBox.sub_005F5728 TX.sub_005F5728
unit GB005F5728;
interface
type
T270 = class(TObject)
  procedure v00; virtual; procedure v04; virtual; procedure v08; virtual; procedure v0C; virtual;
  procedure v10; virtual; procedure v14; virtual; procedure v18; virtual; procedure v1C; virtual;
  procedure v20; virtual; procedure v24; virtual; procedure v28; virtual; procedure v2C; virtual;
  procedure v30; virtual; procedure v34; virtual; procedure v38; virtual;
  function v3C(const S: AnsiString; O: TObject): Integer; virtual;
  procedure dep_0053E5C8(const S: WideString; O: TObject);
end;
T2A8 = class(TObject)
  procedure v00; virtual; procedure v04; virtual; procedure v08; virtual; procedure v0C; virtual;
  procedure v10; virtual; procedure v14; virtual; procedure v18; virtual; procedure v1C; virtual;
  procedure v20; virtual; procedure v24; virtual; procedure v28; virtual; procedure v2C; virtual;
  procedure v30; virtual; procedure v34; virtual;
  procedure v38(B: Boolean); virtual;
end;
{$A1}
TX = class(TObject)
  Pad0: array[0..$270-$4-1] of Byte;
  F270: T270;
  F274: Integer;
  Pad1: array[0..$2A8-$278-1] of Byte;
  F2A8: T2A8;
  Pad2: array[0..$2B4-$2AC-1] of Byte;
  F2B4: Boolean;
  function dep_005F5AE4: Integer;
  procedure sub_005F5728(const S: AnsiString; O: TObject);
end;
{$A8}
implementation
procedure T270.v00; begin end; procedure T270.v04; begin end; procedure T270.v08; begin end; procedure T270.v0C; begin end;
procedure T270.v10; begin end; procedure T270.v14; begin end; procedure T270.v18; begin end; procedure T270.v1C; begin end;
procedure T270.v20; begin end; procedure T270.v24; begin end; procedure T270.v28; begin end; procedure T270.v2C; begin end;
procedure T270.v30; begin end; procedure T270.v34; begin end; procedure T270.v38; begin end;
function T270.v3C(const S: AnsiString; O: TObject): Integer; begin Result := 0; end;
procedure T270.dep_0053E5C8(const S: WideString; O: TObject); begin end;
procedure T2A8.v00; begin end; procedure T2A8.v04; begin end; procedure T2A8.v08; begin end; procedure T2A8.v0C; begin end;
procedure T2A8.v10; begin end; procedure T2A8.v14; begin end; procedure T2A8.v18; begin end; procedure T2A8.v1C; begin end;
procedure T2A8.v20; begin end; procedure T2A8.v24; begin end; procedure T2A8.v28; begin end; procedure T2A8.v2C; begin end;
procedure T2A8.v30; begin end; procedure T2A8.v34; begin end;
procedure T2A8.v38(B: Boolean); begin end;
function TX.dep_005F5AE4: Integer; begin Result := 0; end;
procedure TX.sub_005F5728(const S: AnsiString; O: TObject);
begin
  if F2B4 then
    F270.dep_0053E5C8(S, O)
  else
    F270.v3C(S, O);
  F2A8.v38(dep_005F5AE4 > F274);
end;
end.
