unit GB0067B298;
interface
type
TT = class(TObject)
  Pad0: array[0..$64-$4-1] of Byte;
  F64: Boolean;
  procedure V00; virtual; abstract;
  procedure V04; virtual; abstract;
  procedure V08; virtual; abstract;
  procedure V0C; virtual; abstract;
  procedure V10; virtual; abstract;
  procedure V14; virtual; abstract;
  procedure V18; virtual; abstract;
  procedure V1C; virtual; abstract;
  procedure V20; virtual; abstract;
  procedure V24; virtual; abstract;
  procedure V28; virtual; abstract;
  procedure V2C; virtual; abstract;
  procedure V30; virtual; abstract;
  procedure V34; virtual; abstract;
  procedure SetFlag(B: Boolean); virtual; abstract;
end;
TOb = class(TObject)
  procedure V00; virtual; abstract;
  procedure V04; virtual; abstract;
  procedure V08; virtual; abstract;
  procedure V0C; virtual; abstract;
  procedure V10; virtual; abstract;
  procedure V14; virtual; abstract;
  procedure V18; virtual; abstract;
  procedure V1C; virtual; abstract;
  procedure V20; virtual; abstract;
  procedure V24; virtual; abstract;
  procedure V28; virtual; abstract;
  procedure V2C; virtual; abstract;
  procedure V30; virtual; abstract;
  procedure SetH(V: Integer); virtual; abstract;
  procedure V38; virtual; abstract;
  procedure V3C; virtual; abstract;
  procedure SetW(V: Integer); virtual; abstract;
  procedure V44; virtual; abstract;
  procedure V48; virtual; abstract;
  procedure V4C; virtual; abstract;
  procedure SaveTo(const S: string); virtual; abstract;
end;
TM = class(TObject)
  procedure dep_004D24D8(B: Boolean);
  function dep_004D15B8: TOb;
end;
T54 = class(TObject)
  function dep_0057C968: TM;
end;
T4C = class(TObject)
  Pad0: array[0..$54-$4-1] of Byte;
  F54: T54;
  Pad1: array[0..$1A5-$58-1] of Byte;
  F1A5: Boolean;
  function dep_00710248: TT;
end;
TG = class(TObject)
  Pad0: array[0..$4C-$4-1] of Byte;
  F4C: T4C;
end;
var dep_008FA3B0: string;
function dep_00705944: TG;
function dep_0040F008: TDateTime;
function dep_0040FC98(const F: string; D: TDateTime): string;
function dep_00891EE0: string;
function dep_004C3618(const S: string): Boolean;
function dep_0040D0A4(const S: string): string;
function dep_004C322C(const S: string): Boolean;
procedure sub_0067B298(Flag: Boolean; const Name: string; W, H: Integer); stdcall;
implementation
function dep_00705944: TG; begin Result := nil; end;
function dep_0040F008: TDateTime; begin Result := 0; end;
function dep_0040FC98(const F: string; D: TDateTime): string; begin end;
function dep_00891EE0: string; begin end;
function dep_004C3618(const S: string): Boolean; begin Result := False; end;
function dep_0040D0A4(const S: string): string; begin end;
function dep_004C322C(const S: string): Boolean; begin Result := False; end;
procedure TM.dep_004D24D8(B: Boolean); begin end;
function TM.dep_004D15B8: TOb; begin Result := nil; end;
function T54.dep_0057C968: TM; begin Result := nil; end;
function T4C.dep_00710248: TT; begin Result := nil; end;
procedure sub_0067B298(Flag: Boolean; const Name: string; W, H: Integer); stdcall;
var O: TOb; S: string; Dir: string; B: Boolean; C: Char;
begin
  B := dep_00705944.F4C.dep_00710248.F64;
  O := nil;
  try
    dep_00705944.F4C.dep_00710248.SetFlag(Flag);
    dep_00705944.F4C.F54.dep_0057C968.dep_004D24D8(False);
    O := dep_00705944.F4C.F54.dep_0057C968.dep_004D15B8;
    if Name = '' then
    begin
    if dep_00705944.F4C.F1A5 then
      Dir := '.\screenshots\' + dep_0040FC98('dd.mm.yy', dep_0040F008) + '\'
    else
      Dir := dep_00891EE0 + 'screenshots' + '\' + dep_0040FC98('dd.mm.yy', dep_0040F008) + '\';
    Dir := Dir + 'shot ' + dep_0040FC98('hh.nn.ss', dep_0040F008);
    if dep_004C3618(Dir + '.bmp') then
    begin
      for C := 'a' to 'z' do
      begin
        S := Dir + ' ' + C + '.bmp';
        if not dep_004C3618(S) then
          Break;
      end;
    end
    else
      S := Dir + '.bmp';
    end
    else
      S := Name;
    if (W > 0) and (H > 0) then
    begin
      O.SetW(W);
      O.SetH(H);
    end;
    dep_004C322C(dep_0040D0A4(S));
    O.SaveTo(S);
    dep_008FA3B0 := S;
  finally
    dep_00705944.F4C.dep_00710248.SetFlag(B);
    O.Free;
  end;
end;
end.
