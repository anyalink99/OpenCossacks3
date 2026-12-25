unit frmPFXSourceEditor;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, OSWAnimatedSprite,
  OSWScene, XGameObject, XParticleFX;

type
  TFormPFXSourceEditor = class(TForm)
    ListBoxPFXSourceLibrary: TListBox;
    ButtonAddPFXLibSource: TButton;
    ButtonRemovePFXLibSource: TButton;
    ButtonOpen: TButton;
    ButtonSaveAs: TButton;
    GroupBoxSourcePFXEffect: TGroupBox;
    EditLibSourceName: TEdit;
    LabelSrcInitialVelocity: TLabel;
    EditSrcInitialVelocity: TEdit;
    ButtonSrcInitialVelocity: TButton;
    LabelSrcVelocityDispersion: TLabel;
    EditSrcVelocityDispersion: TEdit;
    LabelSrcInitialPosition: TLabel;
    EditSrcInitialPosition: TEdit;
    ButtonSrcInitialPosition: TButton;
    LabelSrcPositionDispersion: TLabel;
    EditSrcPositionDispersion: TEdit;
    LabelSrcPositionDispersionRange: TLabel;
    EditSrcPositionDispersionRange: TEdit;
    ButtonSrcPositionDispersionRange: TButton;
    LabelSrcParticleInterval: TLabel;
    EditSrcParticleInterval: TEdit;
    LabelSrcVelocityMode: TLabel;
    ComboBoxSrcVelocityMode: TComboBox;
    LabelSrcDispersionMode: TLabel;
    ComboBoxSrcDispersionMode: TComboBox;
    LabelSrcRotationDispersion: TLabel;
    EditSrcRotationDispersion: TEdit;
    CheckBoxSrcEnabled: TCheckBox;
    CheckBoxSrcDisabledIfOwnerInvisible: TCheckBox;
    LabelSrcEffectScale: TLabel;
    EditSrcEffectScale: TEdit;
    OpenDialog: TOpenDialog;
    SaveDialog: TSaveDialog;
    LabelSrcLifeTime: TLabel;
    EditSrcLifeTime: TEdit;
    LabelSrcProgressMode: TLabel;
    ComboBoxSrcProgressMode: TComboBox;
    LabelSrcExpNumbParticles: TLabel;
    EditSrcExpNumbParticles: TEdit;
    LabelSrcMinExpInitSpeed: TLabel;
    EditSrcMinExpInitSpeed: TEdit;
    LabelSrcMaxExpInitSpeed: TLabel;
    EditSrcMaxExpInitSpeed: TEdit;
    LabelSrcSleepTime: TLabel;
    EditSrcSleepTime: TEdit;
    ListBoxEffects: TListBox;
    ButtonCreateEffect: TButton;
    ButtonDeleteEffect: TButton;
    ButtonAssignToEffect: TButton;
    LabelSourceLibrary: TLabel;
    LabelEffects: TLabel;
    ButtonAssignToSource: TButton;
    ButtonSingleParser: TButton;
    ButtonFullParser: TButton;
    PanelTop: TPanel;
    LabelLibManager: TLabel;
    ComboBoxLibManager: TComboBox;
    ButtonLibManager: TButton;
    GroupBoxBThorFX: TGroupBox;
    LabelLibSourceID: TLabel;
    EditLibSourceID: TEdit;
    LabelLibSourceName: TLabel;
    PanelLeft: TPanel;
    LabelBThorFXTarget: TLabel;
    EditBThorFXTarget: TEdit;
    ButtonBThorFXTarget: TButton;
    LabelBThorFXOffset: TLabel;
    EditBThorFXOffset: TEdit;
    ButtonBThorFXOffset: TButton;
    LabelBThorFXGlowSize: TLabel;
    EditBThorFXGlowSize: TEdit;
    LabelBThorFXVibrate: TLabel;
    EditBThorFXVibrate: TEdit;
    LabelBThorFXInnerColor: TLabel;
    EditBThorFXInnerColor: TEdit;
    ButtonBThorFXInnerColor: TButton;
    LabelBThorFXOuterColor: TLabel;
    EditBThorFXOuterColor: TEdit;
    ButtonBThorFXOuterColor: TButton;
    LabelBThorFXCoreColor: TLabel;
    EditBThorFXCoreColor: TEdit;
    ButtonBThorFXCoreColor: TButton;
    CheckBoxBThorFXCore: TCheckBox;
    CheckBoxBThorFXGlow: TCheckBox;
    LabelBThorFXWildness: TLabel;
    EditBThorFXWildness: TEdit;
    CheckBoxBThorFXZWrite: TCheckBox;
    CheckBoxBThorFXZTest: TCheckBox;
    LabelBThorFXOnCalcPointState: TLabel;
    EditBThorFXOnCalcPointState: TEdit;
    LabelBThorFXCoreBlendingMode: TLabel;
    ComboBoxBThorFXCoreBlendingMode: TComboBox;
    LabelBThorFXGlowBlendingMode: TLabel;
    ComboBoxBThorFXGlowBlendingMode: TComboBox;
    LabelSrcPositionMode: TLabel;
    ComboBoxSrcPositionMode: TComboBox;
    GroupBoxBFountainFX: TGroupBox;
    CheckBoxBFountainFXActived: TCheckBox;
    LabelBFountainFXMaxParticles: TLabel;
    EditBFountainFXMaxParticles: TEdit;
    LabelBFountainFXAddPerTime: TLabel;
    EditBFountainFXAddPerTime: TEdit;
    LabelBFountainFXDelPerTime: TLabel;
    EditBFountainFXDelPerTime: TEdit;
    LabelBFountainFXVelocityMax: TLabel;
    EditBFountainFXVelocityMax: TEdit;
    LabelBFountainFXVelocityMin: TLabel;
    EditBFountainFXVelocityMin: TEdit;
    LabelBFountainFXAngleStartMax: TLabel;
    EditBFountainFXAngleStartMax: TEdit;
    LabelBFountainFXAngleStartMin: TLabel;
    EditBFountainFXAngleStartMin: TEdit;
    LabelBFountainFXFloor: TLabel;
    EditBFountainFXFloor: TEdit;
    LabelBFountainFXPositionDispersion: TLabel;
    EditBFountainFXPositionDispersion: TEdit;
    LabelBFountainFXPositionDispersionRange: TLabel;
    EditBFountainFXPositionDispersionRange: TEdit;
    LabelBFountainFXOffset: TLabel;
    EditBFountainFXOffset: TEdit;
    LabelBFountainFXScaleFactor: TLabel;
    EditBFountainFXScaleFactor: TEdit;
    LabelBFountainFXFountainSizeMin: TLabel;
    EditBFountainFXFountainSizeMin: TEdit;
    LabelBFountainFXFountainSizeMax: TLabel;
    EditBFountainFXFountainSizeMax: TEdit;
    LabelBFountainFXParticlesSizeMax: TLabel;
    EditBFountainFXParticlesSizeMax: TEdit;
    LabelBFountainFXParticlesSizeMin: TLabel;
    EditBFountainFXParticlesSizeMin: TEdit;
    LabelBFountainFXBoundingFactorMax: TLabel;
    EditBFountainFXBoundingFactorMax: TEdit;
    LabelBFountainFXBoundingFactorMin: TLabel;
    EditBFountainFXBoundingFactorMin: TEdit;
    LabelBFountainFXParticleMassMin: TLabel;
    EditBFountainFXParticleMassMin: TEdit;
    LabelBFountainFXParticleMassMax: TLabel;
    EditBFountainFXParticleMassMax: TEdit;
    LabelBFountainFXTimesFactorMin: TLabel;
    EditBFountainFXTimesFactorMin: TEdit;
    LabelBFountainFXTimesFactorMax: TLabel;
    EditBFountainFXTimesFactorMax: TEdit;
    LabelBFountainFXLifeFactorMin: TLabel;
    EditBFountainFXLifeFactorMin: TEdit;
    LabelBFountainFXLifeFactorMax: TLabel;
    EditBFountainFXLifeFactorMax: TEdit;
    CheckBoxBFountainFXBounding: TCheckBox;
    LabelBFountainFXColorStart: TLabel;
    EditBFountainFXColorStart: TEdit;
    LabelBFountainFXColorEnd: TLabel;
    EditBFountainFXColorEnd: TEdit;
    CheckBoxBFountainFXZWrite: TCheckBox;
    CheckBoxBFountainFXZTest: TCheckBox;
    LabelBFountainFXBlendingMode: TLabel;
    ComboBoxBFountainFXBlendingMode: TComboBox;
    LabelBFountainFXSpritesPerTexture: TLabel;
    ComboBoxBFountainFXSpritesPerTexture: TComboBox;
    LabelBFountainFXLibMaterialName: TLabel;
    EditBFountainFXLibMaterialName: TEdit;
    LabelBFountainFXGravity: TLabel;
    EditBFountainFXGravity: TEdit;
    LabelBFountainFXStartScale: TLabel;
    EditBFountainFXStartScale: TEdit;
    LabelBFountainFXStopScale: TLabel;
    EditBFountainFXStopScale: TEdit;
    LabelBFountainFXPowerScale: TLabel;
    EditBFountainFXPowerScale: TEdit;
    LabelBFountainFXPowerColor: TLabel;
    EditBFountainFXPowerColor: TEdit;
    ButtonBFountainFXPositionDispersionRange: TButton;
    ButtonBFountainFXOffset: TButton;
    ButtonBFountainFXScaleFactor: TButton;
    ButtonBFountainFXColorStart: TButton;
    ButtonBFountainFXColorEnd: TButton;
    GroupBoxBTrailFX: TGroupBox;
    LabelBTrailFXVertLimit: TLabel;
    EditBTrailFXVertLimit: TEdit;
    LabelBTrailFXTimeLimit: TLabel;
    EditBTrailFXTimeLimit: TEdit;
    LabelBTrailFXMinDistance: TLabel;
    EditBTrailFXMinDistance: TEdit;
    LabelBTrailFXAlpha: TLabel;
    EditBTrailFXAlpha: TEdit;
    CheckBoxBTrailFXAlphaFade: TCheckBox;
    LabelBTrailFXUVScale: TLabel;
    EditBTrailFXUVScale: TEdit;
    LabelBTrailFXMarkStyle: TLabel;
    ComboBoxBTrailFXMarkStyle: TComboBox;
    LabelBTrailFXMarkWidth: TLabel;
    EditBTrailFXMarkWidth: TEdit;
    CheckBoxBTrailFXEnabled: TCheckBox;
    CheckBoxBTrailFXZWrite: TCheckBox;
    CheckBoxBTrailFXZTest: TCheckBox;
    LabelBTrailFXLibMaterialName: TLabel;
    EditBTrailFXLibMaterialName: TEdit;
    LabelBTrailFXPosition: TLabel;
    EditBTrailFXPosition: TEdit;
    LabelBTrailFXDirection: TLabel;
    EditBTrailFXDirection: TEdit;
    LabelBTrailFXUp: TLabel;
    EditBTrailFXUp: TEdit;
    ButtonBTrailFXPosition: TButton;
    ButtonBTrailFXDirection: TButton;
    ButtonBTrailFXUp: TButton;
    GroupBoxBAtmosphereFX: TGroupBox;
    LabelBAtmosphereFXSlices: TLabel;
    EditBAtmosphereFXSlices: TEdit;
    LabelBAtmosphereFXOpacity: TLabel;
    EditBAtmosphereFXOpacity: TEdit;
    LabelBAtmosphereFXAtmosphereRadius: TLabel;
    EditBAtmosphereFXAtmosphereRadius: TEdit;
    LabelBAtmosphereFXPlanetRadius: TLabel;
    EditBAtmosphereFXPlanetRadius: TEdit;
    LabelBAtmosphereFXLowAtmColor: TLabel;
    EditBAtmosphereFXLowAtmColor: TEdit;
    LabelBAtmosphereFXHighAtmColor: TLabel;
    EditBAtmosphereFXHighAtmColor: TEdit;
    LabelBAtmosphereFXBlendingMode: TLabel;
    ComboBoxBAtmosphereFXBlendingMode: TComboBox;
    LabelBAtmosphereFXPosition: TLabel;
    EditBAtmosphereFXPosition: TEdit;
    CheckBoxBAtmosphereFXVisible: TCheckBox;
    ButtonBAtmosphereFXLowAtmColor: TButton;
    ButtonBAtmosphereFXHighAtmColor: TButton;
    ButtonBAtmosphereFXPosition: TButton;
    GroupBoxBSpriteFX: TGroupBox;
    LabelBSpriteFXWidth: TLabel;
    EditBSpriteFXWidth: TEdit;
    LabelBSpriteFXHeight: TLabel;
    EditBSpriteFXHeight: TEdit;
    LabelBSpriteFXRotation: TLabel;
    EditBSpriteFXRotation: TEdit;
    LabelBSpriteFXAlphaChannel: TLabel;
    EditBSpriteFXAlphaChannel: TEdit;
    CheckBoxBSpriteFXNoZWrite: TCheckBox;
    CheckBoxBSpriteFXNoZTest: TCheckBox;
    CheckBoxBSpriteFXMirrorU: TCheckBox;
    CheckBoxBSpriteFXMirrorV: TCheckBox;
    LabelBSpriteFXStartColor: TLabel;
    EditBSpriteFXStartColor: TEdit;
    LabelBSpriteFXLifeColor: TLabel;
    EditBSpriteFXLifeColor: TEdit;
    LabelBSpriteFXEndColor: TLabel;
    EditBSpriteFXEndColor: TEdit;
    CheckBoxBSpriteFXUseLifeColor: TCheckBox;
    LabelBSpriteFXLibMaterialName: TLabel;
    EditBSpriteFXLibMaterialName: TEdit;
    LabelBSpriteFXStartTime: TLabel;
    EditBSpriteFXStartTime: TEdit;
    LabelBSpriteFXLifeTime: TLabel;
    EditBSpriteFXLifeTime: TEdit;
    LabelBSpriteFXEndTime: TLabel;
    EditBSpriteFXEndTime: TEdit;
    LabelBSpriteFXOnEndTimeState: TLabel;
    EditBSpriteFXOnEndTimeState: TEdit;
    CheckBoxBSpriteFXOnEndTimeFree: TCheckBox;
    LabelBSpriteFXPosition: TLabel;
    EditBSpriteFXPosition: TEdit;
    LabelBSpriteFXScale: TLabel;
    EditBSpriteFXScale: TEdit;
    LabelBSpriteFXDirection: TLabel;
    EditBSpriteFXDirection: TEdit;
    LabelBSpriteFXUp: TLabel;
    EditBSpriteFXUp: TEdit;
    CheckBoxBSpriteFXVisible: TCheckBox;
    CheckBoxBSpriteFXTimeLoop: TCheckBox;
    ButtonBSpriteFXStartColor: TButton;
    ButtonBSpriteFXLifeColor: TButton;
    ButtonBSpriteFXEndColor: TButton;
    ButtonBSpriteFXPosition: TButton;
    ButtonBSpriteFXScale: TButton;
    ButtonBSpriteFXDirection: TButton;
    ButtonBSpriteFXUp: TButton;
    GroupBoxBAnimatedSpriteFX: TGroupBox;
    LabelBAnimatedSpriteFXAnimationsCurrentFrame: TLabel;
    EditBAnimatedSpriteFXAnimationsCurrentFrame: TEdit;
    LabelBAnimatedSpriteFXAnimationsStartFrame: TLabel;
    EditBAnimatedSpriteFXAnimationsStartFrame: TEdit;
    LabelBAnimatedSpriteFXAnimationsEndFrame: TLabel;
    EditBAnimatedSpriteFXAnimationsEndFrame: TEdit;
    LabelBAnimatedSpriteFXAnimationsFrameWidth: TLabel;
    EditBAnimatedSpriteFXAnimationsFrameWidth: TEdit;
    LabelBAnimatedSpriteFXAnimationsFrameHeight: TLabel;
    EditBAnimatedSpriteFXAnimationsFrameHeight: TEdit;
    LabelBAnimatedSpriteFXAnimationsLibMaterialName: TLabel;
    EditBAnimatedSpriteFXAnimationsLibMaterialName: TEdit;
    LabelBAnimatedSpriteFXAnimationsFramesOffsetX: TLabel;
    EditBAnimatedSpriteFXAnimationsFramesOffsetX: TEdit;
    LabelBAnimatedSpriteFXAnimationsFramesOffsetY: TLabel;
    EditBAnimatedSpriteFXAnimationsFramesOffsetY: TEdit;
    LabelBAnimatedSpriteFXAnimationsFramesWidth: TLabel;
    EditBAnimatedSpriteFXAnimationsFramesWidth: TEdit;
    LabelBAnimatedSpriteFXAnimationsFramesHeight: TLabel;
    EditBAnimatedSpriteFXAnimationsFramesHeight: TEdit;
    LabelBAnimatedSpriteFXAnimationsDimensions: TLabel;
    ComboBoxBAnimatedSpriteFXAnimationsDimensions: TComboBox;
    LabelBAnimatedSpriteFXAnimationsInterval: TLabel;
    EditBAnimatedSpriteFXAnimationsInterval: TEdit;
    LabelBAnimatedSpriteFXAnimationsFrameRate: TLabel;
    EditBAnimatedSpriteFXAnimationsFrameRate: TEdit;
    LabelBAnimatedSpriteFXAnimationsMarginsLeft: TLabel;
    EditBAnimatedSpriteFXAnimationsMarginsLeft: TEdit;
    LabelBAnimatedSpriteFXAnimationsMarginsTop: TLabel;
    EditBAnimatedSpriteFXAnimationsMarginsTop: TEdit;
    LabelBAnimatedSpriteFXAnimationsMarginsRight: TLabel;
    EditBAnimatedSpriteFXAnimationsMarginsRight: TEdit;
    LabelBAnimatedSpriteFXAnimationsMarginsBottom: TLabel;
    EditBAnimatedSpriteFXAnimationsMarginsBottom: TEdit;
    LabelBAnimatedSpriteFXAnimationsImageWidth: TLabel;
    EditBAnimatedSpriteFXAnimationsImageWidth: TEdit;
    LabelBAnimatedSpriteFXAnimationsImageHeight: TLabel;
    EditBAnimatedSpriteFXAnimationsImageHeight: TEdit;
    LabelBAnimatedSpriteFXInterval: TLabel;
    EditBAnimatedSpriteFXInterval: TEdit;
    LabelBAnimatedSpriteFXAnimationIndex: TLabel;
    EditBAnimatedSpriteFXAnimationIndex: TEdit;
    LabelBAnimatedSpriteFXAnimationMode: TLabel;
    ComboBoxBAnimatedSpriteFXAnimationMode: TComboBox;
    LabelBAnimatedSpriteFXPixelRatio: TLabel;
    EditBAnimatedSpriteFXPixelRatio: TEdit;
    LabelBAnimatedSpriteFXRotation: TLabel;
    EditBAnimatedSpriteFXRotation: TEdit;
    CheckBoxBAnimatedSpriteFXMirrorU: TCheckBox;
    CheckBoxBAnimatedSpriteFXMirrorV: TCheckBox;
    LabelBAnimatedSpriteFXFrameRate: TLabel;
    EditBAnimatedSpriteFXFrameRate: TEdit;
    LabelBAnimatedSpriteFXPosition: TLabel;
    EditBAnimatedSpriteFXPosition: TEdit;
    LabelBAnimatedSpriteFXScale: TLabel;
    EditBAnimatedSpriteFXScale: TEdit;
    LabelBAnimatedSpriteFXDirection: TLabel;
    EditBAnimatedSpriteFXDirection: TEdit;
    LabelBAnimatedSpriteFXUp: TLabel;
    EditBAnimatedSpriteFXUp: TEdit;
    CheckBoxBAnimatedSpriteFXVisible: TCheckBox;
    LabelBAnimatedSpriteFXOnFrameState: TLabel;
    EditBAnimatedSpriteFXOnFrameState: TEdit;
    LabelBAnimatedSpriteFXOnEndFrameState: TLabel;
    EditBAnimatedSpriteFXOnEndFrameState: TEdit;
    LabelBAnimatedSpriteFXOnStartFrameState: TLabel;
    EditBAnimatedSpriteFXOnStartFrameState: TEdit;
    CheckBoxBAnimatedSpriteFXNoZWrite: TCheckBox;
    CheckBoxBAnimatedSpriteFXNoZTest: TCheckBox;
    CheckBoxBAnimatedSpriteFXUseLifeColor: TCheckBox;
    LabelBAnimatedSpriteFXStartColor: TLabel;
    EditBAnimatedSpriteFXStartColor: TEdit;
    LabelBAnimatedSpriteFXStartTime: TLabel;
    EditBAnimatedSpriteFXStartTime: TEdit;
    LabelBAnimatedSpriteFXLifeColor: TLabel;
    EditBAnimatedSpriteFXLifeColor: TEdit;
    LabelBAnimatedSpriteFXLifeTime: TLabel;
    EditBAnimatedSpriteFXLifeTime: TEdit;
    LabelBAnimatedSpriteFXEndColor: TLabel;
    EditBAnimatedSpriteFXEndColor: TEdit;
    LabelBAnimatedSpriteFXEndTime: TLabel;
    EditBAnimatedSpriteFXEndTime: TEdit;
    LabelBAnimatedSpriteFXOnEndTimeState: TLabel;
    EditBAnimatedSpriteFXOnEndTimeState: TEdit;
    CheckBoxBAnimatedSpriteFXTimeLoop: TCheckBox;
    CheckBoxBAnimatedSpriteFXOnEndTimeFree: TCheckBox;
    BevelBAnimatedSpriteFXAnimations: TBevel;
    ListBoxBAnimatedSpriteFXAnimations: TListBox;
    ButtonBAnimatedSpriteFXAnimationsAdd: TButton;
    LabelBAnimatedSpriteFXAnimations: TLabel;
    ButtonBAnimatedSpriteFXAnimationsDelete: TButton;
    ListBoxBAnimatedSpriteFXAnimationsFrames: TListBox;
    LabelBAnimatedSpriteFXAnimationsFrames: TLabel;
    ButtonBAnimatedSpriteFXAnimationsFramesAdd: TButton;
    ButtonBAnimatedSpriteFXAnimationsFramesDelete: TButton;
    BevelBAnimatedSpriteFXAnimationsFrames: TBevel;
    ButtonBAnimatedSpriteFXPosition: TButton;
    ButtonBAnimatedSpriteFXScale: TButton;
    ButtonBAnimatedSpriteFXDirection: TButton;
    ButtonBAnimatedSpriteFXUp: TButton;
    ButtonBAnimatedSpriteFXStartColor: TButton;
    ButtonBAnimatedSpriteFXLifeColor: TButton;
    ButtonBAnimatedSpriteFXEndColor: TButton;
    ComboBoxAbstractEffects: TComboBox;
    ButtonCreateAbstractEffect: TButton;
    LabelBThorFXCoreSize: TLabel;
    EditBThorFXCoreSize: TEdit;
    LabelBFountainFXDirection: TLabel;
    EditBFountainFXDirection: TEdit;
    ButtonBFountainFXDirection: TButton;
    LabelBFountainFXUp: TLabel;
    EditBFountainFXUp: TEdit;
    ButtonBFountainFXUp: TButton;
    LabelBSpriteFXStartPower: TLabel;
    EditBSpriteFXStartPower: TEdit;
    LabelBSpriteFXEndPower: TLabel;
    EditBSpriteFXEndPower: TEdit;
    LabelBSpriteFXTurn: TLabel;
    EditBSpriteFXTurn: TEdit;
    LabelBSpriteFXStartScale: TLabel;
    EditBSpriteFXStartScale: TEdit;
    LabelBSpriteFXEndScale: TLabel;
    EditBSpriteFXEndScale: TEdit;
    LabelBSpriteFXStartRotation: TLabel;
    EditBSpriteFXStartRotation: TEdit;
    LabelBSpriteFXEndRotation: TLabel;
    EditBSpriteFXEndRotation: TEdit;
    LabelBSpriteFXSleepTime: TLabel;
    EditBSpriteFXSleepTime: TEdit;
    LabelBSpriteFXBirthTime: TLabel;
    EditBSpriteFXBirthTime: TEdit;
    CheckBoxBSpriteFXLerpScale: TCheckBox;
    CheckBoxBSpriteFXLerpRotation: TCheckBox;
    LabelBAnimatedSpriteFXStartPower: TLabel;
    EditBAnimatedSpriteFXStartPower: TEdit;
    LabelBAnimatedSpriteFXEndPower: TLabel;
    EditBAnimatedSpriteFXEndPower: TEdit;
    LabelBAnimatedSpriteFXTurn: TLabel;
    EditBAnimatedSpriteFXTurn: TEdit;
    LabelBAnimatedSpriteFXStartScale: TLabel;
    EditBAnimatedSpriteFXStartScale: TEdit;
    LabelBAnimatedSpriteFXEndScale: TLabel;
    EditBAnimatedSpriteFXEndScale: TEdit;
    LabelBAnimatedSpriteFXStartRotation: TLabel;
    EditBAnimatedSpriteFXStartRotation: TEdit;
    LabelBAnimatedSpriteFXEndRotation: TLabel;
    EditBAnimatedSpriteFXEndRotation: TEdit;
    LabelBAnimatedSpriteFXSleepTime: TLabel;
    EditBAnimatedSpriteFXSleepTime: TEdit;
    LabelBAnimatedSpriteFXBirthTime: TLabel;
    EditBAnimatedSpriteFXBirthTime: TEdit;
    CheckBoxBAnimatedSpriteFXLerpScale: TCheckBox;
    CheckBoxBAnimatedSpriteFXLerpRotation: TCheckBox;
    CheckBoxBSpriteFXLerpPosition: TCheckBox;
    EditBSpriteFXStartPosition: TEdit;
    ButtonBSpriteFXStartPosition: TButton;
    EditBSpriteFXEndPosition: TEdit;
    ButtonBSpriteFXEndPosition: TButton;
    CheckBoxBAnimatedSpriteFXLerpPosition: TCheckBox;
    EditBAnimatedSpriteFXStartPosition: TEdit;
    ButtonBAnimatedSpriteFXStartPosition: TButton;
    EditBAnimatedSpriteFXEndPosition: TEdit;
    ButtonBAnimatedSpriteFXEndPosition: TButton;
    CheckBoxBSpriteFXLerpAround: TCheckBox;
    CheckBoxBSpriteFXTimeLoopBackward: TCheckBox;
    CheckBoxBSpriteFXTimeBounceBackward: TCheckBox;
    CheckBoxBAnimatedSpriteFXLerpAround: TCheckBox;
    CheckBoxBAnimatedSpriteFXTimeLoopBackward: TCheckBox;
    CheckBoxBAnimatedSpriteFXTimeBounceBackward: TCheckBox;
    LabelBSpriteFXTexScale: TLabel;
    EditBSpriteFXTexScale: TEdit;
    ButtonBSpriteFXTexScale: TButton;
    LabelBSpriteFXTexScroll: TLabel;
    EditBSpriteFXTexScroll: TEdit;
    ButtonBSpriteFXTexScroll: TButton;
    LabelBSpriteFXTexOffset: TLabel;
    EditBSpriteFXTexOffset: TEdit;
    ButtonBSpriteFXTexOffset: TButton;
    LabelBSpriteFXTurnTime: TLabel;
    EditBSpriteFXTurnTime: TEdit;
    LabelBSpriteFXScrollTime: TLabel;
    EditBSpriteFXScrollTime: TEdit;
    LabelBAnimatedSpriteFXTurnTime: TLabel;
    EditBAnimatedSpriteFXTurnTime: TEdit;
    LabelBSpriteFXAlphaStartFactor: TLabel;
    EditBSpriteFXAlphaStartFactor: TEdit;
    LabelBSpriteFXAlphaEndFactor: TLabel;
    EditBSpriteFXAlphaEndFactor: TEdit;
    LabelBSpriteFXAlphaTime: TLabel;
    EditBSpriteFXAlphaTime: TEdit;
    LabelBSpriteFXAlphaDelta: TLabel;
    EditBSpriteFXAlphaDelta: TEdit;
    LabelBSpriteFXAlphaPower: TLabel;
    EditBSpriteFXAlphaPower: TEdit;
    CheckBoxBSpriteFXEnabled: TCheckBox;
    LabelBAnimatedSpriteFXAlphaStartFactor: TLabel;
    EditBAnimatedSpriteFXAlphaStartFactor: TEdit;
    CheckBoxBSpriteFXAlphaReset: TCheckBox;
    CheckBoxBSpriteFXAlphaDisabled: TCheckBox;
    CheckBoxBSpriteFXAlphaInvisible: TCheckBox;
    LabelBAnimatedSpriteFXAlphaEndFactor: TLabel;
    EditBAnimatedSpriteFXAlphaEndFactor: TEdit;
    LabelBAnimatedSpriteFXAlphaTime: TLabel;
    EditBAnimatedSpriteFXAlphaTime: TEdit;
    LabelBAnimatedSpriteFXAlphaDelta: TLabel;
    EditBAnimatedSpriteFXAlphaDelta: TEdit;
    LabelBAnimatedSpriteFXAlphaPower: TLabel;
    EditBAnimatedSpriteFXAlphaPower: TEdit;
    CheckBoxBAnimatedSpriteFXEnabled: TCheckBox;
    CheckBoxBAnimatedSpriteFXAlphaReset: TCheckBox;
    CheckBoxBAnimatedSpriteFXAlphaDisabled: TCheckBox;
    CheckBoxBAnimatedSpriteFXAlphaInvisible: TCheckBox;
    CheckBoxBTrailFXUVRepeat: TCheckBox;
    CheckBoxBAnimatedSpriteFXAxisAligned: TCheckBox;
    LabelBAnimatedSpriteFXAxisAlignedX: TLabel;
    EditBAnimatedSpriteFXAxisAlignedX: TEdit;
    LabelBAnimatedSpriteFXAxisAlignedY: TLabel;
    EditBAnimatedSpriteFXAxisAlignedY: TEdit;
    CheckBoxBAnimatedSpriteFXAxisAlignedToCamera: TCheckBox;
    LabelBAnimatedSpriteFXAxisAlignedToCamDir: TLabel;
    EditBAnimatedSpriteFXAxisAlignedToCamDir: TEdit;
    LabelBAnimatedSpriteFXAxisAlignedToCamRot: TLabel;
    EditBAnimatedSpriteFXAxisAlignedToCamRot: TEdit;
    ButtonBAnimatedSpriteFXAxisAlignedToCamRot: TButton;
    ButtonReload: TButton;
    procedure ListBoxPFXSourceLibraryClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure ButtonAddPFXLibSourceClick(Sender: TObject);
    procedure ButtonRemovePFXLibSourceClick(Sender: TObject);
    procedure ButtonOpenClick(Sender: TObject);
    procedure ButtonSaveAsClick(Sender: TObject);
    procedure EditLibSourceIDChange(Sender: TObject);
    procedure EditLibSourceNameChange(Sender: TObject);
    procedure ButtonSrcInitialVelocityClick(Sender: TObject);
    procedure EditSrcVelocityDispersionChange(Sender: TObject);
    procedure ButtonSrcInitialPositionClick(Sender: TObject);
    procedure EditSrcPositionDispersionChange(Sender: TObject);
    procedure ButtonSrcPositionDispersionRangeClick(Sender: TObject);
    procedure EditSrcParticleIntervalChange(Sender: TObject);
    procedure ComboBoxSrcVelocityModeChange(Sender: TObject);
    procedure ComboBoxSrcDispersionModeChange(Sender: TObject);
    procedure EditSrcRotationDispersionChange(Sender: TObject);
    procedure CheckBoxSrcEnabledClick(Sender: TObject);
    procedure CheckBoxSrcDisabledIfOwnerInvisibleClick(Sender: TObject);
    procedure EditSrcEffectScaleChange(Sender: TObject);
    procedure EditSrcLifeTimeChange(Sender: TObject);
    procedure EditSrcMinExpInitSpeedChange(Sender: TObject);
    procedure EditSrcExpNumbParticlesChange(Sender: TObject);
    procedure EditSrcMaxExpInitSpeedChange(Sender: TObject);
    procedure ComboBoxSrcProgressModeChange(Sender: TObject);
    procedure EditSrcSleepTimeChange(Sender: TObject);
    procedure ButtonLibManagerClick(Sender: TObject);
    procedure ButtonCreateEffectClick(Sender: TObject);
    procedure ButtonAssignToEffectClick(Sender: TObject);
    procedure ListBoxEffectsClick(Sender: TObject);
    procedure ButtonDeleteEffectClick(Sender: TObject);
    procedure ButtonAssignToSourceClick(Sender: TObject);
    procedure ButtonSingleParserClick(Sender: TObject);
    procedure ButtonFullParserClick(Sender: TObject);
    procedure ButtonBThorFXTargetClick(Sender: TObject);
    procedure ButtonBThorFXOffsetClick(Sender: TObject);
    procedure EditBThorFXGlowSizeChange(Sender: TObject);
    procedure EditBThorFXVibrateChange(Sender: TObject);
    procedure ButtonBThorFXInnerColorClick(Sender: TObject);
    procedure ButtonBThorFXOuterColorClick(Sender: TObject);
    procedure ButtonBThorFXCoreColorClick(Sender: TObject);
    procedure CheckBoxBThorFXGlowClick(Sender: TObject);
    procedure CheckBoxBThorFXCoreClick(Sender: TObject);
    procedure EditBThorFXWildnessChange(Sender: TObject);
    procedure CheckBoxBThorFXZWriteClick(Sender: TObject);
    procedure CheckBoxBThorFXZTestClick(Sender: TObject);
    procedure EditBThorFXOnCalcPointStateChange(Sender: TObject);
    procedure ComboBoxBThorFXCoreBlendingModeChange(Sender: TObject);
    procedure ComboBoxBThorFXGlowBlendingModeChange(Sender: TObject);
    procedure ComboBoxLibManagerChange(Sender: TObject);
    procedure ComboBoxSrcPositionModeChange(Sender: TObject);
    procedure CheckBoxBFountainFXZTestClick(Sender: TObject);
    procedure CheckBoxBFountainFXActivedClick(Sender: TObject);
    procedure CheckBoxBFountainFXBoundingClick(Sender: TObject);
    procedure CheckBoxBFountainFXZWriteClick(Sender: TObject);
    procedure EditBFountainFXMaxParticlesChange(Sender: TObject);
    procedure EditBFountainFXAddPerTimeChange(Sender: TObject);
    procedure EditBFountainFXDelPerTimeChange(Sender: TObject);
    procedure EditBFountainFXVelocityMaxChange(Sender: TObject);
    procedure EditBFountainFXVelocityMinChange(Sender: TObject);
    procedure EditBFountainFXAngleStartMaxChange(Sender: TObject);
    procedure EditBFountainFXAngleStartMinChange(Sender: TObject);
    procedure EditBFountainFXFloorChange(Sender: TObject);
    procedure EditBFountainFXPositionDispersionChange(Sender: TObject);
    procedure EditBFountainFXFountainSizeMinChange(Sender: TObject);
    procedure EditBFountainFXFountainSizeMaxChange(Sender: TObject);
    procedure EditBFountainFXParticlesSizeMaxChange(Sender: TObject);
    procedure EditBFountainFXParticlesSizeMinChange(Sender: TObject);
    procedure EditBFountainFXBoundingFactorMaxChange(Sender: TObject);
    procedure EditBFountainFXBoundingFactorMinChange(Sender: TObject);
    procedure EditBFountainFXParticleMassMinChange(Sender: TObject);
    procedure EditBFountainFXParticleMassMaxChange(Sender: TObject);
    procedure EditBFountainFXTimesFactorMinChange(Sender: TObject);
    procedure EditBFountainFXTimesFactorMaxChange(Sender: TObject);
    procedure EditBFountainFXLifeFactorMinChange(Sender: TObject);
    procedure EditBFountainFXLifeFactorMaxChange(Sender: TObject);
    procedure ButtonBFountainFXPositionDispersionRangeClick(Sender: TObject);
    procedure ButtonBFountainFXScaleFactorClick(Sender: TObject);
    procedure ButtonBFountainFXColorStartClick(Sender: TObject);
    procedure ButtonBFountainFXColorEndClick(Sender: TObject);
    procedure EditBFountainFXPowerScaleChange(Sender: TObject);
    procedure EditBFountainFXStopScaleChange(Sender: TObject);
    procedure ButtonBFountainFXOffsetClick(Sender: TObject);
    procedure ComboBoxBFountainFXBlendingModeChange(Sender: TObject);
    procedure ComboBoxBFountainFXSpritesPerTextureChange(Sender: TObject);
    procedure EditBFountainFXLibMaterialNameChange(Sender: TObject);
    procedure EditBFountainFXGravityChange(Sender: TObject);
    procedure EditBFountainFXStartScaleChange(Sender: TObject);
    procedure EditBFountainFXPowerColorChange(Sender: TObject);
    procedure EditBTrailFXVertLimitChange(Sender: TObject);
    procedure EditBTrailFXTimeLimitChange(Sender: TObject);
    procedure EditBTrailFXMinDistanceChange(Sender: TObject);
    procedure EditBTrailFXAlphaChange(Sender: TObject);
    procedure CheckBoxBTrailFXAlphaFadeClick(Sender: TObject);
    procedure EditBTrailFXUVScaleChange(Sender: TObject);
    procedure ComboBoxBTrailFXMarkStyleChange(Sender: TObject);
    procedure EditBTrailFXMarkWidthChange(Sender: TObject);
    procedure CheckBoxBTrailFXEnabledClick(Sender: TObject);
    procedure CheckBoxBTrailFXZWriteClick(Sender: TObject);
    procedure CheckBoxBTrailFXZTestClick(Sender: TObject);
    procedure EditBTrailFXLibMaterialNameChange(Sender: TObject);
    procedure ButtonBTrailFXPositionClick(Sender: TObject);
    procedure ButtonBTrailFXDirectionClick(Sender: TObject);
    procedure ButtonBTrailFXUpClick(Sender: TObject);
    procedure EditBAtmosphereFXSlicesChange(Sender: TObject);
    procedure EditBAtmosphereFXOpacityChange(Sender: TObject);
    procedure EditBAtmosphereFXAtmosphereRadiusChange(Sender: TObject);
    procedure EditBAtmosphereFXPlanetRadiusChange(Sender: TObject);
    procedure ButtonBAtmosphereFXLowAtmColorClick(Sender: TObject);
    procedure ButtonBAtmosphereFXHighAtmColorClick(Sender: TObject);
    procedure ComboBoxBAtmosphereFXBlendingModeChange(Sender: TObject);
    procedure ButtonBAtmosphereFXPositionClick(Sender: TObject);
    procedure CheckBoxBAtmosphereFXVisibleClick(Sender: TObject);
    procedure EditBSpriteFXWidthChange(Sender: TObject);
    procedure EditBSpriteFXHeightChange(Sender: TObject);
    procedure EditBSpriteFXRotationChange(Sender: TObject);
    procedure EditBSpriteFXAlphaChannelChange(Sender: TObject);
    procedure CheckBoxBSpriteFXNoZWriteClick(Sender: TObject);
    procedure CheckBoxBSpriteFXNoZTestClick(Sender: TObject);
    procedure CheckBoxBSpriteFXMirrorUClick(Sender: TObject);
    procedure CheckBoxBSpriteFXMirrorVClick(Sender: TObject);
    procedure CheckBoxBSpriteFXTimeLoopClick(Sender: TObject);
    procedure CheckBoxBSpriteFXOnEndTimeFreeClick(Sender: TObject);
    procedure CheckBoxBSpriteFXUseLifeColorClick(Sender: TObject);
    procedure CheckBoxBSpriteFXVisibleClick(Sender: TObject);
    procedure ButtonBSpriteFXStartColorClick(Sender: TObject);
    procedure ButtonBSpriteFXLifeColorClick(Sender: TObject);
    procedure ButtonBSpriteFXEndColorClick(Sender: TObject);
    procedure ButtonBSpriteFXPositionClick(Sender: TObject);
    procedure ButtonBSpriteFXScaleClick(Sender: TObject);
    procedure ButtonBSpriteFXDirectionClick(Sender: TObject);
    procedure ButtonBSpriteFXUpClick(Sender: TObject);
    procedure EditBSpriteFXLibMaterialNameChange(Sender: TObject);
    procedure EditBSpriteFXStartTimeChange(Sender: TObject);
    procedure EditBSpriteFXLifeTimeChange(Sender: TObject);
    procedure EditBSpriteFXEndTimeChange(Sender: TObject);
    procedure EditBSpriteFXOnEndTimeStateChange(Sender: TObject);
    procedure ListBoxBAnimatedSpriteFXAnimationsClick(Sender: TObject);
    procedure ButtonBAnimatedSpriteFXAnimationsAddClick(Sender: TObject);
    procedure ButtonBAnimatedSpriteFXAnimationsDeleteClick(Sender: TObject);
    procedure ListBoxBAnimatedSpriteFXAnimationsFramesClick(Sender: TObject);
    procedure ButtonBAnimatedSpriteFXAnimationsFramesAddClick(Sender: TObject);
    procedure ButtonBAnimatedSpriteFXAnimationsFramesDeleteClick(Sender: TObject);
    procedure EditBAnimatedSpriteFXAnimationsCurrentFrameChange(Sender: TObject);
    procedure EditBAnimatedSpriteFXAnimationsStartFrameChange(Sender: TObject);
    procedure EditBAnimatedSpriteFXAnimationsEndFrameChange(Sender: TObject);
    procedure EditBAnimatedSpriteFXAnimationsFrameWidthChange(Sender: TObject);
    procedure EditBAnimatedSpriteFXAnimationsFrameHeightChange(Sender: TObject);
    procedure EditBAnimatedSpriteFXAnimationsLibMaterialNameChange(Sender: TObject);
    procedure ComboBoxBAnimatedSpriteFXAnimationsDimensionsChange(Sender: TObject);
    procedure EditBAnimatedSpriteFXAnimationsIntervalChange(Sender: TObject);
    procedure EditBAnimatedSpriteFXAnimationsFrameRateChange(Sender: TObject);
    procedure EditBAnimatedSpriteFXAnimationsFramesOffsetXChange(Sender: TObject);
    procedure EditBAnimatedSpriteFXAnimationsFramesOffsetYChange(Sender: TObject);
    procedure EditBAnimatedSpriteFXAnimationsFramesWidthChange(Sender: TObject);
    procedure EditBAnimatedSpriteFXAnimationsFramesHeightChange(Sender: TObject);
    procedure EditBAnimatedSpriteFXAnimationsMarginsLeftChange(Sender: TObject);
    procedure EditBAnimatedSpriteFXAnimationsMarginsTopChange(Sender: TObject);
    procedure EditBAnimatedSpriteFXAnimationsMarginsRightChange(Sender: TObject);
    procedure EditBAnimatedSpriteFXAnimationsMarginsBottomChange(Sender: TObject);
    procedure EditBAnimatedSpriteFXAnimationsImageWidthChange(Sender: TObject);
    procedure EditBAnimatedSpriteFXAnimationsImageHeightChange(Sender: TObject);
    procedure EditBAnimatedSpriteFXIntervalChange(Sender: TObject);
    procedure EditBAnimatedSpriteFXAnimationIndexChange(Sender: TObject);
    procedure ComboBoxBAnimatedSpriteFXAnimationModeChange(Sender: TObject);
    procedure EditBAnimatedSpriteFXPixelRatioChange(Sender: TObject);
    procedure EditBAnimatedSpriteFXRotationChange(Sender: TObject);
    procedure EditBAnimatedSpriteFXFrameRateChange(Sender: TObject);
    procedure ButtonBAnimatedSpriteFXPositionClick(Sender: TObject);
    procedure ButtonBAnimatedSpriteFXScaleClick(Sender: TObject);
    procedure ButtonBAnimatedSpriteFXDirectionClick(Sender: TObject);
    procedure ButtonBAnimatedSpriteFXUpClick(Sender: TObject);
    procedure EditBAnimatedSpriteFXOnFrameStateChange(Sender: TObject);
    procedure EditBAnimatedSpriteFXOnEndFrameStateChange(Sender: TObject);
    procedure EditBAnimatedSpriteFXOnStartFrameStateChange(Sender: TObject);
    procedure ButtonBAnimatedSpriteFXStartColorClick(Sender: TObject);
    procedure CheckBoxBAnimatedSpriteFXNoZWriteClick(Sender: TObject);
    procedure CheckBoxBAnimatedSpriteFXNoZTestClick(Sender: TObject);
    procedure CheckBoxBAnimatedSpriteFXUseLifeColorClick(Sender: TObject);
    procedure CheckBoxBAnimatedSpriteFXMirrorUClick(Sender: TObject);
    procedure CheckBoxBAnimatedSpriteFXMirrorVClick(Sender: TObject);
    procedure CheckBoxBAnimatedSpriteFXVisibleClick(Sender: TObject);
    procedure CheckBoxBAnimatedSpriteFXTimeLoopClick(Sender: TObject);
    procedure CheckBoxBAnimatedSpriteFXOnEndTimeFreeClick(Sender: TObject);
    procedure EditBAnimatedSpriteFXStartTimeChange(Sender: TObject);
    procedure ButtonBAnimatedSpriteFXLifeColorClick(Sender: TObject);
    procedure EditBAnimatedSpriteFXLifeTimeChange(Sender: TObject);
    procedure ButtonBAnimatedSpriteFXEndColorClick(Sender: TObject);
    procedure EditBAnimatedSpriteFXEndTimeChange(Sender: TObject);
    procedure EditBAnimatedSpriteFXOnEndTimeStateChange(Sender: TObject);
    procedure ButtonCreateAbstractEffectClick(Sender: TObject);
    procedure EditBThorFXCoreSizeChange(Sender: TObject);
    procedure ButtonBFountainFXDirectionClick(Sender: TObject);
    procedure ButtonBFountainFXUpClick(Sender: TObject);
    procedure EditBSpriteFXStartPowerChange(Sender: TObject);
    procedure EditBSpriteFXEndPowerChange(Sender: TObject);
    procedure EditBSpriteFXTurnChange(Sender: TObject);
    procedure EditBSpriteFXStartScaleChange(Sender: TObject);
    procedure EditBSpriteFXStartRotationChange(Sender: TObject);
    procedure EditBSpriteFXEndRotationChange(Sender: TObject);
    procedure EditBSpriteFXSleepTimeChange(Sender: TObject);
    procedure EditBSpriteFXEndScaleChange(Sender: TObject);
    procedure EditBSpriteFXBirthTimeChange(Sender: TObject);
    procedure CheckBoxBSpriteFXLerpScaleClick(Sender: TObject);
    procedure CheckBoxBSpriteFXLerpRotationClick(Sender: TObject);
    procedure EditBAnimatedSpriteFXStartPowerChange(Sender: TObject);
    procedure EditBAnimatedSpriteFXEndPowerChange(Sender: TObject);
    procedure EditBAnimatedSpriteFXTurnChange(Sender: TObject);
    procedure EditBAnimatedSpriteFXStartScaleChange(Sender: TObject);
    procedure EditBAnimatedSpriteFXStartRotationChange(Sender: TObject);
    procedure EditBAnimatedSpriteFXEndRotationChange(Sender: TObject);
    procedure EditBAnimatedSpriteFXSleepTimeChange(Sender: TObject);
    procedure EditBAnimatedSpriteFXEndScaleChange(Sender: TObject);
    procedure EditBAnimatedSpriteFXBirthTimeChange(Sender: TObject);
    procedure CheckBoxBAnimatedSpriteFXLerpScaleClick(Sender: TObject);
    procedure CheckBoxBAnimatedSpriteFXLerpRotationClick(Sender: TObject);
    procedure CheckBoxBSpriteFXLerpPositionClick(Sender: TObject);
    procedure ButtonBSpriteFXStartPositionClick(Sender: TObject);
    procedure ButtonBSpriteFXEndPositionClick(Sender: TObject);
    procedure CheckBoxBAnimatedSpriteFXLerpPositionClick(Sender: TObject);
    procedure ButtonBAnimatedSpriteFXStartPositionClick(Sender: TObject);
    procedure ButtonBAnimatedSpriteFXEndPositionClick(Sender: TObject);
    procedure CheckBoxBSpriteFXLerpAroundClick(Sender: TObject);
    procedure CheckBoxBSpriteFXTimeLoopBackwardClick(Sender: TObject);
    procedure CheckBoxBSpriteFXTimeBounceBackwardClick(Sender: TObject);
    procedure CheckBoxBAnimatedSpriteFXLerpAroundClick(Sender: TObject);
    procedure CheckBoxBAnimatedSpriteFXTimeLoopBackwardClick(Sender: TObject);
    procedure CheckBoxBAnimatedSpriteFXTimeBounceBackwardClick(Sender: TObject);
    procedure ButtonBSpriteFXTexScaleClick(Sender: TObject);
    procedure ButtonBSpriteFXTexScrollClick(Sender: TObject);
    procedure ButtonBSpriteFXTexOffsetClick(Sender: TObject);
    procedure EditBSpriteFXTurnTimeChange(Sender: TObject);
    procedure EditBSpriteFXScrollTimeChange(Sender: TObject);
    procedure EditBAnimatedSpriteFXTurnTimeChange(Sender: TObject);
    procedure EditBSpriteFXAlphaStartFactorChange(Sender: TObject);
    procedure EditBSpriteFXAlphaEndFactorChange(Sender: TObject);
    procedure EditBSpriteFXAlphaTimeChange(Sender: TObject);
    procedure EditBSpriteFXAlphaDeltaChange(Sender: TObject);
    procedure EditBSpriteFXAlphaPowerChange(Sender: TObject);
    procedure CheckBoxBSpriteFXAlphaResetClick(Sender: TObject);
    procedure CheckBoxBSpriteFXAlphaDisabledClick(Sender: TObject);
    procedure CheckBoxBSpriteFXAlphaInvisibleClick(Sender: TObject);
    procedure CheckBoxBSpriteFXEnabledClick(Sender: TObject);
    procedure EditBAnimatedSpriteFXAlphaStartFactorChange(Sender: TObject);
    procedure EditBAnimatedSpriteFXAlphaEndFactorChange(Sender: TObject);
    procedure EditBAnimatedSpriteFXAlphaTimeChange(Sender: TObject);
    procedure EditBAnimatedSpriteFXAlphaDeltaChange(Sender: TObject);
    procedure EditBAnimatedSpriteFXAlphaPowerChange(Sender: TObject);
    procedure CheckBoxBAnimatedSpriteFXAlphaResetClick(Sender: TObject);
    procedure CheckBoxBAnimatedSpriteFXAlphaInvisibleClick(Sender: TObject);
    procedure CheckBoxBAnimatedSpriteFXAlphaDisabledClick(Sender: TObject);
    procedure CheckBoxBAnimatedSpriteFXEnabledClick(Sender: TObject);
    procedure CheckBoxBTrailFXUVRepeatClick(Sender: TObject);
    procedure CheckBoxBAnimatedSpriteFXAxisAlignedClick(Sender: TObject);
    procedure CheckBoxBAnimatedSpriteFXAxisAlignedToCameraClick(Sender: TObject);
    procedure EditBAnimatedSpriteFXAxisAlignedXChange(Sender: TObject);
    procedure EditBAnimatedSpriteFXAxisAlignedYChange(Sender: TObject);
    procedure EditBAnimatedSpriteFXAxisAlignedToCamDirChange(Sender: TObject);
    procedure ButtonBAnimatedSpriteFXAxisAlignedToCamRotClick(Sender: TObject);
    procedure ButtonReloadClick(Sender: TObject);
  private
    FActiveListBox: TListBox;
    FPFXSourceLibrary: TXPFXSourceLibrary;
    FObjectEffects: TOSWObjectEffects;
    procedure SetPFXSourceLibrary(Value: TXPFXSourceLibrary);
    procedure SetObjectEffects(Value: TOSWObjectEffects);
    function GetGameObjectEffects: TXGameObject;
    function GetSelectedPFXLibSource: TXPFXLibSource;
    procedure SetSelectedPFXLibSource(Value: TXPFXLibSource);
    function GetAbstractObjectEffect: TOSWObjectEffect;
    function GetSelectedObjectEffect: TOSWObjectEffect;
    procedure SetSelectedObjectEffect(Value: TOSWObjectEffect);
    function GetSpriteAnimation: TSpriteAnimation;
    procedure SetSpriteAnimation(Value: TSpriteAnimation);
    function GetSpriteAnimFrame: TSpriteAnimFrame;
    procedure SetSpriteAnimFrame(Value: TSpriteAnimFrame);
    procedure ResetPFXSourceLibrary;
    procedure FillPFXSourceLibrary;
    procedure EnablePFXSourceLibrary;
    procedure DisablePFXSourceLibrary;
    procedure ResetGroupBoxPFXLibSource;
    procedure FillGroupBoxPFXLibSource;
    procedure EnableGroupBoxPFXLibSource;
    procedure DisableGroupBoxPFXLibSource;
    procedure ResetObjectEffects;
    procedure FillObjectEffects;
    procedure EnableObjectEffects;
    procedure DisableObjectEffects;
    function IsSelectedPFXLibSource: Boolean;
    function IsSelectedObjectEffect: Boolean;
    function IsObjectEffectPerlin: Boolean;
    function IsObjectEffectFire: Boolean;
    function IsObjectEffectTracer: Boolean;
    function IsObjectEffectThor: Boolean;
    function IsObjectEffectFountain: Boolean;
    function IsObjectEffectTrail: Boolean;
    function IsObjectEffectAtmosphere: Boolean;
    function IsObjectEffectSprite: Boolean;
    function IsObjectEffectAnimatedSprite: Boolean;
    function GetObjectEffect: TOSWObjectEffect;
    procedure DoSingleParser(Sender: TObject);
    procedure DoFullParser(Sender: TObject);
  published
    property PFXSourceLibrary: TXPFXSourceLibrary read FPFXSourceLibrary write SetPFXSourceLibrary;
    property ObjectEffects: TOSWObjectEffects read FObjectEffects write SetObjectEffects;
    property GameObjectEffects: TXGameObject read GetGameObjectEffects;
    property SelectedPFXLibSource: TXPFXLibSource read GetSelectedPFXLibSource write SetSelectedPFXLibSource;
    property AbstractObjectEffect: TOSWObjectEffect read GetAbstractObjectEffect;
    property SelectedObjectEffect: TOSWObjectEffect read GetSelectedObjectEffect write SetSelectedObjectEffect;
    property SpriteAnimation: TSpriteAnimation read GetSpriteAnimation write SetSpriteAnimation;
    property SpriteAnimFrame: TSpriteAnimFrame read GetSpriteAnimFrame write SetSpriteAnimFrame;
    property ObjectEffect: TOSWObjectEffect read GetObjectEffect;
  end;

