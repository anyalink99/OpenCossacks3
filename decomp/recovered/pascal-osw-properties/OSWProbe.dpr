library OSWProbe;uses C3OSWProperties;procedure Retain(N:TNode;var A:TVector4;var B:TVector3;C:TVector2;Color:TColor4);begin
N.ReadBoolean('',False);
N.ReadByte('',0);
N.ReadDouble('',0);
N.ReadInteger('',0);
N.ReadSingle('',0);
N.ReadWord('',0);
N.WriteBoolean('',False);
N.WriteDouble('',0);
N.WriteInteger('',0);
N.WriteSingle('',0);
N.ReadVector2('',C);N.ReadString('','');N.WriteString('','');N.ReadWide('','');N.WriteWide('','');N.SetIntegerValue(0);N.SetSingleValue(0);N.SetBooleanValue(False);N.SingleValue;N.Detach;N.IntegerValue;N.ReadLines('',nil,False);N.ReadMultiline('','',False);N.WriteLines('',nil,False);N.WriteMultiline('','',False);N.WriteDefaultInteger('',0,0);N.WriteDefaultString('','','');N.WriteDefaultSingle('',0,0);N.WriteDefaultBoolean('',False,False);N.WideValue;N.SetWideValue('');HexDigit('0');
N.WriteVector4('',A,0);N.SerializeVector4(A,'',0);
N.ReadColor4('',Color,0);N.WriteColor4('',Color,0);N.SerializeColor4(Color,'',0);
N.ReadVector3('',B,0);N.WriteVector3('',B,0);
end;exports Retain;begin end.
