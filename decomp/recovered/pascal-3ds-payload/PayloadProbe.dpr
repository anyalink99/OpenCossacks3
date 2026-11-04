library PayloadProbe;
uses C3File3DS in '..\pascal-3ds-support\C3File3DS.pas',
C3Types3DS in '..\pascal-3ds-support\C3Types3DS.pas',
C3Const3DS in '..\pascal-3ds-support\C3Const3DS.pas',
C3Utils3DS in '..\pascal-3ds-support\C3Utils3DS.pas',
C3Payload3DS,C3PayloadMemory;
var Keep:array[0..2]of Pointer;
procedure Retain;
begin Keep[0]:=@TFile3DSPayload.ReadChunkData;Keep[1]:=@C3PayloadMemory.FreeChunkData;Keep[2]:=Pointer(TFile3DSPayload);end;
exports Retain;
begin Retain;end.