function FormPFXSourceEditor: TFormPFXSourceEditor;
procedure ReleaseFormPFXSourceEditor;

implementation

procedure TFormPFXSourceEditor.ListBoxPFXSourceLibraryClick(Sender: TObject); {@0069DABC}
begin
end;

procedure TFormPFXSourceEditor.FormCreate(Sender: TObject); {@0069DCC8}
begin
end;

procedure TFormPFXSourceEditor.ButtonAddPFXLibSourceClick(Sender: TObject); {@0069DCF4}
begin
end;

procedure TFormPFXSourceEditor.ButtonRemovePFXLibSourceClick(Sender: TObject); {@0069DDF0}
begin
end;

procedure TFormPFXSourceEditor.ButtonOpenClick(Sender: TObject); {@0069DE34}
begin
end;

procedure TFormPFXSourceEditor.ButtonSaveAsClick(Sender: TObject); {@0069DEAC}
begin
end;

procedure TFormPFXSourceEditor.EditLibSourceIDChange(Sender: TObject); {@0069DF18}
begin
end;

procedure TFormPFXSourceEditor.EditLibSourceNameChange(Sender: TObject); {@0069DF8C}
begin
end;

procedure TFormPFXSourceEditor.ButtonSrcInitialVelocityClick(Sender: TObject); {@0069E074}
begin
end;

