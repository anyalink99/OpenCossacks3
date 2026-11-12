unit PropertyRules91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils;
type TRuleFlag91=(rf0,rf1,rf2,rf3,rf4,rf5,rf6,rf7);TRuleFlags91=set of TRuleFlag91;
TPRTOSWBitmapFontHSpace91=class(TObject)
Gap4:array[0..47]of Byte;
Stored:Integer;
procedure SetValue(Value:Integer);
end;
TPRTOSWBitmapFontVSpace91=class(TObject)
Gap4:array[0..51]of Byte;
Stored:Integer;
procedure SetValue(Value:Integer);
end;
TPRTOSWTextureExItemTextureIndex91=class(TObject)
Gap4:array[0..11]of Byte;
Stored:Integer;
procedure SetValue(Value:Integer);
end;
TPRTOSWBaseSoundSourcePriority91=class(TObject)
Gap4:array[0..19]of Byte;
Stored:Integer;
Gap1C:array[0..35]of Byte;
Flags:TRuleFlags91;
procedure SetValue(Value:Integer);
end;
TPRTOSWBaseSoundSourceNbLoops91=class(TObject)
Gap4:array[0..59]of Byte;
Flags:TRuleFlags91;
Gap41:array[0..2]of Byte;
Stored:Integer;
procedure SetValue(Value:Integer);
end;
TPRTOSWBaseSoundSourceFrequency91=class(TObject)
Gap4:array[0..59]of Byte;
Flags:TRuleFlags91;
Gap41:array[0..6]of Byte;
Stored:Integer;
procedure SetValue(Value:Integer);
end;
TPRTOSWSceneObjectsSorting91=class(TObject)
Gap4:array[0..79]of Byte;
Stored:Byte;
procedure SetValue(Value:Byte);
end;
TPRTOSWSceneVisibilityCulling91=class(TObject)
Gap4:array[0..80]of Byte;
Stored:Byte;
procedure SetValue(Value:Byte);
end;
TPRTOSWAnimatedSpritePixelRatio91=class(TObject)
Gap4:array[0..171]of Byte;
Stored:Integer;
procedure SetValue(Value:Integer);
end;
TPRTControlHelpContext91=class(TObject)
Gap4:array[0..23]of Byte;
StateLow:TRuleFlags91;
Gap1D:array[0..306]of Byte;
ContextMode:Boolean;
Gap151:array[0..6]of Byte;
Stored:Integer;
procedure SetValue(Value:Integer);
end;
TPRTXLightPatternsBlendToPatternIndex91=class(TObject)
Gap4:array[0..27]of Byte;
Stored:Integer;
function NativeCount:Integer;
procedure SetValue(Value:Integer);
end;
TPRTXCmdsDefaultCmdIndex91=class(TObject)
Gap4:array[0..19]of Byte;
Stored:Integer;
function NativeCount:Integer;
procedure SetValue(Value:Integer);
end;
TPRTOSWSoundSampleDefRandomOffset91=class(TObject)
Gap4:array[0..59]of Byte;
Stored:Integer;
procedure SetValue(Value:Integer);
end;
TPRTOSWBaseSoundSourceRandomOffset91=class(TObject)
Gap4:array[0..79]of Byte;
Stored:Integer;
procedure SetValue(Value:Integer);
end;
TPRTSpriteAnimationCurrentFrame91=class(TObject)
Gap4:array[0..7]of Byte;
Stored:Integer;
procedure Notify;
procedure SetValue(Value:Integer);
end;
TPRTXRenderTreeHDRType91=class(TObject)
Gap4:array[0..328]of Byte;
Stored:Byte;
Gap14E:array[0..6]of Byte;
Changed:Boolean;
procedure SetValue(Value:Byte);
end;
TPRTXGroupFlagman91=class(TObject)
Gap4:array[0..351]of Byte;
Stored:TObject;
function IndexOf(Value:TObject):Integer;
procedure SetValue(Value:TObject);
end;
TPRTListColumnWidth91=class(TObject)
Gap4:array[0..15]of Byte;
Maximum:Integer;
Minimum:Integer;
Gap1C:array[0..7]of Byte;
Stored:Integer;
procedure Notify;
procedure SetValue(Value:Integer);
end;
TPRTPanelParentFont91=class(TObject)
Gap4:array[0..23]of Byte;
StateLow:TRuleFlags91;
Gap1D:array[0..18]of Byte;
Parent:TObject;
Gap34:array[0..36]of Byte;
Stored:Boolean;
procedure Dispatch(Message:Cardinal;WParam,LParam:Integer);
procedure SetValue(Value:Boolean);
end;
TPRTPanelParentColor91=class(TObject)
Gap4:array[0..23]of Byte;
StateLow:TRuleFlags91;
Gap1D:array[0..18]of Byte;
Parent:TObject;
Gap34:array[0..37]of Byte;
Stored:Boolean;
procedure Dispatch(Message:Cardinal;WParam,LParam:Integer);
procedure SetValue(Value:Boolean);
end;
TPRTImageParentShowHint91=class(TObject)
Gap4:array[0..23]of Byte;
StateLow:TRuleFlags91;
Gap1D:array[0..18]of Byte;
Parent:TObject;
Gap34:array[0..101]of Byte;
Stored:Boolean;
procedure Dispatch(Message:Cardinal;WParam,LParam:Integer);
procedure SetValue(Value:Boolean);
end;
TPRTPanelParentCtl3D91=class(TObject)
Gap4:array[0..23]of Byte;
StateLow:TRuleFlags91;
Gap1D:array[0..18]of Byte;
Parent:TObject;
Gap34:array[0..372]of Byte;
Stored:Boolean;
procedure Dispatch(Message:Cardinal;WParam,LParam:Integer);
procedure SetValue(Value:Boolean);
end;
TPRTFormPosition91=class(TObject)
Gap4:array[0..23]of Byte;
StateLow:TRuleFlags91;
Gap1D:array[0..530]of Byte;
Stored:Byte;
procedure Notify;
procedure SetValue(Value:Byte);
end;
implementation
procedure TPRTOSWBitmapFontHSpace91.SetValue(Value:Integer);begin if Value>0 then Stored:=Value else Stored:=0;end;
procedure TPRTOSWBitmapFontVSpace91.SetValue(Value:Integer);begin if Value>0 then Stored:=Value else Stored:=0;end;
procedure TPRTOSWTextureExItemTextureIndex91.SetValue(Value:Integer);begin if Value<0 then Value:=0;if Value<>Stored then Stored:=Value;end;
procedure TPRTOSWBaseSoundSourcePriority91.SetValue(Value:Integer);begin if Value<>Stored then begin Stored:=Value;Include(Flags,rf2);end;end;
procedure TPRTOSWBaseSoundSourceNbLoops91.SetValue(Value:Integer);begin if Value<>Stored then begin Stored:=Value;Include(Flags,rf2);end;end;
procedure TPRTOSWBaseSoundSourceFrequency91.SetValue(Value:Integer);begin if Value<>Stored then begin Stored:=Value;Include(Flags,rf2);end;end;
procedure TPRTOSWSceneObjectsSorting91.SetValue(Value:Byte);begin if Value<>Stored then begin if Value=0 then Stored:=3 else Stored:=Value;end;end;
procedure TPRTOSWSceneVisibilityCulling91.SetValue(Value:Byte);begin if Value<>Stored then begin if Value=0 then Stored:=1 else Stored:=Value;end;end;
procedure TPRTOSWAnimatedSpritePixelRatio91.SetValue(Value:Integer);begin if(Value<>Stored)and(Value>0)then Stored:=Value;end;
procedure TPRTControlHelpContext91.SetValue(Value:Integer);begin if not(rf0 in StateLow)then ContextMode:=True;Stored:=Value;end;
function TPRTXLightPatternsBlendToPatternIndex91.NativeCount:Integer;begin raise Exception.Create('Retained native property rule boundary');end;
procedure TPRTXLightPatternsBlendToPatternIndex91.SetValue(Value:Integer);begin if(Value>=0)and(Value<NativeCount)then Stored:=Value;end;
function TPRTXCmdsDefaultCmdIndex91.NativeCount:Integer;begin raise Exception.Create('Retained native property rule boundary');end;
procedure TPRTXCmdsDefaultCmdIndex91.SetValue(Value:Integer);begin if(Value<NativeCount)and(Value>=0)then Stored:=Value;end;
procedure TPRTOSWSoundSampleDefRandomOffset91.SetValue(Value:Integer);begin if Value<0 then Stored:=0 else if Value>100 then Stored:=100 else Stored:=Value;end;
procedure TPRTOSWBaseSoundSourceRandomOffset91.SetValue(Value:Integer);begin if Value<0 then Stored:=0 else if Value>100 then Stored:=100 else Stored:=Value;end;
procedure TPRTSpriteAnimationCurrentFrame91.Notify;begin raise Exception.Create('Retained native property rule boundary');end;
procedure TPRTSpriteAnimationCurrentFrame91.SetValue(Value:Integer);begin if Value<>Stored then begin Stored:=Value;if Stored<0 then Stored:=-1;Notify;end;end;
procedure TPRTXRenderTreeHDRType91.SetValue(Value:Byte);begin if Value<>Stored then begin if Stored=0 then Changed:=False else Changed:=True;Stored:=Value;end;end;
function TPRTXGroupFlagman91.IndexOf(Value:TObject):Integer;begin raise Exception.Create('Retained native property rule boundary');end;
procedure TPRTXGroupFlagman91.SetValue(Value:TObject);begin if Value<>Stored then begin if(Value=nil)or(IndexOf(Value)>=0)then Stored:=Value;end;end;
procedure TPRTListColumnWidth91.Notify;begin raise Exception.Create('Retained native property rule boundary');end;
procedure TPRTListColumnWidth91.SetValue(Value:Integer);begin if Value<>Stored then begin if(Value<Minimum)and(Value>=0)then Value:=Minimum else if(Maximum>0)and(Value>Maximum)then Value:=Maximum;Stored:=Value;Notify;end;end;
procedure TPRTPanelParentFont91.Dispatch(Message:Cardinal;WParam,LParam:Integer);begin raise Exception.Create('Retained native property rule boundary');end;
procedure TPRTPanelParentFont91.SetValue(Value:Boolean);begin if Value<>Stored then begin Stored:=Value;if(Parent<>nil)and not(rf1 in StateLow)then Dispatch($B008,0,0);end;end;
procedure TPRTPanelParentColor91.Dispatch(Message:Cardinal;WParam,LParam:Integer);begin raise Exception.Create('Retained native property rule boundary');end;
procedure TPRTPanelParentColor91.SetValue(Value:Boolean);begin if Value<>Stored then begin Stored:=Value;if(Parent<>nil)and not(rf1 in StateLow)then Dispatch($B009,0,0);end;end;
procedure TPRTImageParentShowHint91.Dispatch(Message:Cardinal;WParam,LParam:Integer);begin raise Exception.Create('Retained native property rule boundary');end;
procedure TPRTImageParentShowHint91.SetValue(Value:Boolean);begin if Value<>Stored then begin Stored:=Value;if(Parent<>nil)and not(rf1 in StateLow)then Dispatch($B023,0,0);end;end;
procedure TPRTPanelParentCtl3D91.Dispatch(Message:Cardinal;WParam,LParam:Integer);begin raise Exception.Create('Retained native property rule boundary');end;
procedure TPRTPanelParentCtl3D91.SetValue(Value:Boolean);begin if Value<>Stored then begin Stored:=Value;if(Parent<>nil)and not(rf1 in StateLow)then Dispatch($B011,0,0);end;end;
procedure TPRTFormPosition91.Notify;begin raise Exception.Create('Retained native property rule boundary');end;
procedure TPRTFormPosition91.SetValue(Value:Byte);begin if Value<>Stored then begin Stored:=Value;if not(rf4 in StateLow)then Notify;end;end;
end.
