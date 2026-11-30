{$H+,I-,R-,O+,W-}
unit GB00405BA8_V1;
interface
procedure dep_00405B84(var Dest: WideString; const Source: WideString);
procedure _WStrLAsg(var Dest: WideString; const Source: WideString);
implementation
procedure dep_00405B84(var Dest: WideString; const Source: WideString);
begin
end;

procedure _WStrLAsg(var Dest: WideString; const Source: WideString);
asm
        JMP   dep_00405B84
end;
end.