procedure TFormPFXSourceEditor.EditSrcVelocityDispersionChange(Sender: TObject); {@0069E154}
begin
end;

procedure TFormPFXSourceEditor.ButtonSrcInitialPositionClick(Sender: TObject); {@0069E1CC}
begin
end;

procedure TFormPFXSourceEditor.EditSrcPositionDispersionChange(Sender: TObject); {@0069E2AC}
begin
end;

procedure TFormPFXSourceEditor.ButtonSrcPositionDispersionRangeClick(Sender: TObject); {@0069E324}
begin
end;

procedure TFormPFXSourceEditor.EditSrcParticleIntervalChange(Sender: TObject); {@0069E404}
begin
end;

procedure TFormPFXSourceEditor.ComboBoxSrcVelocityModeChange(Sender: TObject); {@0069E480}
begin
end;

procedure TFormPFXSourceEditor.ComboBoxSrcDispersionModeChange(Sender: TObject); {@0069E4AC}
begin
end;

procedure TFormPFXSourceEditor.EditSrcRotationDispersionChange(Sender: TObject); {@0069E4D8}
begin
end;

procedure TFormPFXSourceEditor.CheckBoxSrcEnabledClick(Sender: TObject); {@0069E550}
begin
end;

procedure TFormPFXSourceEditor.CheckBoxSrcDisabledIfOwnerInvisibleClick(Sender: TObject); {@0069E57C}
begin
end;

