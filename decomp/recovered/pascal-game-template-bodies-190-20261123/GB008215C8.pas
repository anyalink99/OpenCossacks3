unit GB008215C8;
interface
uses Classes;
type
TPersistentObject = class(TPersistent)
end;
TPersistentObjectList = class(TPersistentObject)
end;
TXSpaceSector = class(TPersistentObjectList)
end;
TE = class(TObject)
  destructor Destroy; override;
end;
TA = class(TObject)
  procedure dep_00545CFC;
end;
TB = class(TObject)
  procedure dep_00546100;
end;
TV = class(TObject)
  procedure v00; virtual;
  procedure v04; virtual;
  procedure v08; virtual;
  procedure v0C; virtual;
  procedure v10; virtual;
  procedure v14; virtual;
  procedure v18; virtual;
  procedure v1C; virtual;
  procedure v20; virtual;
  procedure v24; virtual;
  procedure v28; virtual;
  procedure v2C; virtual;
  procedure v30; virtual;
  procedure v34; virtual;
  procedure v38; virtual;
  procedure v3C; virtual;
  procedure v40; virtual;
  procedure v44; virtual;
  procedure v48; virtual;
end;
TX = class(TObject)
  Pad0: array[0..$A4-5] of Byte;
  FA4: Integer;
  FA8: Integer;
  Pad1: array[0..$BC-$AC-1] of Byte;
  FBC: array of array of TXSpaceSector;
  Pad2: array[0..$1A0-$C0-1] of Byte;
  F1A0: TA;
  F1A4: TA;
  F1A8: TB;
  F1AC: TA;
  F1B0: TB;
  Pad3: array[0..$1C0-$1B4-1] of Byte;
  F1C0: TV;
  procedure sub_008215C8;
end;
implementation
destructor TE.Destroy; begin end;
procedure TA.dep_00545CFC; begin end;
procedure TB.dep_00546100; begin end;
procedure TV.v00; begin end;
procedure TV.v04; begin end;
procedure TV.v08; begin end;
procedure TV.v0C; begin end;
procedure TV.v10; begin end;
procedure TV.v14; begin end;
procedure TV.v18; begin end;
procedure TV.v1C; begin end;
procedure TV.v20; begin end;
procedure TV.v24; begin end;
procedure TV.v28; begin end;
procedure TV.v2C; begin end;
procedure TV.v30; begin end;
procedure TV.v34; begin end;
procedure TV.v38; begin end;
procedure TV.v3C; begin end;
procedure TV.v40; begin end;
procedure TV.v44; begin end;
procedure TV.v48; begin end;
procedure TX.sub_008215C8;
var I, J: Integer;
begin
  if FBC <> nil then begin
    for J := 0 to FA8 - 1 do
      for I := 0 to FA4 - 1 do begin
        FBC[I][J].Destroy;
        FBC[I][J] := nil;
      end;
    FBC := nil;
  end;
  F1A0.dep_00545CFC;
  F1A4.dep_00545CFC;
  F1A8.dep_00546100;
  F1AC.dep_00545CFC;
  F1B0.dep_00546100;
  F1C0.v48;
end;
end.
