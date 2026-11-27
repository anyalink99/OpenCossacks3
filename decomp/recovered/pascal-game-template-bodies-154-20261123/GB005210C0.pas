unit GB005210C0;
interface
type
  TOpts = set of 0..31;
  TSysInfo = record
    wProcessorArchitecture: Word;
    wReserved: Word;
    dwPageSize: Integer;
    Rest: array[0..6] of Integer;
  end;
  TBase = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  end;
  TC0051ED30 = class(TBase)
    constructor dep_0051FF3C(const N: string; O: TOpts; P1, P2, P3, P4, P5: Integer);
  end;
  TC0051DD40 = class(TBase)
    constructor dep_0051EA88(const N: string; O: TOpts; P1: Integer);
  end;
var
  dep_00902F78: Integer;
  dep_00902F7C: Integer;
  dep_00902F80: Integer;
  dep_00902F84: array[0..6] of Integer;
  SysInfo: TSysInfo absolute dep_00902F7C;
  dep_00902FA0: TC0051ED30;
  dep_00902FA4: TC0051ED30;
  dep_00902FAC: TC0051ED30;
  dep_00902FA8: TC0051ED30;
  dep_00902FB0: TC0051ED30;
  dep_00902FB4: TC0051ED30;
  dep_00902FB8: TC0051ED30;
  dep_00902FBC: TC0051ED30;
  dep_00902FC4: TC0051ED30;
  dep_00902FC0: TC0051DD40;
procedure dep_004082D4(var Info: TSysInfo); stdcall;
procedure sub_005210C0;
implementation
procedure TBase.V0; begin end;
procedure TBase.V1; begin end;
procedure TBase.V2; begin end;
procedure TBase.V3; begin end;
procedure TBase.V4; begin end;
procedure TBase.V5; begin end;
procedure TBase.V6; begin end;
procedure TBase.V7; begin end;
procedure TBase.V8; begin end;
constructor TC0051ED30.dep_0051FF3C(const N: string; O: TOpts; P1, P2, P3, P4, P5: Integer); begin end;
constructor TC0051DD40.dep_0051EA88(const N: string; O: TOpts; P1: Integer); begin end;
procedure dep_004082D4(var Info: TSysInfo); stdcall; begin end;
procedure sub_005210C0;
begin end;
initialization
  dep_004082D4(SysInfo);
  dep_00902F78 := dep_00902F80;
  if dep_00902F78 <= 0 then
    dep_00902F78 := $1000;
  dep_00902FA0 := TC0051ED30.dep_0051FF3C('pointer', [8], 0, 4, 0, 1, 0);
  dep_00902FA4 := TC0051ED30.dep_0051FF3C('boolean', [8], 0, 1, 0, 5, 0);
  dep_00902FAC := TC0051ED30.dep_0051FF3C('char', [8], 0, 1, 1, 2, 0);
  dep_00902FA8 := TC0051ED30.dep_0051FF3C('byte', [8], 0, 1, 0, 2, 0);
  dep_00902FB0 := TC0051ED30.dep_0051FF3C('smallint', [8], 0, 2, 1, 2, 0);
  dep_00902FB4 := TC0051ED30.dep_0051FF3C('word', [8], 0, 2, 0, 2, 0);
  dep_00902FB8 := TC0051ED30.dep_0051FF3C('integer', [8], 0, 4, 1, 2, 0);
  dep_00902FBC := TC0051ED30.dep_0051FF3C('longword', [8], 0, 4, 0, 2, 0);
  dep_00902FC4 := TC0051ED30.dep_0051FF3C('float', [8], 0, 4, 1, 3, 0);
  dep_00902FC0 := TC0051DD40.dep_0051EA88('string', [8], 0);
  dep_00902FA0.V8;
  dep_00902FA4.V8;
  dep_00902FA8.V8;
  dep_00902FAC.V8;
  dep_00902FB0.V8;
  dep_00902FB4.V8;
  dep_00902FB8.V8;
  dep_00902FBC.V8;
  dep_00902FC4.V8;
  dep_00902FC0.V8;
end.