procedure TFormPFXSourceEditor.EditSrcEffectScaleChange(Sender: TObject); {@0069E5A8}
begin
end;

procedure TFormPFXSourceEditor.EditSrcLifeTimeChange(Sender: TObject); {@0069E624}
begin
end;

procedure TFormPFXSourceEditor.EditSrcMinExpInitSpeedChange(Sender: TObject); {@0069E69C}
begin
end;

procedure TFormPFXSourceEditor.EditSrcExpNumbParticlesChange(Sender: TObject); {@0069E714}
begin
end;

procedure TFormPFXSourceEditor.EditSrcMaxExpInitSpeedChange(Sender: TObject); {@0069E788}
begin
end;

procedure TFormPFXSourceEditor.ComboBoxSrcProgressModeChange(Sender: TObject); {@0069E800}
begin
end;

procedure TFormPFXSourceEditor.EditSrcSleepTimeChange(Sender: TObject); {@0069E82C}
begin
end;

procedure TFormPFXSourceEditor.ButtonLibManagerClick(Sender: TObject); {@0069E8A4}
begin
end;

procedure TFormPFXSourceEditor.ButtonCreateEffectClick(Sender: TObject); {@0069F2F0}
begin
end;

procedure TFormPFXSourceEditor.ButtonAssignToEffectClick(Sender: TObject); {@0069F374}
begin
end;

