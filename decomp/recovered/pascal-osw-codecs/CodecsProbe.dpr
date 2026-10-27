library CodecsProbe;
uses Classes,C3MapNative in '..\pascal-map-io\C3MapNative.pas', C3CastleImport in '..\pascal-castle-import\C3CastleImport.pas', C3OSWCodecs in 'C3OSWCodecs.pas';
procedure Retain(N:TOSWNodeMethods;var Output;S:AnsiString);
begin
 N.Convert(Output,S,TOSWDC_String);
N.Convert(Output,S,TOSWDC_Integer);
N.Convert(Output,S,TOSWDC_Word);
N.Convert(Output,S,TOSWDC_LongWord);
N.Convert(Output,S,TOSWDC_Single);
N.Convert(Output,S,TOSWDC_Double);
N.Convert(Output,S,TOSWDC_Boolean);
N.Convert(Output,S,TOSWDC_Byte);
end;
procedure RetainParser(N:TOSWNodeMethods;L:TStrings;var I:Integer);
begin ReadOSWStruct(N,L,0,I);ReadOSWSection(N,L,0,I);end;
procedure RetainLoad(P:TOSWParserMethods;S:TStream);
begin P.LoadOSW(S);end;
exports OSWFloat,Retain,RetainParser,RetainLoad;
begin end.
