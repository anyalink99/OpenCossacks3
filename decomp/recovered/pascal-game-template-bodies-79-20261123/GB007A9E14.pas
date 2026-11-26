unit GB007A9E14;
interface
type
TR = record A: array[0..29] of Integer; end;
T44 = class(TObject)
  procedure dep_00890CA4(A, B, C: Single);
end;
TOw = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: T44;
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure v2; virtual; abstract;
  procedure v3; virtual; abstract;
  procedure v4; virtual; abstract;
  procedure v5; virtual; abstract;
  procedure v6; virtual; abstract;
  procedure v7; virtual; abstract;
  procedure v8; virtual; abstract;
  procedure v9; virtual; abstract;
  procedure v10; virtual; abstract;
  procedure v11; virtual; abstract;
  procedure v12; virtual; abstract;
  procedure v13; virtual; abstract;
  procedure v14; virtual; abstract;
  procedure v15; virtual; abstract;
  procedure v16; virtual; abstract;
  procedure v17; virtual; abstract;
  procedure v18; virtual; abstract;
  procedure v19; virtual; abstract;
  procedure v20; virtual; abstract;
  procedure v21; virtual; abstract;
  procedure v22; virtual; abstract;
  procedure v23; virtual; abstract;
  procedure v24; virtual; abstract;
  procedure v25; virtual; abstract;
  procedure v26; virtual; abstract;
  function V6C(C: TClass): TObject; virtual; abstract;
end;
TCam = class(TObject)
  Pad0: array[0..227] of Byte;
  FE8: TObject;
  procedure dep_004CE668(O: TOw);
end;
TP007A9E14 = class(TObject)
  constructor Create;
end;
TV007A9E14 = class(TP007A9E14)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: TOw;
  F14: TR;
  F8C: TR;
  F104: Integer;
  F108: Integer;
  Pad1: array[0..3] of Byte;
  F110: Boolean;
  F114: Single;
  F118: Single;
  F11C: TCam;
  procedure dep_007A9ED8(var R: TR);
  constructor Create(AOwner: TOw);
end;
var dep_007A4F58: TClass;
implementation
procedure T44.dep_00890CA4(A, B, C: Single); begin end;
procedure TCam.dep_004CE668(O: TOw); begin end;
constructor TP007A9E14.Create; begin end;
procedure TV007A9E14.dep_007A9ED8(var R: TR); begin end;
constructor TV007A9E14.Create(AOwner: TOw);
begin
  inherited Create;
  F10 := AOwner;
  F104 := 1;
  F108 := 1;
  AOwner.F44.dep_00890CA4(0, 0, 0);
  F11C := TCam(AOwner.V6C(dep_007A4F58));
  F11C.dep_004CE668(AOwner);
  F11C.FE8 := Self;
  F110 := True;
  F114 := 3000;
  F118 := 30;
  dep_007A9ED8(F14);
  dep_007A9ED8(F8C);
end;
end.