procedure TFormPFXSourceEditor.ListBoxEffectsClick(Sender: TObject); {@0069F414}
begin
end;

procedure TFormPFXSourceEditor.ButtonDeleteEffectClick(Sender: TObject); {@0069F52C}
begin
end;

procedure TFormPFXSourceEditor.ButtonAssignToSourceClick(Sender: TObject); {@0069F594}
begin
end;

procedure TFormPFXSourceEditor.ButtonSingleParserClick(Sender: TObject); {@0069F764}
begin
end;

procedure TFormPFXSourceEditor.ButtonFullParserClick(Sender: TObject); {@0069F800}
begin
end;

procedure TFormPFXSourceEditor.ButtonBThorFXTargetClick(Sender: TObject); {@0069F8DC}
begin
end;

procedure TFormPFXSourceEditor.ButtonBThorFXOffsetClick(Sender: TObject); {@0069F9BC}
begin
end;

procedure TFormPFXSourceEditor.EditBThorFXGlowSizeChange(Sender: TObject); {@0069FA9C}
begin
end;

procedure TFormPFXSourceEditor.EditBThorFXVibrateChange(Sender: TObject); {@0069FB14}
begin
end;

procedure TFormPFXSourceEditor.ButtonBThorFXInnerColorClick(Sender: TObject); {@0069FB8C}
begin
end;

