unit GB006CDF74;
//binds {"GB006CDF74.TP.Destroy": 5032416}
//sym TX.Destroy
interface
type
TP = class(TObject)
  destructor Destroy; override;
end;
TX = class(TP)
  Pad0: array[0..$18-5] of Byte;
  F18: TObject;
  Pad1: array[0..$138-$1C-1] of Byte;
  F138: Pointer;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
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
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  procedure V17; virtual;
  procedure V18; virtual;
  procedure V19; virtual;
  procedure V20; virtual;
  procedure V21; virtual;
  procedure V22; virtual;
  procedure V23; virtual;
  procedure V24; virtual;
  procedure V25; virtual;
  procedure V26; virtual;
  procedure V27; virtual;
  procedure V28; virtual;
  procedure V29; virtual;
  procedure dep_006D2B50;
  destructor Destroy; override;
end;
var dep_006C8908: Pointer;
procedure dep_00406E7C(var A: Pointer; T: Pointer);
implementation
destructor TP.Destroy; begin end;
procedure TX.V0; begin end;
procedure TX.V1; begin end;
procedure TX.V2; begin end;
procedure TX.V3; begin end;
procedure TX.V4; begin end;
procedure TX.V5; begin end;
procedure TX.V6; begin end;
procedure TX.V7; begin end;
procedure TX.V8; begin end;
procedure TX.V9; begin end;
procedure TX.V10; begin end;
procedure TX.V11; begin end;
procedure TX.V12; begin end;
procedure TX.V13; begin end;
procedure TX.V14; begin end;
procedure TX.V15; begin end;
procedure TX.V16; begin end;
procedure TX.V17; begin end;
procedure TX.V18; begin end;
procedure TX.V19; begin end;
procedure TX.V20; begin end;
procedure TX.V21; begin end;
procedure TX.V22; begin end;
procedure TX.V23; begin end;
procedure TX.V24; begin end;
procedure TX.V25; begin end;
procedure TX.V26; begin end;
procedure TX.V27; begin end;
procedure TX.V28; begin end;
procedure TX.V29; begin end;
procedure TX.dep_006D2B50; begin end;
procedure dep_00406E7C(var A: Pointer; T: Pointer); begin end;
destructor TX.Destroy;
begin
  dep_006D2B50;
  F18.Free;
  V29;
  dep_00406E7C(F138, dep_006C8908);
  inherited Destroy;
end;
end.