procedure TFormPFXSourceEditor.ButtonBThorFXOuterColorClick(Sender: TObject); {@0069FC34}
begin
end;

procedure TFormPFXSourceEditor.ButtonBThorFXCoreColorClick(Sender: TObject); {@0069FCDC}
begin
end;

procedure TFormPFXSourceEditor.CheckBoxBThorFXGlowClick(Sender: TObject); {@0069FD84}
begin
end;

procedure TFormPFXSourceEditor.CheckBoxBThorFXCoreClick(Sender: TObject); {@0069FDB0}
begin
end;

procedure TFormPFXSourceEditor.EditBThorFXWildnessChange(Sender: TObject); {@0069FDDC}
begin
end;

procedure TFormPFXSourceEditor.CheckBoxBThorFXZWriteClick(Sender: TObject); {@0069FE54}
begin
end;

procedure TFormPFXSourceEditor.CheckBoxBThorFXZTestClick(Sender: TObject); {@0069FE80}
begin
end;

procedure TFormPFXSourceEditor.EditBThorFXOnCalcPointStateChange(Sender: TObject); {@0069FEAC}
begin
end;

procedure TFormPFXSourceEditor.ComboBoxBThorFXCoreBlendingModeChange(Sender: TObject); {@0069FF10}
begin
end;

procedure TFormPFXSourceEditor.ComboBoxBThorFXGlowBlendingModeChange(Sender: TObject); {@0069FF3C}
begin
end;

procedure TFormPFXSourceEditor.ComboBoxLibManagerChange(Sender: TObject); {@0069FF68}
begin
end;

procedure TFormPFXSourceEditor.ComboBoxSrcPositionModeChange(Sender: TObject); {@0069FFA4}
begin
end;

procedure TFormPFXSourceEditor.CheckBoxBFountainFXZTestClick(Sender: TObject); {@0069FFD0}
begin
end;

procedure TFormPFXSourceEditor.CheckBoxBFountainFXActivedClick(Sender: TObject); {@006A0000}
begin
end;

procedure TFormPFXSourceEditor.CheckBoxBFountainFXBoundingClick(Sender: TObject); {@006A002C}
begin
end;

procedure TFormPFXSourceEditor.CheckBoxBFountainFXZWriteClick(Sender: TObject); {@006A005C}
begin
end;

procedure TFormPFXSourceEditor.EditBFountainFXMaxParticlesChange(Sender: TObject); {@006A008C}
begin
end;

procedure TFormPFXSourceEditor.EditBFountainFXAddPerTimeChange(Sender: TObject); {@006A0100}
begin
end;

procedure TFormPFXSourceEditor.EditBFountainFXDelPerTimeChange(Sender: TObject); {@006A0174}
begin
end;

procedure TFormPFXSourceEditor.EditBFountainFXVelocityMaxChange(Sender: TObject); {@006A01E8}
begin
end;

procedure TFormPFXSourceEditor.EditBFountainFXVelocityMinChange(Sender: TObject); {@006A025C}
begin
end;

procedure TFormPFXSourceEditor.EditBFountainFXAngleStartMaxChange(Sender: TObject); {@006A02D0}
begin
end;

procedure TFormPFXSourceEditor.EditBFountainFXAngleStartMinChange(Sender: TObject); {@006A0344}
begin
end;

procedure TFormPFXSourceEditor.EditBFountainFXFloorChange(Sender: TObject); {@006A03B8}
begin
end;

procedure TFormPFXSourceEditor.EditBFountainFXPositionDispersionChange(Sender: TObject); {@006A0430}
begin
end;

procedure TFormPFXSourceEditor.EditBFountainFXFountainSizeMinChange(Sender: TObject); {@006A04A8}
begin
end;

procedure TFormPFXSourceEditor.EditBFountainFXFountainSizeMaxChange(Sender: TObject); {@006A0528}
begin
end;

procedure TFormPFXSourceEditor.EditBFountainFXParticlesSizeMaxChange(Sender: TObject); {@006A05A8}
begin
end;

procedure TFormPFXSourceEditor.EditBFountainFXParticlesSizeMinChange(Sender: TObject); {@006A0620}
begin
end;

procedure TFormPFXSourceEditor.EditBFountainFXBoundingFactorMaxChange(Sender: TObject); {@006A0698}
begin
end;

procedure TFormPFXSourceEditor.EditBFountainFXBoundingFactorMinChange(Sender: TObject); {@006A0718}
begin
end;

procedure TFormPFXSourceEditor.EditBFountainFXParticleMassMinChange(Sender: TObject); {@006A0798}
begin
end;

procedure TFormPFXSourceEditor.EditBFountainFXParticleMassMaxChange(Sender: TObject); {@006A0818}
begin
end;

procedure TFormPFXSourceEditor.EditBFountainFXTimesFactorMinChange(Sender: TObject); {@006A0898}
begin
end;

procedure TFormPFXSourceEditor.EditBFountainFXTimesFactorMaxChange(Sender: TObject); {@006A0918}
begin
end;

procedure TFormPFXSourceEditor.EditBFountainFXLifeFactorMinChange(Sender: TObject); {@006A0998}
begin
end;

procedure TFormPFXSourceEditor.EditBFountainFXLifeFactorMaxChange(Sender: TObject); {@006A0A18}
begin
end;

procedure TFormPFXSourceEditor.ButtonBFountainFXPositionDispersionRangeClick(Sender: TObject); {@006A0A98}
begin
end;

procedure TFormPFXSourceEditor.ButtonBFountainFXScaleFactorClick(Sender: TObject); {@006A0BDC}
begin
end;

procedure TFormPFXSourceEditor.ButtonBFountainFXColorStartClick(Sender: TObject); {@006A0D20}
begin
end;

procedure TFormPFXSourceEditor.ButtonBFountainFXColorEndClick(Sender: TObject); {@006A0E60}
begin
end;

procedure TFormPFXSourceEditor.EditBFountainFXPowerScaleChange(Sender: TObject); {@006A0FA0}
begin
end;

procedure TFormPFXSourceEditor.EditBFountainFXStopScaleChange(Sender: TObject); {@006A1020}
begin
end;

procedure TFormPFXSourceEditor.ButtonBFountainFXOffsetClick(Sender: TObject); {@006A10A0}
begin
end;

procedure TFormPFXSourceEditor.ComboBoxBFountainFXBlendingModeChange(Sender: TObject); {@006A1484}
begin
end;

procedure TFormPFXSourceEditor.ComboBoxBFountainFXSpritesPerTextureChange(Sender: TObject); {@006A14B4}
begin
end;

procedure TFormPFXSourceEditor.EditBFountainFXLibMaterialNameChange(Sender: TObject); {@006A14E4}
begin
end;

procedure TFormPFXSourceEditor.EditBFountainFXGravityChange(Sender: TObject); {@006A1548}
begin
end;

procedure TFormPFXSourceEditor.EditBFountainFXStartScaleChange(Sender: TObject); {@006A15C8}
begin
end;

procedure TFormPFXSourceEditor.EditBFountainFXPowerColorChange(Sender: TObject); {@006A1648}
begin
end;

procedure TFormPFXSourceEditor.EditBTrailFXVertLimitChange(Sender: TObject); {@006A16C8}
begin
end;

procedure TFormPFXSourceEditor.EditBTrailFXTimeLimitChange(Sender: TObject); {@006A1744}
begin
end;

procedure TFormPFXSourceEditor.EditBTrailFXMinDistanceChange(Sender: TObject); {@006A17CC}
begin
end;

procedure TFormPFXSourceEditor.EditBTrailFXAlphaChange(Sender: TObject); {@006A1854}
begin
end;

procedure TFormPFXSourceEditor.CheckBoxBTrailFXAlphaFadeClick(Sender: TObject); {@006A18DC}
begin
end;

procedure TFormPFXSourceEditor.EditBTrailFXUVScaleChange(Sender: TObject); {@006A190C}
begin
end;

procedure TFormPFXSourceEditor.ComboBoxBTrailFXMarkStyleChange(Sender: TObject); {@006A1994}
begin
end;

procedure TFormPFXSourceEditor.EditBTrailFXMarkWidthChange(Sender: TObject); {@006A19C4}
begin
end;

procedure TFormPFXSourceEditor.CheckBoxBTrailFXEnabledClick(Sender: TObject); {@006A1A4C}
begin
end;

procedure TFormPFXSourceEditor.CheckBoxBTrailFXZWriteClick(Sender: TObject); {@006A1A7C}
begin
end;

procedure TFormPFXSourceEditor.CheckBoxBTrailFXZTestClick(Sender: TObject); {@006A1AAC}
begin
end;

procedure TFormPFXSourceEditor.EditBTrailFXLibMaterialNameChange(Sender: TObject); {@006A1ADC}
begin
end;

procedure TFormPFXSourceEditor.ButtonBTrailFXPositionClick(Sender: TObject); {@006A1B48}
begin
end;

procedure TFormPFXSourceEditor.ButtonBTrailFXDirectionClick(Sender: TObject); {@006A1CB0}
begin
end;

procedure TFormPFXSourceEditor.ButtonBTrailFXUpClick(Sender: TObject); {@006A1E18}
begin
end;

procedure TFormPFXSourceEditor.EditBAtmosphereFXSlicesChange(Sender: TObject); {@006A1F80}
begin
end;

procedure TFormPFXSourceEditor.EditBAtmosphereFXOpacityChange(Sender: TObject); {@006A1FFC}
begin
end;

procedure TFormPFXSourceEditor.EditBAtmosphereFXAtmosphereRadiusChange(Sender: TObject); {@006A2080}
begin
end;

procedure TFormPFXSourceEditor.EditBAtmosphereFXPlanetRadiusChange(Sender: TObject); {@006A2108}
begin
end;

procedure TFormPFXSourceEditor.ButtonBAtmosphereFXLowAtmColorClick(Sender: TObject); {@006A2190}
begin
end;

procedure TFormPFXSourceEditor.ButtonBAtmosphereFXHighAtmColorClick(Sender: TObject); {@006A22F0}
begin
end;

procedure TFormPFXSourceEditor.ComboBoxBAtmosphereFXBlendingModeChange(Sender: TObject); {@006A2450}
begin
end;

procedure TFormPFXSourceEditor.ButtonBAtmosphereFXPositionClick(Sender: TObject); {@006A2480}
begin
end;

procedure TFormPFXSourceEditor.CheckBoxBAtmosphereFXVisibleClick(Sender: TObject); {@006A25E8}
begin
end;

procedure TFormPFXSourceEditor.EditBSpriteFXWidthChange(Sender: TObject); {@006A2618}
begin
end;

procedure TFormPFXSourceEditor.EditBSpriteFXHeightChange(Sender: TObject); {@006A26A0}
begin
end;

procedure TFormPFXSourceEditor.EditBSpriteFXRotationChange(Sender: TObject); {@006A2728}
begin
end;

procedure TFormPFXSourceEditor.EditBSpriteFXAlphaChannelChange(Sender: TObject); {@006A27B0}
begin
end;

procedure TFormPFXSourceEditor.CheckBoxBSpriteFXNoZWriteClick(Sender: TObject); {@006A2838}
begin
end;

procedure TFormPFXSourceEditor.CheckBoxBSpriteFXNoZTestClick(Sender: TObject); {@006A2868}
begin
end;

procedure TFormPFXSourceEditor.CheckBoxBSpriteFXMirrorUClick(Sender: TObject); {@006A2898}
begin
end;

procedure TFormPFXSourceEditor.CheckBoxBSpriteFXMirrorVClick(Sender: TObject); {@006A28C8}
begin
end;

procedure TFormPFXSourceEditor.CheckBoxBSpriteFXTimeLoopClick(Sender: TObject); {@006A28F8}
begin
end;

procedure TFormPFXSourceEditor.CheckBoxBSpriteFXOnEndTimeFreeClick(Sender: TObject); {@006A2928}
begin
end;

procedure TFormPFXSourceEditor.CheckBoxBSpriteFXUseLifeColorClick(Sender: TObject); {@006A2954}
begin
end;

procedure TFormPFXSourceEditor.CheckBoxBSpriteFXVisibleClick(Sender: TObject); {@006A2984}
begin
end;

procedure TFormPFXSourceEditor.ButtonBSpriteFXStartColorClick(Sender: TObject); {@006A29B4}
begin
end;

procedure TFormPFXSourceEditor.ButtonBSpriteFXLifeColorClick(Sender: TObject); {@006A2B14}
begin
end;

procedure TFormPFXSourceEditor.ButtonBSpriteFXEndColorClick(Sender: TObject); {@006A2C74}
begin
end;

procedure TFormPFXSourceEditor.ButtonBSpriteFXPositionClick(Sender: TObject); {@006A2DD4}
begin
end;

procedure TFormPFXSourceEditor.ButtonBSpriteFXScaleClick(Sender: TObject); {@006A2F3C}
begin
end;

procedure TFormPFXSourceEditor.ButtonBSpriteFXDirectionClick(Sender: TObject); {@006A30A4}
begin
end;

procedure TFormPFXSourceEditor.ButtonBSpriteFXUpClick(Sender: TObject); {@006A320C}
begin
end;

procedure TFormPFXSourceEditor.EditBSpriteFXLibMaterialNameChange(Sender: TObject); {@006A3374}
begin
end;

procedure TFormPFXSourceEditor.EditBSpriteFXStartTimeChange(Sender: TObject); {@006A33E0}
begin
end;

procedure TFormPFXSourceEditor.EditBSpriteFXLifeTimeChange(Sender: TObject); {@006A3464}
begin
end;

procedure TFormPFXSourceEditor.EditBSpriteFXEndTimeChange(Sender: TObject); {@006A34E8}
begin
end;

procedure TFormPFXSourceEditor.EditBSpriteFXOnEndTimeStateChange(Sender: TObject); {@006A356C}
begin
end;

procedure TFormPFXSourceEditor.ListBoxBAnimatedSpriteFXAnimationsClick(Sender: TObject); {@006A35D0}
begin
end;

procedure TFormPFXSourceEditor.ButtonBAnimatedSpriteFXAnimationsAddClick(Sender: TObject); {@006A391C}
begin
end;

procedure TFormPFXSourceEditor.ButtonBAnimatedSpriteFXAnimationsDeleteClick(Sender: TObject); {@006A3958}
begin
end;

procedure TFormPFXSourceEditor.ListBoxBAnimatedSpriteFXAnimationsFramesClick(Sender: TObject); {@006A401C}
begin
end;

procedure TFormPFXSourceEditor.ButtonBAnimatedSpriteFXAnimationsFramesAddClick(Sender: TObject); {@006A40D0}
begin
end;

procedure TFormPFXSourceEditor.ButtonBAnimatedSpriteFXAnimationsFramesDeleteClick(Sender: TObject); {@006A424C}
begin
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationsCurrentFrameChange(Sender: TObject); {@006A398C}
begin
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationsStartFrameChange(Sender: TObject); {@006A3A00}
begin
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationsEndFrameChange(Sender: TObject); {@006A3A74}
begin
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationsFrameWidthChange(Sender: TObject); {@006A3AE8}
begin
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationsFrameHeightChange(Sender: TObject); {@006A3B5C}
begin
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationsLibMaterialNameChange(Sender: TObject); {@006A3BD0}
begin
end;

procedure TFormPFXSourceEditor.ComboBoxBAnimatedSpriteFXAnimationsDimensionsChange(Sender: TObject); {@006A3C34}
begin
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationsIntervalChange(Sender: TObject); {@006A3C60}
begin
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationsFrameRateChange(Sender: TObject); {@006A3CD4}
begin
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationsFramesOffsetXChange(Sender: TObject); {@006A43C8}
begin
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationsFramesOffsetYChange(Sender: TObject); {@006A443C}
begin
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationsFramesWidthChange(Sender: TObject); {@006A44B0}
begin
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationsFramesHeightChange(Sender: TObject); {@006A4524}
begin
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationsMarginsLeftChange(Sender: TObject); {@006A3D54}
begin
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationsMarginsTopChange(Sender: TObject); {@006A3DCC}
begin
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationsMarginsRightChange(Sender: TObject); {@006A3E44}
begin
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationsMarginsBottomChange(Sender: TObject); {@006A3EBC}
begin
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationsImageWidthChange(Sender: TObject); {@006A3F34}
begin
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationsImageHeightChange(Sender: TObject); {@006A3FA8}
begin
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXIntervalChange(Sender: TObject); {@006A4598}
begin
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationIndexChange(Sender: TObject); {@006A4614}
begin
end;

procedure TFormPFXSourceEditor.ComboBoxBAnimatedSpriteFXAnimationModeChange(Sender: TObject); {@006A4690}
begin
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXPixelRatioChange(Sender: TObject); {@006A46C0}
begin
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXRotationChange(Sender: TObject); {@006A473C}
begin
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXFrameRateChange(Sender: TObject); {@006A47C4}
begin
end;

procedure TFormPFXSourceEditor.ButtonBAnimatedSpriteFXPositionClick(Sender: TObject); {@006A4848}
begin
end;

procedure TFormPFXSourceEditor.ButtonBAnimatedSpriteFXScaleClick(Sender: TObject); {@006A49B0}
begin
end;

procedure TFormPFXSourceEditor.ButtonBAnimatedSpriteFXDirectionClick(Sender: TObject); {@006A4B18}
begin
end;

procedure TFormPFXSourceEditor.ButtonBAnimatedSpriteFXUpClick(Sender: TObject); {@006A4C80}
begin
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXOnFrameStateChange(Sender: TObject); {@006A4DE8}
begin
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXOnEndFrameStateChange(Sender: TObject); {@006A4E4C}
begin
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXOnStartFrameStateChange(Sender: TObject); {@006A4EB0}
begin
end;

procedure TFormPFXSourceEditor.ButtonBAnimatedSpriteFXStartColorClick(Sender: TObject); {@006A4F14}
begin
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXNoZWriteClick(Sender: TObject); {@006A5074}
begin
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXNoZTestClick(Sender: TObject); {@006A50A4}
begin
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXUseLifeColorClick(Sender: TObject); {@006A50D4}
begin
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXMirrorUClick(Sender: TObject); {@006A5104}
begin
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXMirrorVClick(Sender: TObject); {@006A5134}
begin
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXVisibleClick(Sender: TObject); {@006A5164}
begin
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXTimeLoopClick(Sender: TObject); {@006A5194}
begin
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXOnEndTimeFreeClick(Sender: TObject); {@006A51C4}
begin
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXStartTimeChange(Sender: TObject); {@006A51F0}
begin
end;

procedure TFormPFXSourceEditor.ButtonBAnimatedSpriteFXLifeColorClick(Sender: TObject); {@006A5274}
begin
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXLifeTimeChange(Sender: TObject); {@006A53D4}
begin
end;

procedure TFormPFXSourceEditor.ButtonBAnimatedSpriteFXEndColorClick(Sender: TObject); {@006A5458}
begin
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXEndTimeChange(Sender: TObject); {@006A55B8}
begin
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXOnEndTimeStateChange(Sender: TObject); {@006A563C}
begin
end;

procedure TFormPFXSourceEditor.ButtonCreateAbstractEffectClick(Sender: TObject); {@006A56A0}
begin
end;

procedure TFormPFXSourceEditor.EditBThorFXCoreSizeChange(Sender: TObject); {@006A57FC}
begin
end;

procedure TFormPFXSourceEditor.ButtonBFountainFXDirectionClick(Sender: TObject); {@006A11E4}
begin
end;

procedure TFormPFXSourceEditor.ButtonBFountainFXUpClick(Sender: TObject); {@006A1330}
begin
end;

procedure TFormPFXSourceEditor.EditBSpriteFXStartPowerChange(Sender: TObject); {@006A5874}
begin
end;

procedure TFormPFXSourceEditor.EditBSpriteFXEndPowerChange(Sender: TObject); {@006A58F8}
begin
end;

procedure TFormPFXSourceEditor.EditBSpriteFXTurnChange(Sender: TObject); {@006A597C}
begin
end;

procedure TFormPFXSourceEditor.EditBSpriteFXStartScaleChange(Sender: TObject); {@006A5A00}
begin
end;

procedure TFormPFXSourceEditor.EditBSpriteFXStartRotationChange(Sender: TObject); {@006A5A84}
begin
end;

procedure TFormPFXSourceEditor.EditBSpriteFXEndRotationChange(Sender: TObject); {@006A5B08}
begin
end;

procedure TFormPFXSourceEditor.EditBSpriteFXSleepTimeChange(Sender: TObject); {@006A5B8C}
begin
end;

procedure TFormPFXSourceEditor.EditBSpriteFXEndScaleChange(Sender: TObject); {@006A5C10}
begin
end;

procedure TFormPFXSourceEditor.EditBSpriteFXBirthTimeChange(Sender: TObject); {@006A5C94}
begin
end;

procedure TFormPFXSourceEditor.CheckBoxBSpriteFXLerpScaleClick(Sender: TObject); {@006A5D18}
begin
end;

procedure TFormPFXSourceEditor.CheckBoxBSpriteFXLerpRotationClick(Sender: TObject); {@006A5D48}
begin
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXStartPowerChange(Sender: TObject); {@006A5D78}
begin
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXEndPowerChange(Sender: TObject); {@006A5DFC}
begin
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXTurnChange(Sender: TObject); {@006A5E80}
begin
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXStartScaleChange(Sender: TObject); {@006A5F04}
begin
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXStartRotationChange(Sender: TObject); {@006A5F88}
begin
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXEndRotationChange(Sender: TObject); {@006A600C}
begin
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXSleepTimeChange(Sender: TObject); {@006A6090}
begin
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXEndScaleChange(Sender: TObject); {@006A6114}
begin
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXBirthTimeChange(Sender: TObject); {@006A6198}
begin
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXLerpScaleClick(Sender: TObject); {@006A621C}
begin
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXLerpRotationClick(Sender: TObject); {@006A624C}
begin
end;

procedure TFormPFXSourceEditor.CheckBoxBSpriteFXLerpPositionClick(Sender: TObject); {@006A627C}
begin
end;

procedure TFormPFXSourceEditor.ButtonBSpriteFXStartPositionClick(Sender: TObject); {@006A62AC}
begin
end;

procedure TFormPFXSourceEditor.ButtonBSpriteFXEndPositionClick(Sender: TObject); {@006A6420}
begin
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXLerpPositionClick(Sender: TObject); {@006A6594}
begin
end;

procedure TFormPFXSourceEditor.ButtonBAnimatedSpriteFXStartPositionClick(Sender: TObject); {@006A65C4}
begin
end;

procedure TFormPFXSourceEditor.ButtonBAnimatedSpriteFXEndPositionClick(Sender: TObject); {@006A6738}
begin
end;

procedure TFormPFXSourceEditor.CheckBoxBSpriteFXLerpAroundClick(Sender: TObject); {@006A68AC}
begin
end;

procedure TFormPFXSourceEditor.CheckBoxBSpriteFXTimeLoopBackwardClick(Sender: TObject); {@006A68DC}
begin
end;

procedure TFormPFXSourceEditor.CheckBoxBSpriteFXTimeBounceBackwardClick(Sender: TObject); {@006A690C}
begin
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXLerpAroundClick(Sender: TObject); {@006A693C}
begin
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXTimeLoopBackwardClick(Sender: TObject); {@006A696C}
begin
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXTimeBounceBackwardClick(Sender: TObject); {@006A699C}
begin
end;

procedure TFormPFXSourceEditor.ButtonBSpriteFXTexScaleClick(Sender: TObject); {@006A69CC}
begin
end;

procedure TFormPFXSourceEditor.ButtonBSpriteFXTexScrollClick(Sender: TObject); {@006A6B40}
begin
end;

procedure TFormPFXSourceEditor.ButtonBSpriteFXTexOffsetClick(Sender: TObject); {@006A6CB4}
begin
end;

procedure TFormPFXSourceEditor.EditBSpriteFXTurnTimeChange(Sender: TObject); {@006A6E28}
begin
end;

procedure TFormPFXSourceEditor.EditBSpriteFXScrollTimeChange(Sender: TObject); {@006A6EAC}
begin
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXTurnTimeChange(Sender: TObject); {@006A6F30}
begin
end;

procedure TFormPFXSourceEditor.EditBSpriteFXAlphaStartFactorChange(Sender: TObject); {@006A6FB4}
begin
end;

procedure TFormPFXSourceEditor.EditBSpriteFXAlphaEndFactorChange(Sender: TObject); {@006A7038}
begin
end;

procedure TFormPFXSourceEditor.EditBSpriteFXAlphaTimeChange(Sender: TObject); {@006A70BC}
begin
end;

procedure TFormPFXSourceEditor.EditBSpriteFXAlphaDeltaChange(Sender: TObject); {@006A7140}
begin
end;

procedure TFormPFXSourceEditor.EditBSpriteFXAlphaPowerChange(Sender: TObject); {@006A71C4}
begin
end;

procedure TFormPFXSourceEditor.CheckBoxBSpriteFXAlphaResetClick(Sender: TObject); {@006A7248}
begin
end;

procedure TFormPFXSourceEditor.CheckBoxBSpriteFXAlphaDisabledClick(Sender: TObject); {@006A7278}
begin
end;

procedure TFormPFXSourceEditor.CheckBoxBSpriteFXAlphaInvisibleClick(Sender: TObject); {@006A72A8}
begin
end;

procedure TFormPFXSourceEditor.CheckBoxBSpriteFXEnabledClick(Sender: TObject); {@006A72D8}
begin
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAlphaStartFactorChange(Sender: TObject); {@006A7308}
begin
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAlphaEndFactorChange(Sender: TObject); {@006A738C}
begin
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAlphaTimeChange(Sender: TObject); {@006A7410}
begin
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAlphaDeltaChange(Sender: TObject); {@006A7494}
begin
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAlphaPowerChange(Sender: TObject); {@006A7518}
begin
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXAlphaResetClick(Sender: TObject); {@006A759C}
begin
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXAlphaInvisibleClick(Sender: TObject); {@006A75FC}
begin
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXAlphaDisabledClick(Sender: TObject); {@006A75CC}
begin
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXEnabledClick(Sender: TObject); {@006A762C}
begin
end;

procedure TFormPFXSourceEditor.CheckBoxBTrailFXUVRepeatClick(Sender: TObject); {@006A765C}
begin
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXAxisAlignedClick(Sender: TObject); {@006A768C}
begin
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXAxisAlignedToCameraClick(Sender: TObject); {@006A76BC}
begin
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAxisAlignedXChange(Sender: TObject); {@006A76EC}
begin
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAxisAlignedYChange(Sender: TObject); {@006A776C}
begin
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAxisAlignedToCamDirChange(Sender: TObject); {@006A77EC}
begin
end;

procedure TFormPFXSourceEditor.ButtonBAnimatedSpriteFXAxisAlignedToCamRotClick(Sender: TObject); {@006A786C}
begin
end;

procedure TFormPFXSourceEditor.ButtonReloadClick(Sender: TObject); {@006A79E0}
begin
end;

procedure TFormPFXSourceEditor.SetPFXSourceLibrary(Value: TXPFXSourceLibrary); {@00696728}
begin
end;

procedure TFormPFXSourceEditor.SetObjectEffects(Value: TOSWObjectEffects); {@00696908}
begin
end;

function TFormPFXSourceEditor.GetGameObjectEffects: TXGameObject; {@00696980}
begin
end;

function TFormPFXSourceEditor.GetSelectedPFXLibSource: TXPFXLibSource; {@006969B0}
begin
end;

procedure TFormPFXSourceEditor.SetSelectedPFXLibSource(Value: TXPFXLibSource); {@006969E0}
begin
end;

function TFormPFXSourceEditor.GetAbstractObjectEffect: TOSWObjectEffect; {@00696A60}
begin
end;

function TFormPFXSourceEditor.GetSelectedObjectEffect: TOSWObjectEffect; {@00696AC0}
begin
end;

procedure TFormPFXSourceEditor.SetSelectedObjectEffect(Value: TOSWObjectEffect); {@00696BD8}
begin
end;

function TFormPFXSourceEditor.GetSpriteAnimation: TSpriteAnimation; {@00696C48}
begin
end;

procedure TFormPFXSourceEditor.SetSpriteAnimation(Value: TSpriteAnimation); {@00696CC0}
begin
end;

function TFormPFXSourceEditor.GetSpriteAnimFrame: TSpriteAnimFrame; {@00696D2C}
begin
end;

procedure TFormPFXSourceEditor.SetSpriteAnimFrame(Value: TSpriteAnimFrame); {@00696D98}
begin
end;

procedure TFormPFXSourceEditor.ResetPFXSourceLibrary; {@00696DF8}
begin
end;

procedure TFormPFXSourceEditor.FillPFXSourceLibrary; {@00696E08}
begin
end;

procedure TFormPFXSourceEditor.EnablePFXSourceLibrary; {@00696E54}
begin
end;

procedure TFormPFXSourceEditor.DisablePFXSourceLibrary; {@00696EA4}
begin
end;

procedure TFormPFXSourceEditor.ResetGroupBoxPFXLibSource; {@00696F00}
begin
end;

procedure TFormPFXSourceEditor.FillGroupBoxPFXLibSource; {@00697FF0}
begin
end;

procedure TFormPFXSourceEditor.EnableGroupBoxPFXLibSource; {@0069B878}
begin
end;

procedure TFormPFXSourceEditor.DisableGroupBoxPFXLibSource; {@0069C8C8}
begin
end;

procedure TFormPFXSourceEditor.ResetObjectEffects; {@0069D754}
begin
end;

procedure TFormPFXSourceEditor.FillObjectEffects; {@0069D764}
begin
end;

procedure TFormPFXSourceEditor.EnableObjectEffects; {@0069D7AC}
begin
end;

procedure TFormPFXSourceEditor.DisableObjectEffects; {@0069D8D4}
begin
end;

function TFormPFXSourceEditor.IsSelectedPFXLibSource: Boolean; {@0069D934}
begin
end;

function TFormPFXSourceEditor.IsSelectedObjectEffect: Boolean; {@0069D958}
begin
end;

function TFormPFXSourceEditor.IsObjectEffectPerlin: Boolean; {@0069D988}
begin
end;

function TFormPFXSourceEditor.IsObjectEffectFire: Boolean; {@0069D9A0}
begin
end;

function TFormPFXSourceEditor.IsObjectEffectTracer: Boolean; {@0069D9B8}
begin
end;

function TFormPFXSourceEditor.IsObjectEffectThor: Boolean; {@0069D9D0}
begin
end;

function TFormPFXSourceEditor.IsObjectEffectFountain: Boolean; {@0069D9E8}
begin
end;

function TFormPFXSourceEditor.IsObjectEffectTrail: Boolean; {@0069DA00}
begin
end;

function TFormPFXSourceEditor.IsObjectEffectAtmosphere: Boolean; {@0069DA18}
begin
end;

function TFormPFXSourceEditor.IsObjectEffectSprite: Boolean; {@0069DA30}
begin
end;

function TFormPFXSourceEditor.IsObjectEffectAnimatedSprite: Boolean; {@0069DA48}
begin
end;

function TFormPFXSourceEditor.GetObjectEffect: TOSWObjectEffect; {@0069DA60}
begin
end;

procedure TFormPFXSourceEditor.DoSingleParser(Sender: TObject); {@0069F5D4}
begin
end;

procedure TFormPFXSourceEditor.DoFullParser(Sender: TObject); {@0069F71C}
begin
end;

function FormPFXSourceEditor: TFormPFXSourceEditor; {@006966E8}
begin
end;

procedure ReleaseFormPFXSourceEditor; {@0069670C}
begin
end;

end.
