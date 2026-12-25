unit frmPFXSourceEditor;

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

uses
  OSWVectorTypes, OSWGeometry, OSWMisc, OSWCollection, OSWTexture, OSWSerializer, OSWParticleFX, OSWPerlinPFX,
  OSWFireFX, OSWThorFX, OSWFountainFX, OSWTrail, OSWAtmosphere, OSWSpriteFX, XTracerFX, XProject, FVectorEditor,
  frmTools, frmColorEditor, frmMemoEditor, frmPFXPerlin, frmPFXFire, frmPFXTracer, frmPFXThor, frmPFXFountain,
  frmPFXTrail, frmPFXAtmosphere, frmPFXSprite, frmPFXAnimatedSprite;

{$R *.dfm}

var
  vFormPFXSourceEditor: TFormPFXSourceEditor;

function FormPFXSourceEditor: TFormPFXSourceEditor;
begin
  if vFormPFXSourceEditor = nil then
    vFormPFXSourceEditor := TFormPFXSourceEditor.Create(nil);
  Result := vFormPFXSourceEditor;
end;

procedure ReleaseFormPFXSourceEditor;
begin
  if vFormPFXSourceEditor <> nil then
  begin
    vFormPFXSourceEditor.Free;
    vFormPFXSourceEditor := nil;
  end;
end;

procedure TFormPFXSourceEditor.SetPFXSourceLibrary(Value: TXPFXSourceLibrary);
begin
  ComboBoxAbstractEffects.Clear;
  ComboBoxAbstractEffects.Items.Add('TXAlphaFadeAnimationEffect');
  ComboBoxAbstractEffects.Items.Add('TXZBufferEffect');
  ComboBoxAbstractEffects.Items.Add('TXLifeColorEffect');
  ComboBoxAbstractEffects.Items.Add('TXSecMaterialEffect');
  ComboBoxAbstractEffects.Items.Add('TXRenderDeferredEffect');
  ComboBoxAbstractEffects.Items.Add('TXTLFAnimationEffect');
  ComboBoxAbstractEffects.Items.Add('TXAlphaFadeAroundEffect');
  ComboBoxAbstractEffects.ItemIndex := 0;
  FActiveListBox := nil;
  ResetGroupBoxPFXLibSource;
  ResetPFXSourceLibrary;
  DisableGroupBoxPFXLibSource;
  DisablePFXSourceLibrary;
  FPFXSourceLibrary := Value;
  ObjectEffects := nil;
  if PFXSourceLibrary <> nil then
  begin
    FillPFXSourceLibrary;
    EnablePFXSourceLibrary;
  end;
end;

procedure TFormPFXSourceEditor.SetObjectEffects(Value: TOSWObjectEffects);
begin
  ResetObjectEffects;
  DisableObjectEffects;
  FObjectEffects := Value;
  if (ObjectEffects <> nil) and (FObjectEffects <> nil) then
  begin
    FillObjectEffects;
    EnableObjectEffects;
    ButtonCreateAbstractEffect.Enabled := True;
    ComboBoxAbstractEffects.Enabled := True;
  end
  else
  begin
    ButtonCreateAbstractEffect.Enabled := False;
    ComboBoxAbstractEffects.Enabled := False;
  end;
  EnablePFXSourceLibrary;
end;

function TFormPFXSourceEditor.GetGameObjectEffects: TXGameObject;
begin
  if (ObjectEffects <> nil) and (FObjectEffects <> nil) and (ObjectEffects.Owner is TXGameObject) then
    Result := TXGameObject(ObjectEffects.Owner)
  else
    Result := nil;
end;

function TFormPFXSourceEditor.GetSelectedPFXLibSource: TXPFXLibSource;
begin
  if PFXSourceLibrary <> nil then
    Result := PFXSourceLibrary.LibSource[ListBoxPFXSourceLibrary.ItemIndex]
  else
    Result := nil;
end;

procedure TFormPFXSourceEditor.SetSelectedPFXLibSource(Value: TXPFXLibSource);
var
  I: Integer;
begin
  if PFXSourceLibrary <> nil then
    for I := 0 to PFXSourceLibrary.Count - 1 do
      if Value = PFXSourceLibrary.LibSource[I] then
      begin
        ListBoxPFXSourceLibrary.ItemIndex := I;
        ListBoxPFXSourceLibraryClick(Self);
        EnablePFXSourceLibrary;
        Exit;
      end;
  ListBoxPFXSourceLibrary.ItemIndex := -1;
  ListBoxPFXSourceLibraryClick(Self);
  EnablePFXSourceLibrary;
end;

function TFormPFXSourceEditor.GetAbstractObjectEffect: TOSWObjectEffect;
begin
  if (ObjectEffects <> nil) and (FObjectEffects <> nil) and (ListBoxEffects.ItemIndex >= 0) and
    (ListBoxEffects.ItemIndex < ObjectEffects.Count) then
    Result := ObjectEffects.Effect[ListBoxEffects.ItemIndex]
  else
    Result := nil;
end;

function TFormPFXSourceEditor.GetSelectedObjectEffect: TOSWObjectEffect;
var
  Effect: TOSWObjectEffect;
begin
  if (ObjectEffects <> nil) and (FObjectEffects <> nil) and (ListBoxEffects.ItemIndex >= 0) and
    (ListBoxEffects.ItemIndex < ObjectEffects.Count) then
  begin
    Effect := ObjectEffects.Effect[ListBoxEffects.ItemIndex];
    if (Effect is TOSWSourcePFXEffect) or (Effect is TOSWBFireFX) or (Effect is TXTracerFX) or
      (Effect is TOSWBThorFX) or (Effect is TOSWBFountainFX) or (Effect is TOSWBTrailFX) or
      (Effect is TOSWBAtmosphereFX) or (Effect is TOSWBSpriteFX) or (Effect is TOSWBAnimatedSpriteFX) then
      Result := Effect
    else
      Result := nil;
  end
  else
    Result := nil;
end;

procedure TFormPFXSourceEditor.SetSelectedObjectEffect(Value: TOSWObjectEffect);
var
  I: Integer;
begin
  ListBoxEffects.ItemIndex := I;
  ListBoxEffectsClick(Self);
  if (ObjectEffects <> nil) and (FObjectEffects <> nil) then
  begin
    for I := 0 to ObjectEffects.Count - 1 do
    begin
      if Value = ObjectEffects.Effect[I] then
      begin
        ListBoxEffects.ItemIndex := I;
        ListBoxEffectsClick(Self);
      end;
    end;
  end;
end;

function TFormPFXSourceEditor.GetSpriteAnimation: TSpriteAnimation;
begin
  if IsObjectEffectAnimatedSprite then
  begin
    if (ListBoxBAnimatedSpriteFXAnimations.ItemIndex >= 0) and
      (ListBoxBAnimatedSpriteFXAnimations.ItemIndex < TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Animations.Count) then
      Result :=
        TSpriteAnimation(TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Animations[ListBoxBAnimatedSpriteFXAnimations.ItemIndex])
    else
      Result := nil;
  end
  else
    Result := nil;
end;

procedure TFormPFXSourceEditor.SetSpriteAnimation(Value: TSpriteAnimation);
var
  I: Integer;
begin
  if IsObjectEffectAnimatedSprite then
  begin
    for I := 0 to TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Animations.Count - 1 do
    begin
      if Value = TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Animations[I] then
      begin
        ListBoxBAnimatedSpriteFXAnimations.ItemIndex := I;
        ListBoxBAnimatedSpriteFXAnimationsClick(Self);
      end;
    end;
  end;
end;

function TFormPFXSourceEditor.GetSpriteAnimFrame: TSpriteAnimFrame;
begin
  if SpriteAnimation <> nil then
  begin
    if (ListBoxBAnimatedSpriteFXAnimationsFrames.ItemIndex >= 0) and
      (ListBoxBAnimatedSpriteFXAnimationsFrames.ItemIndex < SpriteAnimation.Frames.Count) then
      Result := TSpriteAnimFrame(SpriteAnimation.Frames[ListBoxBAnimatedSpriteFXAnimationsFrames.ItemIndex])
    else
      Result := nil;
  end
  else
    Result := nil;
end;

procedure TFormPFXSourceEditor.SetSpriteAnimFrame(Value: TSpriteAnimFrame);
var
  I: Integer;
begin
  if SpriteAnimation <> nil then
  begin
    for I := 0 to SpriteAnimation.Frames.Count - 1 do
    begin
      if Value = SpriteAnimation.Frames[I] then
      begin
        ListBoxBAnimatedSpriteFXAnimationsFrames.ItemIndex := I;
        ListBoxBAnimatedSpriteFXAnimationsFramesClick(Self);
      end;
    end;
  end;
end;

procedure TFormPFXSourceEditor.ResetPFXSourceLibrary;
begin
  ListBoxPFXSourceLibrary.Clear;
end;

procedure TFormPFXSourceEditor.FillPFXSourceLibrary;
var
  I: Integer;
begin
  if PFXSourceLibrary <> nil then
  begin
    for I := 0 to PFXSourceLibrary.Count - 1 do
      ListBoxPFXSourceLibrary.Items.Add(PFXSourceLibrary.LibSource[I].LibSourceName);
  end;
end;

procedure TFormPFXSourceEditor.EnablePFXSourceLibrary;
begin
  ListBoxPFXSourceLibrary.Enabled := True;
  ButtonAddPFXLibSource.Enabled := True;
  ButtonOpen.Enabled := True;
  ButtonSaveAs.Enabled := True;
  ButtonReload.Enabled := True;
  EnableObjectEffects;
end;

procedure TFormPFXSourceEditor.DisablePFXSourceLibrary;
begin
  ListBoxPFXSourceLibrary.Enabled := False;
  ButtonAddPFXLibSource.Enabled := False;
  ButtonRemovePFXLibSource.Enabled := False;
  ButtonOpen.Enabled := False;
  ButtonSaveAs.Enabled := False;
  ButtonReload.Enabled := False;
  DisableObjectEffects;
end;

procedure TFormPFXSourceEditor.ResetGroupBoxPFXLibSource;
begin
  TXFrmTools.SetValue(EditLibSourceID, '');
  TXFrmTools.SetValue(EditLibSourceName, '');
  ComboBoxLibManager.Clear;
  TXFrmTools.SetValue(EditSrcInitialVelocity, '');
  TXFrmTools.SetValue(EditSrcVelocityDispersion, '');
  TXFrmTools.SetValue(EditSrcInitialPosition, '');
  TXFrmTools.SetValue(EditSrcPositionDispersion, '');
  TXFrmTools.SetValue(EditSrcPositionDispersionRange, '');
  TXFrmTools.SetValue(EditSrcParticleInterval, '');
  TXFrmTools.SetValue(ComboBoxSrcVelocityMode, -1);
  TXFrmTools.SetValue(ComboBoxSrcDispersionMode, -1);
  TXFrmTools.SetValue(EditSrcRotationDispersion, '');
  TXFrmTools.SetValue(CheckBoxSrcEnabled, False);
  TXFrmTools.SetValue(CheckBoxSrcDisabledIfOwnerInvisible, False);
  TXFrmTools.SetValue(EditSrcEffectScale, 1);
  TXFrmTools.SetValue(EditSrcLifeTime, -1);
  TXFrmTools.SetValue(ComboBoxSrcProgressMode, -1);
  TXFrmTools.SetValue(ComboBoxSrcPositionMode, -1);
  TXFrmTools.SetValue(EditSrcExpNumbParticles, 1);
  TXFrmTools.SetValue(EditSrcMinExpInitSpeed, 0);
  TXFrmTools.SetValue(EditSrcMaxExpInitSpeed, 0);
  TXFrmTools.SetValue(EditSrcSleepTime, 0);
  TXFrmTools.SetValue(EditBThorFXTarget, '');
  TXFrmTools.SetValue(EditBThorFXOffset, '');
  TXFrmTools.SetValue(EditBThorFXGlowSize, 0);
  TXFrmTools.SetValue(EditBThorFXCoreSize, 0);
  TXFrmTools.SetValue(EditBThorFXVibrate, 0);
  TXFrmTools.SetValue(EditBThorFXInnerColor, '');
  TXFrmTools.SetValue(EditBThorFXOuterColor, '');
  TXFrmTools.SetValue(EditBThorFXCoreColor, '');
  TXFrmTools.SetValue(CheckBoxBThorFXCore, False);
  TXFrmTools.SetValue(CheckBoxBThorFXGlow, False);
  TXFrmTools.SetValue(EditBThorFXWildness, 0);
  TXFrmTools.SetValue(CheckBoxBThorFXZWrite, False);
  TXFrmTools.SetValue(CheckBoxBThorFXZTest, False);
  TXFrmTools.SetValue(EditBThorFXOnCalcPointState, '');
  TXFrmTools.SetValue(ComboBoxBThorFXCoreBlendingMode, -1);
  TXFrmTools.SetValue(ComboBoxBThorFXGlowBlendingMode, -1);
  TXFrmTools.SetValue(CheckBoxBFountainFXActived, False);
  TXFrmTools.SetValue(EditBFountainFXMaxParticles, 0);
  TXFrmTools.SetValue(EditBFountainFXAddPerTime, 0);
  TXFrmTools.SetValue(EditBFountainFXDelPerTime, 0);
  TXFrmTools.SetValue(EditBFountainFXVelocityMax, 0);
  TXFrmTools.SetValue(EditBFountainFXVelocityMin, 0);
  TXFrmTools.SetValue(EditBFountainFXAngleStartMax, 0);
  TXFrmTools.SetValue(EditBFountainFXAngleStartMin, 0);
  TXFrmTools.SetValue(EditBFountainFXFloor, 0);
  TXFrmTools.SetValue(EditBFountainFXPositionDispersion, 0);
  TXFrmTools.SetValue(EditBFountainFXPositionDispersionRange, '');
  TXFrmTools.SetValue(EditBFountainFXOffset, '');
  TXFrmTools.SetValue(EditBFountainFXScaleFactor, '');
  TXFrmTools.SetValue(EditBFountainFXDirection, '');
  TXFrmTools.SetValue(EditBFountainFXUp, '');
  TXFrmTools.SetValue(EditBFountainFXFountainSizeMin, 0);
  TXFrmTools.SetValue(EditBFountainFXFountainSizeMax, 0);
  TXFrmTools.SetValue(EditBFountainFXParticlesSizeMax, 0);
  TXFrmTools.SetValue(EditBFountainFXParticlesSizeMin, 0);
  TXFrmTools.SetValue(EditBFountainFXBoundingFactorMax, 0);
  TXFrmTools.SetValue(EditBFountainFXBoundingFactorMin, 0);
  TXFrmTools.SetValue(EditBFountainFXParticleMassMin, 0);
  TXFrmTools.SetValue(EditBFountainFXParticleMassMax, 0);
  TXFrmTools.SetValue(EditBFountainFXTimesFactorMin, 0);
  TXFrmTools.SetValue(EditBFountainFXTimesFactorMax, 0);
  TXFrmTools.SetValue(EditBFountainFXLifeFactorMin, 0);
  TXFrmTools.SetValue(EditBFountainFXLifeFactorMax, 0);
  TXFrmTools.SetValue(CheckBoxBFountainFXBounding, False);
  TXFrmTools.SetValue(EditBFountainFXColorStart, '');
  TXFrmTools.SetValue(EditBFountainFXColorEnd, '');
  TXFrmTools.SetValue(CheckBoxBFountainFXZWrite, False);
  TXFrmTools.SetValue(CheckBoxBFountainFXZTest, False);
  TXFrmTools.SetValue(ComboBoxBFountainFXBlendingMode, -1);
  TXFrmTools.SetValue(ComboBoxBFountainFXSpritesPerTexture, -1);
  TXFrmTools.SetValue(EditBFountainFXLibMaterialName, '');
  TXFrmTools.SetValue(EditBFountainFXGravity, 0);
  TXFrmTools.SetValue(EditBFountainFXStartScale, 0);
  TXFrmTools.SetValue(EditBFountainFXStopScale, 0);
  TXFrmTools.SetValue(EditBFountainFXPowerScale, 0);
  TXFrmTools.SetValue(EditBFountainFXPowerColor, 0);
  TXFrmTools.SetValue(EditBTrailFXVertLimit, 0);
  TXFrmTools.SetValue(EditBTrailFXTimeLimit, 0);
  TXFrmTools.SetValue(EditBTrailFXMinDistance, 0);
  TXFrmTools.SetValue(EditBTrailFXAlpha, 0);
  TXFrmTools.SetValue(CheckBoxBTrailFXAlphaFade, False);
  TXFrmTools.SetValue(EditBTrailFXUVScale, 0);
  TXFrmTools.SetValue(ComboBoxBTrailFXMarkStyle, -1);
  TXFrmTools.SetValue(EditBTrailFXMarkWidth, 0);
  TXFrmTools.SetValue(CheckBoxBTrailFXEnabled, False);
  TXFrmTools.SetValue(CheckBoxBTrailFXZWrite, False);
  TXFrmTools.SetValue(CheckBoxBTrailFXZTest, False);
  TXFrmTools.SetValue(EditBTrailFXLibMaterialName, '');
  TXFrmTools.SetValue(EditBTrailFXPosition, '');
  TXFrmTools.SetValue(EditBTrailFXDirection, '');
  TXFrmTools.SetValue(EditBTrailFXUp, '');
  TXFrmTools.SetValue(CheckBoxBTrailFXUVRepeat, False);
  TXFrmTools.SetValue(EditBAtmosphereFXSlices, 0);
  TXFrmTools.SetValue(EditBAtmosphereFXOpacity, 0);
  TXFrmTools.SetValue(EditBAtmosphereFXAtmosphereRadius, 0);
  TXFrmTools.SetValue(EditBAtmosphereFXPlanetRadius, 0);
  TXFrmTools.SetValue(EditBAtmosphereFXLowAtmColor, '');
  TXFrmTools.SetValue(EditBAtmosphereFXHighAtmColor, '');
  TXFrmTools.SetValue(ComboBoxBAtmosphereFXBlendingMode, -1);
  TXFrmTools.SetValue(EditBAtmosphereFXPosition, '');
  TXFrmTools.SetValue(CheckBoxBAtmosphereFXVisible, False);
  TXFrmTools.SetValue(EditBSpriteFXWidth, 0);
  TXFrmTools.SetValue(EditBSpriteFXHeight, 0);
  TXFrmTools.SetValue(EditBSpriteFXRotation, 0);
  TXFrmTools.SetValue(EditBSpriteFXAlphaChannel, 0);
  TXFrmTools.SetValue(CheckBoxBSpriteFXNoZWrite, False);
  TXFrmTools.SetValue(CheckBoxBSpriteFXNoZTest, False);
  TXFrmTools.SetValue(CheckBoxBSpriteFXMirrorU, False);
  TXFrmTools.SetValue(CheckBoxBSpriteFXMirrorV, False);
  TXFrmTools.SetValue(EditBSpriteFXStartColor, '');
  TXFrmTools.SetValue(EditBSpriteFXLifeColor, '');
  TXFrmTools.SetValue(EditBSpriteFXEndColor, '');
  TXFrmTools.SetValue(CheckBoxBSpriteFXUseLifeColor, False);
  TXFrmTools.SetValue(EditBSpriteFXLibMaterialName, '');
  TXFrmTools.SetValue(EditBSpriteFXStartTime, 0);
  TXFrmTools.SetValue(EditBSpriteFXLifeTime, 0);
  TXFrmTools.SetValue(EditBSpriteFXEndTime, 0);
  TXFrmTools.SetValue(EditBSpriteFXOnEndTimeState, '');
  TXFrmTools.SetValue(CheckBoxBSpriteFXOnEndTimeFree, False);
  TXFrmTools.SetValue(CheckBoxBSpriteFXTimeLoop, False);
  TXFrmTools.SetValue(CheckBoxBSpriteFXTimeLoopBackward, False);
  TXFrmTools.SetValue(CheckBoxBSpriteFXTimeBounceBackward, False);
  TXFrmTools.SetValue(EditBSpriteFXPosition, '');
  TXFrmTools.SetValue(EditBSpriteFXScale, '');
  TXFrmTools.SetValue(EditBSpriteFXDirection, '');
  TXFrmTools.SetValue(EditBSpriteFXUp, '');
  TXFrmTools.SetValue(CheckBoxBSpriteFXVisible, False);
  TXFrmTools.SetValue(EditBSpriteFXStartPower, 0);
  TXFrmTools.SetValue(EditBSpriteFXEndPower, 0);
  TXFrmTools.SetValue(EditBSpriteFXTurn, 0);
  TXFrmTools.SetValue(EditBSpriteFXStartScale, 0);
  TXFrmTools.SetValue(EditBSpriteFXEndScale, 0);
  TXFrmTools.SetValue(EditBSpriteFXStartRotation, 0);
  TXFrmTools.SetValue(EditBSpriteFXEndRotation, 0);
  TXFrmTools.SetValue(EditBSpriteFXSleepTime, 0);
  TXFrmTools.SetValue(EditBSpriteFXBirthTime, 0);
  TXFrmTools.SetValue(CheckBoxBSpriteFXLerpScale, False);
  TXFrmTools.SetValue(CheckBoxBSpriteFXLerpRotation, False);
  TXFrmTools.SetValue(CheckBoxBSpriteFXLerpPosition, False);
  TXFrmTools.SetValue(EditBSpriteFXStartPosition, '');
  TXFrmTools.SetValue(EditBSpriteFXEndPosition, '');
  TXFrmTools.SetValue(CheckBoxBSpriteFXLerpAround, False);
  TXFrmTools.SetValue(EditBSpriteFXTexScale, '');
  TXFrmTools.SetValue(EditBSpriteFXTexScroll, '');
  TXFrmTools.SetValue(EditBSpriteFXTexOffset, '');
  TXFrmTools.SetValue(EditBSpriteFXTurnTime, 0);
  TXFrmTools.SetValue(EditBSpriteFXScrollTime, 0);
  TXFrmTools.SetValue(EditBSpriteFXAlphaStartFactor, 0);
  TXFrmTools.SetValue(EditBSpriteFXAlphaEndFactor, 0);
  TXFrmTools.SetValue(EditBSpriteFXAlphaTime, 0);
  TXFrmTools.SetValue(EditBSpriteFXAlphaDelta, 0);
  TXFrmTools.SetValue(EditBSpriteFXAlphaPower, 0);
  TXFrmTools.SetValue(CheckBoxBSpriteFXEnabled, False);
  TXFrmTools.SetValue(CheckBoxBSpriteFXAlphaReset, False);
  TXFrmTools.SetValue(CheckBoxBSpriteFXAlphaDisabled, False);
  TXFrmTools.SetValue(CheckBoxBSpriteFXAlphaInvisible, False);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsCurrentFrame, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsStartFrame, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsEndFrame, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFrameWidth, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFrameHeight, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsLibMaterialName, '');
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesOffsetX, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesOffsetY, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesWidth, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesHeight, 0);
  TXFrmTools.SetValue(ComboBoxBAnimatedSpriteFXAnimationsDimensions, -1);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsInterval, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFrameRate, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsMarginsLeft, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsMarginsTop, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsMarginsRight, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsMarginsBottom, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsImageWidth, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsImageHeight, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXInterval, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationIndex, 0);
  TXFrmTools.SetValue(ComboBoxBAnimatedSpriteFXAnimationMode, -1);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXPixelRatio, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXRotation, 0);
  TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXMirrorU, False);
  TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXMirrorV, False);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXFrameRate, False);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXPosition, '');
  TXFrmTools.SetValue(EditBAnimatedSpriteFXScale, '');
  TXFrmTools.SetValue(EditBAnimatedSpriteFXDirection, '');
  TXFrmTools.SetValue(EditBAnimatedSpriteFXUp, '');
  TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXVisible, False);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXOnFrameState, '');
  TXFrmTools.SetValue(EditBAnimatedSpriteFXOnEndFrameState, '');
  TXFrmTools.SetValue(EditBAnimatedSpriteFXOnStartFrameState, '');
  TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXNoZWrite, False);
  TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXNoZTest, False);
  TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXUseLifeColor, False);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXStartColor, '');
  TXFrmTools.SetValue(EditBAnimatedSpriteFXStartTime, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXLifeColor, '');
  TXFrmTools.SetValue(EditBAnimatedSpriteFXLifeTime, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXEndColor, '');
  TXFrmTools.SetValue(EditBAnimatedSpriteFXEndTime, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXOnEndTimeState, '');
  TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXTimeLoop, False);
  TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXOnEndTimeFree, False);
  ListBoxBAnimatedSpriteFXAnimations.Clear;
  ListBoxBAnimatedSpriteFXAnimationsFrames.Clear;
  TXFrmTools.SetValue(EditBAnimatedSpriteFXStartPower, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXEndPower, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXTurn, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXStartScale, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXEndScale, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXStartRotation, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXEndRotation, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXSleepTime, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXBirthTime, 0);
  TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXLerpScale, False);
  TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXLerpRotation, False);
  TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXLerpPosition, False);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXStartPosition, '');
  TXFrmTools.SetValue(EditBAnimatedSpriteFXEndPosition, '');
  TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXLerpAround, False);
  TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXTimeLoopBackward, False);
  TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXTimeBounceBackward, False);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXTurnTime, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAlphaStartFactor, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAlphaEndFactor, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAlphaTime, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAlphaDelta, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAlphaPower, 0);
  TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXEnabled, False);
  TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXAlphaReset, False);
  TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXAlphaDisabled, False);
  TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXAlphaInvisible, False);
  TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXAxisAligned, False);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAxisAlignedX, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAxisAlignedY, 1);
  TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXAxisAlignedToCamera, True);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAxisAlignedToCamDir, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAxisAlignedToCamRot, '');
end;

procedure TFormPFXSourceEditor.FillGroupBoxPFXLibSource;
var
  I: Integer;
  BlendingMode: TBlendingMode;
  N: Integer;
  Animation: TSpriteAnimation;
  Frame: TSpriteAnimFrame;
  ManagerName: string;
begin
  if ObjectEffect <> nil then
  begin
    ManagerName := '';
    if IsSelectedPFXLibSource then
    begin
      EditLibSourceID.Enabled := True;
      TXFrmTools.SetValue(EditLibSourceID, SelectedPFXLibSource.LibSourceID);
      TXFrmTools.SetValue(EditLibSourceName, SelectedPFXLibSource.LibSourceName);
    end
    else
    begin
      EditLibSourceID.Enabled := False;
      TXFrmTools.SetValue(EditLibSourceID, '');
      TXFrmTools.SetValue(EditLibSourceName, ObjectEffect.Name);
    end;
    ComboBoxLibManager.Clear;
    if IsSelectedPFXLibSource then
    begin
      ComboBoxLibManager.Enabled := True;
      N := PFXSourceLibrary.PFXCollection.Count;
      for I := 0 to N - 1 do
        ComboBoxLibManager.Items.Add(PFXSourceLibrary.PFXCollection[I].Name);
      if SelectedPFXLibSource.PFXItem <> nil then
        TXFrmTools.SetValue(ComboBoxLibManager, SelectedPFXLibSource.PFXItem.Index)
      else
        TXFrmTools.SetValue(ComboBoxLibManager, -1);
    end
    else
    begin
      ComboBoxLibManager.Enabled := False;
      TXFrmTools.SetValue(ComboBoxLibManager, -1);
    end;
    if (ObjectEffect is TOSWSourcePFXEffect) then
    begin
      TXFrmTools.SetValue(EditSrcInitialVelocity, TOSWSourcePFXEffect(ObjectEffect).InitialVelocity.AsString);
      TXFrmTools.SetValue(EditSrcVelocityDispersion, TOSWSourcePFXEffect(ObjectEffect).VelocityDispersion, '%0.4f');
      TXFrmTools.SetValue(EditSrcInitialPosition, TOSWSourcePFXEffect(ObjectEffect).InitialPosition.AsString);
      TXFrmTools.SetValue(EditSrcPositionDispersion, TOSWSourcePFXEffect(ObjectEffect).PositionDispersion, '%0.4f');
      TXFrmTools.SetValue(EditSrcPositionDispersionRange,
        TOSWSourcePFXEffect(ObjectEffect).PositionDispersionRange.AsString);
      TXFrmTools.SetValue(EditSrcParticleInterval, TOSWSourcePFXEffect(ObjectEffect).ParticleInterval, '%0.4f');
      TXFrmTools.SetValue(ComboBoxSrcVelocityMode, Ord(TOSWSourcePFXEffect(ObjectEffect).VelocityMode));
      TXFrmTools.SetValue(ComboBoxSrcDispersionMode, Ord(TOSWSourcePFXEffect(ObjectEffect).DispersionMode));
      TXFrmTools.SetValue(EditSrcRotationDispersion, TOSWSourcePFXEffect(ObjectEffect).RotationDispersion, '%0.4f');
      TXFrmTools.SetValue(CheckBoxSrcEnabled, TOSWSourcePFXEffect(ObjectEffect).Enabled);
      TXFrmTools.SetValue(CheckBoxSrcDisabledIfOwnerInvisible,
        TOSWSourcePFXEffect(ObjectEffect).DisabledIfOwnerInvisible);
      TXFrmTools.SetValue(EditSrcEffectScale, TOSWSourcePFXEffect(ObjectEffect).EffectScale, '%0.4f');
      TXFrmTools.SetValue(EditSrcLifeTime, TOSWSourcePFXEffect(ObjectEffect).LifeTime, '%0.4f');
      TXFrmTools.SetValue(ComboBoxSrcProgressMode, Ord(TOSWSourcePFXEffect(ObjectEffect).ProgressMode));
      TXFrmTools.SetValue(ComboBoxSrcPositionMode, Ord(TOSWSourcePFXEffect(ObjectEffect).PositionMode));
      TXFrmTools.SetValue(EditSrcExpNumbParticles, TOSWSourcePFXEffect(ObjectEffect).ExpNumbParticles);
      TXFrmTools.SetValue(EditSrcMinExpInitSpeed, TOSWSourcePFXEffect(ObjectEffect).MinExpInitSpeed, '%0.4f');
      TXFrmTools.SetValue(EditSrcMaxExpInitSpeed, TOSWSourcePFXEffect(ObjectEffect).MaxExpInitSpeed, '%0.4f');
      TXFrmTools.SetValue(EditSrcSleepTime, TOSWSourcePFXEffect(ObjectEffect).SleepTime, '%0.4f');
      if TOSWSourcePFXEffect(ObjectEffect).Manager <> nil then
        ManagerName := TOSWSourcePFXEffect(ObjectEffect).Manager.ManagerName;
    end;
    if (ObjectEffect is TOSWBThorFX) then
    begin
      TXFrmTools.SetValue(EditBThorFXTarget, TOSWBThorFX(ObjectEffect).Target.AsString);
      TXFrmTools.SetValue(EditBThorFXOffset, TOSWBThorFX(ObjectEffect).Offset.AsString);
      TXFrmTools.SetValue(EditBThorFXGlowSize, TOSWBThorFX(ObjectEffect).GlowSize, '%0.4f');
      TXFrmTools.SetValue(EditBThorFXCoreSize, TOSWBThorFX(ObjectEffect).CoreSize, '%0.4f');
      TXFrmTools.SetValue(EditBThorFXVibrate, TOSWBThorFX(ObjectEffect).Vibrate, '%0.4f');
      TXFrmTools.SetValue(EditBThorFXInnerColor, TOSWBThorFX(ObjectEffect).InnerColor.AsString);
      TXFrmTools.SetValue(EditBThorFXOuterColor, TOSWBThorFX(ObjectEffect).OuterColor.AsString);
      TXFrmTools.SetValue(EditBThorFXCoreColor, TOSWBThorFX(ObjectEffect).CoreColor.AsString);
      TXFrmTools.SetValue(CheckBoxBThorFXCore, TOSWBThorFX(ObjectEffect).Core);
      TXFrmTools.SetValue(CheckBoxBThorFXGlow, TOSWBThorFX(ObjectEffect).Glow);
      TXFrmTools.SetValue(EditBThorFXWildness, TOSWBThorFX(ObjectEffect).Wildness, '%0.4f');
      TXFrmTools.SetValue(CheckBoxBThorFXZWrite, TOSWBThorFX(ObjectEffect).ZWrite);
      TXFrmTools.SetValue(CheckBoxBThorFXZTest, TOSWBThorFX(ObjectEffect).ZTest);
      TXFrmTools.SetValue(EditBThorFXOnCalcPointState, TOSWBThorFX(ObjectEffect).OnCalcPointState);
      ComboBoxBThorFXCoreBlendingMode.Items.Clear;
      ComboBoxBThorFXGlowBlendingMode.Items.Clear;
      for BlendingMode := Low(TBlendingMode) to High(TBlendingMode) do
      begin
        ComboBoxBThorFXCoreBlendingMode.Items.Add(ctBlendingMode[BlendingMode]);
        ComboBoxBThorFXGlowBlendingMode.Items.Add(ctBlendingMode[BlendingMode]);
      end;
      TXFrmTools.SetValue(ComboBoxBThorFXCoreBlendingMode, Ord(TOSWBThorFX(ObjectEffect).CoreBlendingMode));
      TXFrmTools.SetValue(ComboBoxBThorFXGlowBlendingMode, Ord(TOSWBThorFX(ObjectEffect).GlowBlendingMode));
      if TOSWBThorFX(ObjectEffect).Manager <> nil then
        ManagerName := TOSWBThorFX(ObjectEffect).Manager.ManagerName;
    end;
    if (ObjectEffect is TOSWBFountainFX) then
    begin
      TXFrmTools.SetValue(CheckBoxBFountainFXActived, TOSWBFountainFX(ObjectEffect).Actived);
      TXFrmTools.SetValue(EditBFountainFXMaxParticles, TOSWBFountainFX(ObjectEffect).MaxParticles);
      TXFrmTools.SetValue(EditBFountainFXAddPerTime, TOSWBFountainFX(ObjectEffect).AddPerTime);
      TXFrmTools.SetValue(EditBFountainFXDelPerTime, TOSWBFountainFX(ObjectEffect).DelPerTime);
      TXFrmTools.SetValue(EditBFountainFXVelocityMax, TOSWBFountainFX(ObjectEffect).VelocityMax);
      TXFrmTools.SetValue(EditBFountainFXVelocityMin, TOSWBFountainFX(ObjectEffect).VelocityMin);
      TXFrmTools.SetValue(EditBFountainFXAngleStartMax, TOSWBFountainFX(ObjectEffect).AngleStartMax);
      TXFrmTools.SetValue(EditBFountainFXAngleStartMin, TOSWBFountainFX(ObjectEffect).AngleStartMin);
      TXFrmTools.SetValue(EditBFountainFXFloor, TOSWBFountainFX(ObjectEffect).Floor, '%0.4f');
      TXFrmTools.SetValue(EditBFountainFXPositionDispersion, TOSWBFountainFX(ObjectEffect).PositionDispersion,
        '%0.4f');
      TXFrmTools.SetValue(EditBFountainFXPositionDispersionRange, Format('(%g; %g; %g)',
        [TOSWBFountainFX(ObjectEffect).PositionDispersionRange[0],
        TOSWBFountainFX(ObjectEffect).PositionDispersionRange[1],
        TOSWBFountainFX(ObjectEffect).PositionDispersionRange[2]]));
      TXFrmTools.SetValue(EditBFountainFXOffset, Format('(%g; %g; %g)', [TOSWBFountainFX(ObjectEffect).Offset[0],
        TOSWBFountainFX(ObjectEffect).Offset[1], TOSWBFountainFX(ObjectEffect).Offset[2]]));
      TXFrmTools.SetValue(EditBFountainFXScaleFactor, Format('(%g; %g; %g)',
        [TOSWBFountainFX(ObjectEffect).ScaleFactor[0], TOSWBFountainFX(ObjectEffect).ScaleFactor[1],
        TOSWBFountainFX(ObjectEffect).ScaleFactor[2]]));
      TXFrmTools.SetValue(EditBFountainFXDirection, Format('(%g; %g; %g)',
        [TOSWBFountainFX(ObjectEffect).Direction[0], TOSWBFountainFX(ObjectEffect).Direction[1],
        TOSWBFountainFX(ObjectEffect).Direction[2]]));
      TXFrmTools.SetValue(EditBFountainFXUp, Format('(%g; %g; %g)', [TOSWBFountainFX(ObjectEffect).Up[0],
        TOSWBFountainFX(ObjectEffect).Up[1], TOSWBFountainFX(ObjectEffect).Up[2]]));
      TXFrmTools.SetValue(EditBFountainFXFountainSizeMin, TOSWBFountainFX(ObjectEffect).FountainSizeMin, '%0.4f');
      TXFrmTools.SetValue(EditBFountainFXFountainSizeMax, TOSWBFountainFX(ObjectEffect).FountainSizeMax, '%0.4f');
      TXFrmTools.SetValue(EditBFountainFXParticlesSizeMax, TOSWBFountainFX(ObjectEffect).ParticlesSizeMax);
      TXFrmTools.SetValue(EditBFountainFXParticlesSizeMin, TOSWBFountainFX(ObjectEffect).ParticlesSizeMin);
      TXFrmTools.SetValue(EditBFountainFXBoundingFactorMax, TOSWBFountainFX(ObjectEffect).BoundingFactorMax, '%0.4f');
      TXFrmTools.SetValue(EditBFountainFXBoundingFactorMin, TOSWBFountainFX(ObjectEffect).BoundingFactorMin, '%0.4f');
      TXFrmTools.SetValue(EditBFountainFXParticleMassMin, TOSWBFountainFX(ObjectEffect).ParticleMassMin, '%0.4f');
      TXFrmTools.SetValue(EditBFountainFXParticleMassMax, TOSWBFountainFX(ObjectEffect).ParticleMassMax, '%0.4f');
      TXFrmTools.SetValue(EditBFountainFXTimesFactorMin, TOSWBFountainFX(ObjectEffect).TimesFactorMin, '%0.4f');
      TXFrmTools.SetValue(EditBFountainFXTimesFactorMax, TOSWBFountainFX(ObjectEffect).TimesFactorMax, '%0.4f');
      TXFrmTools.SetValue(EditBFountainFXLifeFactorMin, TOSWBFountainFX(ObjectEffect).LifeFactorMin, '%0.4f');
      TXFrmTools.SetValue(EditBFountainFXLifeFactorMax, TOSWBFountainFX(ObjectEffect).LifeFactorMax, '%0.4f');
      TXFrmTools.SetValue(CheckBoxBFountainFXBounding, TOSWBFountainFX(ObjectEffect).Bounding);
      TXFrmTools.SetValue(EditBFountainFXColorStart, Format('(%g; %g; %g; %g)',
        [TOSWBFountainFX(ObjectEffect).ColorStart[0], TOSWBFountainFX(ObjectEffect).ColorStart[1],
        TOSWBFountainFX(ObjectEffect).ColorStart[2], TOSWBFountainFX(ObjectEffect).ColorStart[3]]));
      TXFrmTools.SetValue(EditBFountainFXColorEnd, Format('(%g; %g; %g; %g)',
        [TOSWBFountainFX(ObjectEffect).ColorEnd[0], TOSWBFountainFX(ObjectEffect).ColorEnd[1],
        TOSWBFountainFX(ObjectEffect).ColorStart[2], TOSWBFountainFX(ObjectEffect).ColorStart[3]]));
      TXFrmTools.SetValue(CheckBoxBFountainFXZWrite, TOSWBFountainFX(ObjectEffect).ZWrite);
      TXFrmTools.SetValue(CheckBoxBFountainFXZTest, TOSWBFountainFX(ObjectEffect).ZTest);
      TXFrmTools.SetValue(ComboBoxBFountainFXBlendingMode, Ord(TOSWBFountainFX(ObjectEffect).BlendingMode));
      TXFrmTools.SetValue(ComboBoxBFountainFXSpritesPerTexture, Ord(TOSWBFountainFX(ObjectEffect).SpritesPerTexture));
      TXFrmTools.SetValue(EditBFountainFXLibMaterialName, TOSWBFountainFX(ObjectEffect).LibMaterialName);
      TXFrmTools.SetValue(EditBFountainFXGravity, TOSWBFountainFX(ObjectEffect).Gravity, '%0.4f');
      TXFrmTools.SetValue(EditBFountainFXStartScale, TOSWBFountainFX(ObjectEffect).StartScale, '%0.4f');
      TXFrmTools.SetValue(EditBFountainFXStopScale, TOSWBFountainFX(ObjectEffect).StopScale, '%0.4f');
      TXFrmTools.SetValue(EditBFountainFXPowerScale, TOSWBFountainFX(ObjectEffect).PowerScale, '%0.4f');
      TXFrmTools.SetValue(EditBFountainFXPowerColor, TOSWBFountainFX(ObjectEffect).PowerColor, '%0.4f');
      if TOSWBFountainFX(ObjectEffect).Manager <> nil then
        ManagerName := TOSWBFountainFX(ObjectEffect).Manager.ManagerName;
    end;
    if (ObjectEffect is TOSWBTrailFX) then
    begin
      TXFrmTools.SetValue(EditBTrailFXVertLimit, TOSWBTrailFX(ObjectEffect).Trail.VertLimit);
      TXFrmTools.SetValue(EditBTrailFXTimeLimit, TOSWBTrailFX(ObjectEffect).Trail.TimeLimit, '%0.4f');
      TXFrmTools.SetValue(EditBTrailFXMinDistance, TOSWBTrailFX(ObjectEffect).Trail.MinDistance, '%0.4f');
      TXFrmTools.SetValue(EditBTrailFXAlpha, TOSWBTrailFX(ObjectEffect).Trail.Alpha, '%0.4f');
      TXFrmTools.SetValue(CheckBoxBTrailFXAlphaFade, TOSWBTrailFX(ObjectEffect).Trail.AlphaFade);
      TXFrmTools.SetValue(EditBTrailFXUVScale, TOSWBTrailFX(ObjectEffect).Trail.UVScale, '%0.4f');
      TXFrmTools.SetValue(ComboBoxBTrailFXMarkStyle, Ord(TOSWBTrailFX(ObjectEffect).Trail.MarkStyle));
      TXFrmTools.SetValue(EditBTrailFXMarkWidth, TOSWBTrailFX(ObjectEffect).Trail.MarkWidth, '%0.4f');
      TXFrmTools.SetValue(CheckBoxBTrailFXEnabled, TOSWBTrailFX(ObjectEffect).Trail.Enabled);
      TXFrmTools.SetValue(CheckBoxBTrailFXZWrite, TOSWBTrailFX(ObjectEffect).Trail.ZWrite);
      TXFrmTools.SetValue(CheckBoxBTrailFXZTest, TOSWBTrailFX(ObjectEffect).Trail.ZTest);
      TXFrmTools.SetValue(EditBTrailFXLibMaterialName, TOSWBTrailFX(ObjectEffect).Trail.Material.LibMaterialName);
      TXFrmTools.SetValue(EditBTrailFXPosition, Format('(%g; %g; %g)', [TOSWBTrailFX(ObjectEffect).Trail.Position.X,
        TOSWBTrailFX(ObjectEffect).Trail.Position.Y, TOSWBTrailFX(ObjectEffect).Trail.Position.Z]));
      TXFrmTools.SetValue(EditBTrailFXDirection, Format('(%g; %g; %g)',
        [TOSWBTrailFX(ObjectEffect).Trail.Direction.X, TOSWBTrailFX(ObjectEffect).Trail.Direction.Y,
        TOSWBTrailFX(ObjectEffect).Trail.Direction.Z]));
      TXFrmTools.SetValue(EditBTrailFXUp, Format('(%g; %g; %g)', [TOSWBTrailFX(ObjectEffect).Trail.Up.X,
        TOSWBTrailFX(ObjectEffect).Trail.Up.Y, TOSWBTrailFX(ObjectEffect).Trail.Up.Z]));
      TXFrmTools.SetValue(CheckBoxBTrailFXUVRepeat, TOSWBTrailFX(ObjectEffect).Trail.UVRepeat);
      if TOSWBTrailFX(ObjectEffect).Manager <> nil then
        ManagerName := TOSWBTrailFX(ObjectEffect).Manager.ManagerName;
    end;
    if (ObjectEffect is TOSWBAtmosphereFX) then
    begin
      TXFrmTools.SetValue(EditBAtmosphereFXSlices, TOSWBAtmosphereFX(ObjectEffect).Atmosphere.Slices);
      TXFrmTools.SetValue(EditBAtmosphereFXOpacity, TOSWBAtmosphereFX(ObjectEffect).Atmosphere.Opacity, '%0.4f');
      TXFrmTools.SetValue(EditBAtmosphereFXAtmosphereRadius,
        TOSWBAtmosphereFX(ObjectEffect).Atmosphere.AtmosphereRadius, '%0.4f');
      TXFrmTools.SetValue(EditBAtmosphereFXPlanetRadius, TOSWBAtmosphereFX(ObjectEffect).Atmosphere.PlanetRadius,
        '%0.4f');
      TXFrmTools.SetValue(EditBAtmosphereFXLowAtmColor, Format('(%g; %g; %g; %g)',
        [TOSWBAtmosphereFX(ObjectEffect).Atmosphere.LowAtmColor.Color[0],
        TOSWBAtmosphereFX(ObjectEffect).Atmosphere.LowAtmColor.Color[1],
        TOSWBAtmosphereFX(ObjectEffect).Atmosphere.LowAtmColor.Color[2],
        TOSWBAtmosphereFX(ObjectEffect).Atmosphere.LowAtmColor.Color[3]]));
      TXFrmTools.SetValue(EditBAtmosphereFXHighAtmColor, Format('(%g; %g; %g; %g)',
        [TOSWBAtmosphereFX(ObjectEffect).Atmosphere.HighAtmColor.Color[0],
        TOSWBAtmosphereFX(ObjectEffect).Atmosphere.HighAtmColor.Color[1],
        TOSWBAtmosphereFX(ObjectEffect).Atmosphere.HighAtmColor.Color[2],
        TOSWBAtmosphereFX(ObjectEffect).Atmosphere.HighAtmColor.Color[3]]));
      TXFrmTools.SetValue(ComboBoxBAtmosphereFXBlendingMode,
        Ord(TOSWBAtmosphereFX(ObjectEffect).Atmosphere.BlendingMode));
      TXFrmTools.SetValue(EditBAtmosphereFXPosition, Format('(%g; %g; %g)',
        [TOSWBAtmosphereFX(ObjectEffect).Atmosphere.Position.X,
        TOSWBAtmosphereFX(ObjectEffect).Atmosphere.Position.Y,
        TOSWBAtmosphereFX(ObjectEffect).Atmosphere.Position.Z]));
      TXFrmTools.SetValue(CheckBoxBAtmosphereFXVisible, TOSWBAtmosphereFX(ObjectEffect).Atmosphere.Visible);
      if TOSWBAtmosphereFX(ObjectEffect).Manager <> nil then
        ManagerName := TOSWBAtmosphereFX(ObjectEffect).Manager.ManagerName;
    end;
    if (ObjectEffect is TOSWBSpriteFX) then
    begin
      TXFrmTools.SetValue(EditBSpriteFXWidth, TOSWBSpriteFX(ObjectEffect).Sprite.Width, '%0.4f');
      TXFrmTools.SetValue(EditBSpriteFXHeight, TOSWBSpriteFX(ObjectEffect).Sprite.Height, '%0.4f');
      TXFrmTools.SetValue(EditBSpriteFXRotation, TOSWBSpriteFX(ObjectEffect).Sprite.Rotation, '%0.4f');
      TXFrmTools.SetValue(EditBSpriteFXAlphaChannel, TOSWBSpriteFX(ObjectEffect).Sprite.AlphaChannel, '%0.4f');
      TXFrmTools.SetValue(CheckBoxBSpriteFXNoZWrite, TOSWBSpriteFX(ObjectEffect).Sprite.NoZWrite);
      TXFrmTools.SetValue(CheckBoxBSpriteFXNoZTest, TOSWBSpriteFX(ObjectEffect).Sprite.NoZTest);
      TXFrmTools.SetValue(CheckBoxBSpriteFXMirrorU, TOSWBSpriteFX(ObjectEffect).Sprite.MirrorU);
      TXFrmTools.SetValue(CheckBoxBSpriteFXMirrorV, TOSWBSpriteFX(ObjectEffect).Sprite.MirrorV);
      TXFrmTools.SetValue(EditBSpriteFXStartColor, Format('(%g; %g; %g; %g)',
        [TOSWBSpriteFX(ObjectEffect).Sprite.StartColor.Color[0],
        TOSWBSpriteFX(ObjectEffect).Sprite.StartColor.Color[1],
        TOSWBSpriteFX(ObjectEffect).Sprite.StartColor.Color[2],
        TOSWBSpriteFX(ObjectEffect).Sprite.StartColor.Color[3]]));
      TXFrmTools.SetValue(EditBSpriteFXLifeColor, Format('(%g; %g; %g; %g)',
        [TOSWBSpriteFX(ObjectEffect).Sprite.LifeColor.Color[0],
        TOSWBSpriteFX(ObjectEffect).Sprite.LifeColor.Color[1], TOSWBSpriteFX(ObjectEffect).Sprite.LifeColor.Color[2],
        TOSWBSpriteFX(ObjectEffect).Sprite.LifeColor.Color[3]]));
      TXFrmTools.SetValue(EditBSpriteFXEndColor, Format('(%g; %g; %g; %g)',
        [TOSWBSpriteFX(ObjectEffect).Sprite.EndColor.Color[0], TOSWBSpriteFX(ObjectEffect).Sprite.EndColor.Color[1],
        TOSWBSpriteFX(ObjectEffect).Sprite.EndColor.Color[2], TOSWBSpriteFX(ObjectEffect).Sprite.EndColor.Color[3]]));
      TXFrmTools.SetValue(CheckBoxBSpriteFXUseLifeColor, TOSWBSpriteFX(ObjectEffect).Sprite.UseLifeColor);
      TXFrmTools.SetValue(EditBSpriteFXLibMaterialName, TOSWBSpriteFX(ObjectEffect).Sprite.Material.LibMaterialName);
      TXFrmTools.SetValue(EditBSpriteFXStartTime, TOSWBSpriteFX(ObjectEffect).Sprite.StartTime, '%0.4f');
      TXFrmTools.SetValue(EditBSpriteFXLifeTime, TOSWBSpriteFX(ObjectEffect).Sprite.LifeTime, '%0.4f');
      TXFrmTools.SetValue(EditBSpriteFXEndTime, TOSWBSpriteFX(ObjectEffect).Sprite.EndTime, '%0.4f');
      TXFrmTools.SetValue(EditBSpriteFXOnEndTimeState, TOSWBSpriteFX(ObjectEffect).OnEndTimeState);
      TXFrmTools.SetValue(CheckBoxBSpriteFXOnEndTimeFree, TOSWBSpriteFX(ObjectEffect).OnEndTimeFree);
      TXFrmTools.SetValue(CheckBoxBSpriteFXTimeLoop, TOSWBSpriteFX(ObjectEffect).Sprite.TimeLoop);
      TXFrmTools.SetValue(CheckBoxBSpriteFXTimeLoopBackward, TOSWBSpriteFX(ObjectEffect).Sprite.TimeLoopBackward);
      TXFrmTools.SetValue(CheckBoxBSpriteFXTimeBounceBackward, TOSWBSpriteFX(ObjectEffect).Sprite.TimeBounceBackward);
      TXFrmTools.SetValue(EditBSpriteFXPosition, Format('(%g; %g; %g)',
        [TOSWBSpriteFX(ObjectEffect).Sprite.Position.X, TOSWBSpriteFX(ObjectEffect).Sprite.Position.Y,
        TOSWBSpriteFX(ObjectEffect).Sprite.Position.Z]));
      TXFrmTools.SetValue(EditBSpriteFXScale, Format('(%g; %g; %g)', [TOSWBSpriteFX(ObjectEffect).Sprite.Scale.X,
        TOSWBSpriteFX(ObjectEffect).Sprite.Scale.Y, TOSWBSpriteFX(ObjectEffect).Sprite.Scale.Z]));
      TXFrmTools.SetValue(EditBSpriteFXDirection, Format('(%g; %g; %g)',
        [TOSWBSpriteFX(ObjectEffect).Sprite.Direction.X, TOSWBSpriteFX(ObjectEffect).Sprite.Direction.Y,
        TOSWBSpriteFX(ObjectEffect).Sprite.Direction.Z]));
      TXFrmTools.SetValue(EditBSpriteFXUp, Format('(%g; %g; %g)', [TOSWBSpriteFX(ObjectEffect).Sprite.Up.X,
        TOSWBSpriteFX(ObjectEffect).Sprite.Up.Y, TOSWBSpriteFX(ObjectEffect).Sprite.Up.Z]));
      TXFrmTools.SetValue(CheckBoxBSpriteFXVisible, TOSWBSpriteFX(ObjectEffect).Sprite.Visible);
      TXFrmTools.SetValue(EditBSpriteFXStartPower, TOSWBSpriteFX(ObjectEffect).Sprite.StartPower, '%0.4f');
      TXFrmTools.SetValue(EditBSpriteFXEndPower, TOSWBSpriteFX(ObjectEffect).Sprite.EndPower, '%0.4f');
      TXFrmTools.SetValue(EditBSpriteFXTurn, TOSWBSpriteFX(ObjectEffect).Sprite.Turn, '%0.4f');
      TXFrmTools.SetValue(EditBSpriteFXStartScale, TOSWBSpriteFX(ObjectEffect).Sprite.StartScale, '%0.4f');
      TXFrmTools.SetValue(EditBSpriteFXEndScale, TOSWBSpriteFX(ObjectEffect).Sprite.EndScale, '%0.4f');
      TXFrmTools.SetValue(EditBSpriteFXStartRotation, TOSWBSpriteFX(ObjectEffect).Sprite.StartRotation, '%0.4f');
      TXFrmTools.SetValue(EditBSpriteFXEndRotation, TOSWBSpriteFX(ObjectEffect).Sprite.EndRotation, '%0.4f');
      TXFrmTools.SetValue(EditBSpriteFXSleepTime, TOSWBSpriteFX(ObjectEffect).Sprite.SleepTime, '%0.4f');
      TXFrmTools.SetValue(EditBSpriteFXBirthTime, TOSWBSpriteFX(ObjectEffect).Sprite.BirthTime, '%0.4f');
      TXFrmTools.SetValue(CheckBoxBSpriteFXLerpScale, TOSWBSpriteFX(ObjectEffect).Sprite.LerpScale);
      TXFrmTools.SetValue(CheckBoxBSpriteFXLerpRotation, TOSWBSpriteFX(ObjectEffect).Sprite.LerpRotation);
      TXFrmTools.SetValue(CheckBoxBSpriteFXLerpPosition, TOSWBSpriteFX(ObjectEffect).Sprite.UseOffset);
      TXFrmTools.SetValue(EditBSpriteFXStartPosition, Format('(%g; %g; %g)',
        [TOSWBSpriteFX(ObjectEffect).Sprite.StartOffset[0], TOSWBSpriteFX(ObjectEffect).Sprite.StartOffset[1],
        TOSWBSpriteFX(ObjectEffect).Sprite.StartOffset[2]]));
      TXFrmTools.SetValue(EditBSpriteFXEndPosition, Format('(%g; %g; %g)',
        [TOSWBSpriteFX(ObjectEffect).Sprite.EndOffset[0], TOSWBSpriteFX(ObjectEffect).Sprite.EndOffset[1],
        TOSWBSpriteFX(ObjectEffect).Sprite.EndOffset[2]]));
      TXFrmTools.SetValue(CheckBoxBSpriteFXLerpAround, TOSWBSpriteFX(ObjectEffect).Sprite.OffsetAfterRotation);
      TXFrmTools.SetValue(EditBSpriteFXTexScale, Format('(%g; %g; %g)',
        [TOSWBSpriteFX(ObjectEffect).Sprite.TexScale[0], TOSWBSpriteFX(ObjectEffect).Sprite.TexScale[1],
        TOSWBSpriteFX(ObjectEffect).Sprite.TexScale[2]]));
      TXFrmTools.SetValue(EditBSpriteFXTexScroll, Format('(%g; %g; %g)',
        [TOSWBSpriteFX(ObjectEffect).Sprite.TexScroll[0], TOSWBSpriteFX(ObjectEffect).Sprite.TexScroll[1],
        TOSWBSpriteFX(ObjectEffect).Sprite.TexScroll[2]]));
      TXFrmTools.SetValue(EditBSpriteFXTexOffset, Format('(%g; %g; %g)',
        [TOSWBSpriteFX(ObjectEffect).Sprite.TexOffset[0], TOSWBSpriteFX(ObjectEffect).Sprite.TexOffset[1],
        TOSWBSpriteFX(ObjectEffect).Sprite.TexOffset[2]]));
      TXFrmTools.SetValue(EditBSpriteFXTurnTime, TOSWBSpriteFX(ObjectEffect).Sprite.TurnTime, '%0.4f');
      TXFrmTools.SetValue(EditBSpriteFXScrollTime, TOSWBSpriteFX(ObjectEffect).Sprite.ScrollTime, '%0.4f');
      TXFrmTools.SetValue(EditBSpriteFXAlphaStartFactor, TOSWBSpriteFX(ObjectEffect).Sprite.AlphaStartFactor,
        '%0.4f');
      TXFrmTools.SetValue(EditBSpriteFXAlphaEndFactor, TOSWBSpriteFX(ObjectEffect).Sprite.AlphaEndFactor, '%0.4f');
      TXFrmTools.SetValue(EditBSpriteFXAlphaTime, TOSWBSpriteFX(ObjectEffect).Sprite.AlphaTime, '%0.4f');
      TXFrmTools.SetValue(EditBSpriteFXAlphaDelta, TOSWBSpriteFX(ObjectEffect).Sprite.AlphaDelta, '%0.4f');
      TXFrmTools.SetValue(EditBSpriteFXAlphaPower, TOSWBSpriteFX(ObjectEffect).Sprite.AlphaPower, '%0.4f');
      TXFrmTools.SetValue(CheckBoxBSpriteFXEnabled, TOSWBSpriteFX(ObjectEffect).Sprite.Enabled);
      TXFrmTools.SetValue(CheckBoxBSpriteFXAlphaReset, TOSWBSpriteFX(ObjectEffect).Sprite.AlphaReset);
      TXFrmTools.SetValue(CheckBoxBSpriteFXAlphaDisabled, TOSWBSpriteFX(ObjectEffect).Sprite.AlphaDisabled);
      TXFrmTools.SetValue(CheckBoxBSpriteFXAlphaInvisible, TOSWBSpriteFX(ObjectEffect).Sprite.AlphaInvisible);
      if TOSWBSpriteFX(ObjectEffect).Manager <> nil then
        ManagerName := TOSWBSpriteFX(ObjectEffect).Manager.ManagerName;
    end;
    if (ObjectEffect is TOSWBAnimatedSpriteFX) then
    begin
      Animation := SpriteAnimation;
      Frame := SpriteAnimFrame;
      ListBoxBAnimatedSpriteFXAnimations.Clear;
      for I := 0 to TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Animations.Count - 1 do
        ListBoxBAnimatedSpriteFXAnimations.Items.Add(IntToStr(I));
      if Animation <> nil then
        ListBoxBAnimatedSpriteFXAnimations.ItemIndex := Animation.Index;
      ListBoxBAnimatedSpriteFXAnimationsFrames.Clear;
      if Animation <> nil then
      begin
        for I := 0 to Animation.Frames.Count - 1 do
          ListBoxBAnimatedSpriteFXAnimationsFrames.Items.Add(IntToStr(I));
        if Frame <> nil then
          ListBoxBAnimatedSpriteFXAnimationsFrames.ItemIndex := Frame.Index;
      end;
      if SpriteAnimation = nil then
      begin
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsCurrentFrame, 0);
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsStartFrame, 0);
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsEndFrame, 0);
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFrameWidth, 0);
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFrameHeight, 0);
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsLibMaterialName, '');
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesOffsetX, 0);
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesOffsetY, 0);
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesWidth, 0);
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesHeight, 0);
        TXFrmTools.SetValue(ComboBoxBAnimatedSpriteFXAnimationsDimensions, -1);
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsInterval, 0);
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFrameRate, 0);
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsMarginsLeft, 0);
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsMarginsTop, 0);
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsMarginsRight, 0);
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsMarginsBottom, 0);
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsImageWidth, 0);
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsImageHeight, 0);
      end
      else
      begin
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsCurrentFrame, SpriteAnimation.CurrentFrame);
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsStartFrame, SpriteAnimation.StartFrame);
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsEndFrame, SpriteAnimation.EndFrame);
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFrameWidth, SpriteAnimation.FrameWidth);
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFrameHeight, SpriteAnimation.FrameHeight);
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsLibMaterialName, SpriteAnimation.LibMaterialName);
        if SpriteAnimFrame = nil then
        begin
          TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesOffsetX, 0);
          TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesOffsetY, 0);
          TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesWidth, 0);
          TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesHeight, 0);
        end
        else
        begin
          TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesOffsetX, SpriteAnimFrame.OffsetX);
          TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesOffsetY, SpriteAnimFrame.OffsetY);
          TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesWidth, SpriteAnimFrame.Width);
          TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesHeight, SpriteAnimFrame.Height);
        end;
        TXFrmTools.SetValue(ComboBoxBAnimatedSpriteFXAnimationsDimensions, Ord(SpriteAnimation.Dimensions));
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsInterval, SpriteAnimation.Interval);
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFrameRate, SpriteAnimation.FrameRate, '%0.4f');
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsMarginsLeft, SpriteAnimation.Margins.Left);
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsMarginsTop, SpriteAnimation.Margins.Top);
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsMarginsRight, SpriteAnimation.Margins.Right);
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsMarginsBottom, SpriteAnimation.Margins.Bottom);
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsImageWidth, SpriteAnimation.ImageWidth);
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsImageHeight, SpriteAnimation.ImageHeight);
      end;
      TXFrmTools.SetValue(EditBAnimatedSpriteFXInterval, TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Interval);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationIndex,
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.AnimationIndex);
      TXFrmTools.SetValue(ComboBoxBAnimatedSpriteFXAnimationMode,
        Ord(TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.AnimationMode));
      TXFrmTools.SetValue(EditBAnimatedSpriteFXPixelRatio, TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.PixelRatio);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXRotation, TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Rotation,
        '%0.4f');
      TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXMirrorU, TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.MirrorU);
      TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXMirrorV, TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.MirrorV);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXFrameRate, TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.FrameRate,
        '%0.4f');
      TXFrmTools.SetValue(EditBAnimatedSpriteFXPosition, Format('(%g; %g; %g)',
        [TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Position.X,
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Position.Y,
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Position.Z]));
      TXFrmTools.SetValue(EditBAnimatedSpriteFXScale, Format('(%g; %g; %g)',
        [TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Scale.X, TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Scale.Y,
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Scale.Z]));
      TXFrmTools.SetValue(EditBAnimatedSpriteFXDirection, Format('(%g; %g; %g)',
        [TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Direction.X,
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Direction.Y,
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Direction.Z]));
      TXFrmTools.SetValue(EditBAnimatedSpriteFXUp, Format('(%g; %g; %g)',
        [TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Up.X, TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Up.Y,
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Up.Z]));
      TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXVisible, TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Visible);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXOnFrameState, TOSWBAnimatedSpriteFX(ObjectEffect).OnFrameState);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXOnEndFrameState, TOSWBAnimatedSpriteFX(ObjectEffect).OnEndFrameState);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXOnStartFrameState,
        TOSWBAnimatedSpriteFX(ObjectEffect).OnStartFrameState);
      TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXNoZWrite, TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.NoZWrite);
      TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXNoZTest, TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.NoZTest);
      TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXUseLifeColor,
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.UseLifeColor);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXStartColor, Format('(%g; %g; %g; %g)',
        [TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.StartColor.Color[0],
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.StartColor.Color[1],
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.StartColor.Color[2],
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.StartColor.Color[3]]));
      TXFrmTools.SetValue(EditBAnimatedSpriteFXStartTime, TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.StartTime,
        '%0.4f');
      TXFrmTools.SetValue(EditBAnimatedSpriteFXLifeColor, Format('(%g; %g; %g; %g)',
        [TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.LifeColor.Color[0],
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.LifeColor.Color[1],
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.LifeColor.Color[2],
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.LifeColor.Color[3]]));
      TXFrmTools.SetValue(EditBAnimatedSpriteFXLifeTime, TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.LifeTime,
        '%0.4f');
      TXFrmTools.SetValue(EditBAnimatedSpriteFXEndColor, Format('(%g; %g; %g; %g)',
        [TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.EndColor.Color[0],
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.EndColor.Color[1],
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.EndColor.Color[2],
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.EndColor.Color[3]]));
      TXFrmTools.SetValue(EditBAnimatedSpriteFXEndTime, TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.EndTime, '%0.4f');
      TXFrmTools.SetValue(EditBAnimatedSpriteFXOnEndTimeState, TOSWBAnimatedSpriteFX(ObjectEffect).OnEndTimeState);
      TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXTimeLoop, TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.TimeLoop);
      TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXOnEndTimeFree, TOSWBAnimatedSpriteFX(ObjectEffect).OnEndTimeFree);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXStartPower, TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.StartPower,
        '%0.4f');
      TXFrmTools.SetValue(EditBAnimatedSpriteFXEndPower, TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.EndPower,
        '%0.4f');
      TXFrmTools.SetValue(EditBAnimatedSpriteFXTurn, TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Turn, '%0.4f');
      TXFrmTools.SetValue(EditBAnimatedSpriteFXStartScale, TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.StartScale,
        '%0.4f');
      TXFrmTools.SetValue(EditBAnimatedSpriteFXEndScale, TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.EndScale,
        '%0.4f');
      TXFrmTools.SetValue(EditBAnimatedSpriteFXStartRotation,
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.StartRotation, '%0.4f');
      TXFrmTools.SetValue(EditBAnimatedSpriteFXEndRotation, TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.EndRotation,
        '%0.4f');
      TXFrmTools.SetValue(EditBAnimatedSpriteFXSleepTime, TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.SleepTime,
        '%0.4f');
      TXFrmTools.SetValue(EditBAnimatedSpriteFXBirthTime, TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.BirthTime,
        '%0.4f');
      TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXLerpScale, TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.LerpScale);
      TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXLerpRotation,
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.LerpRotation);
      TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXLerpPosition,
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.LerpPosition);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXStartPosition, Format('(%g; %g; %g)',
        [TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.StartPosition[0],
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.StartPosition[1],
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.StartPosition[2]]));
      TXFrmTools.SetValue(EditBAnimatedSpriteFXEndPosition, Format('(%g; %g; %g)',
        [TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.EndPosition[0],
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.EndPosition[1],
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.EndPosition[2]]));
      TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXLerpAround, TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.LerpAround);
      TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXTimeLoopBackward,
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.TimeLoopBackward);
      TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXTimeBounceBackward,
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.TimeBounceBackward);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXTurnTime, TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.TurnTime,
        '%0.4f');
      TXFrmTools.SetValue(EditBAnimatedSpriteFXAlphaStartFactor,
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.AlphaStartFactor, '%0.4f');
      TXFrmTools.SetValue(EditBAnimatedSpriteFXAlphaEndFactor,
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.AlphaEndFactor, '%0.4f');
      TXFrmTools.SetValue(EditBAnimatedSpriteFXAlphaTime, TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.AlphaTime,
        '%0.4f');
      TXFrmTools.SetValue(EditBAnimatedSpriteFXAlphaDelta, TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.AlphaDelta,
        '%0.4f');
      TXFrmTools.SetValue(EditBAnimatedSpriteFXAlphaPower, TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.AlphaPower,
        '%0.4f');
      TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXEnabled, TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Enabled);
      TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXAlphaReset, TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.AlphaReset);
      TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXAlphaDisabled,
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.AlphaDisabled);
      TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXAlphaInvisible,
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.AlphaInvisible);
      TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXAxisAligned,
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.AxisAligned);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXAxisAlignedX, TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.AxisAlignedX);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXAxisAlignedY, TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.AxisAlignedY);
      TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXAxisAlignedToCamera,
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.AxisAlignedToCamera);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXAxisAlignedToCamDir,
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.AxisAlignedToCamDir);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXAxisAlignedToCamRot, Format('(%g; %g; %g)',
        [TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.AxisAlignedToCamRot[0],
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.AxisAlignedToCamRot[1],
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.AxisAlignedToCamRot[2]]));
      if TOSWBAnimatedSpriteFX(ObjectEffect).Manager <> nil then
        ManagerName := TOSWBAnimatedSpriteFX(ObjectEffect).Manager.ManagerName;
    end;
    if (ManagerName <> '') and IsSelectedObjectEffect then
    begin
      ComboBoxLibManager.Enabled := True;
      ComboBoxLibManager.Items.Add(ManagerName);
      TXFrmTools.SetValue(ComboBoxLibManager, 0);
    end;
    EnableGroupBoxPFXLibSource;
  end
  else
  begin
    DisableGroupBoxPFXLibSource;
    if SelectedPFXLibSource <> nil then
    begin
      PanelTop.Enabled := True;
      EditLibSourceID.Enabled := True;
      EditLibSourceName.Enabled := True;
      ComboBoxLibManager.Enabled := True;
      TXFrmTools.SetValue(EditLibSourceID, SelectedPFXLibSource.LibSourceID);
      TXFrmTools.SetValue(EditLibSourceName, SelectedPFXLibSource.LibSourceName);
      ComboBoxLibManager.Clear;
      N := PFXSourceLibrary.PFXCollection.Count;
      for I := 0 to N - 1 do
        ComboBoxLibManager.Items.Add(PFXSourceLibrary.PFXCollection[I].Name);
      if SelectedPFXLibSource.PFXItem <> nil then
        TXFrmTools.SetValue(ComboBoxLibManager, SelectedPFXLibSource.PFXItem.Index);
    end;
  end;
end;

procedure TFormPFXSourceEditor.EnableGroupBoxPFXLibSource;
var
  IsActive: Boolean;
begin
  PanelTop.Enabled := True;
  GroupBoxSourcePFXEffect.Enabled := True;
  GroupBoxBThorFX.Enabled := True;
  GroupBoxBFountainFX.Enabled := True;
  GroupBoxBTrailFX.Enabled := True;
  GroupBoxBAtmosphereFX.Enabled := True;
  GroupBoxBSpriteFX.Enabled := True;
  GroupBoxBAnimatedSpriteFX.Enabled := True;
  if IsObjectEffectPerlin then
    IsActive := True
  else
    IsActive := False;
  EditSrcInitialVelocity.Enabled := IsActive;
  EditSrcVelocityDispersion.Enabled := IsActive;
  EditSrcInitialPosition.Enabled := IsActive;
  EditSrcPositionDispersion.Enabled := IsActive;
  EditSrcPositionDispersionRange.Enabled := IsActive;
  EditSrcParticleInterval.Enabled := IsActive;
  ComboBoxSrcVelocityMode.Enabled := IsActive;
  ComboBoxSrcDispersionMode.Enabled := IsActive;
  EditSrcRotationDispersion.Enabled := IsActive;
  CheckBoxSrcEnabled.Enabled := IsActive;
  CheckBoxSrcDisabledIfOwnerInvisible.Enabled := IsActive;
  EditSrcEffectScale.Enabled := IsActive;
  EditSrcLifeTime.Enabled := IsActive;
  ComboBoxSrcProgressMode.Enabled := IsActive;
  ComboBoxSrcPositionMode.Enabled := IsActive;
  EditSrcExpNumbParticles.Enabled := IsActive;
  EditSrcMinExpInitSpeed.Enabled := IsActive;
  EditSrcMaxExpInitSpeed.Enabled := IsActive;
  EditSrcSleepTime.Enabled := IsActive;
  ButtonSrcInitialVelocity.Enabled := IsActive;
  ButtonSrcInitialPosition.Enabled := IsActive;
  ButtonSrcPositionDispersionRange.Enabled := IsActive;
  if IsObjectEffectThor then
    IsActive := True
  else
    IsActive := False;
  EditBThorFXTarget.Enabled := IsActive;
  EditBThorFXOffset.Enabled := IsActive;
  EditBThorFXGlowSize.Enabled := IsActive;
  EditBThorFXCoreSize.Enabled := IsActive;
  EditBThorFXVibrate.Enabled := IsActive;
  EditBThorFXInnerColor.Enabled := IsActive;
  EditBThorFXOuterColor.Enabled := IsActive;
  EditBThorFXCoreColor.Enabled := IsActive;
  CheckBoxBThorFXCore.Enabled := IsActive;
  CheckBoxBThorFXGlow.Enabled := IsActive;
  EditBThorFXWildness.Enabled := IsActive;
  CheckBoxBThorFXZWrite.Enabled := IsActive;
  CheckBoxBThorFXZTest.Enabled := IsActive;
  EditBThorFXOnCalcPointState.Enabled := IsActive;
  ComboBoxBThorFXCoreBlendingMode.Enabled := IsActive;
  ComboBoxBThorFXGlowBlendingMode.Enabled := IsActive;
  ButtonBThorFXTarget.Enabled := IsActive;
  ButtonBThorFXOffset.Enabled := IsActive;
  ButtonBThorFXInnerColor.Enabled := IsActive;
  ButtonBThorFXOuterColor.Enabled := IsActive;
  ButtonBThorFXCoreColor.Enabled := IsActive;
  if IsObjectEffectFountain then
    IsActive := True
  else
    IsActive := False;
  CheckBoxBFountainFXActived.Enabled := IsActive;
  EditBFountainFXMaxParticles.Enabled := IsActive;
  EditBFountainFXAddPerTime.Enabled := IsActive;
  EditBFountainFXDelPerTime.Enabled := IsActive;
  EditBFountainFXVelocityMax.Enabled := IsActive;
  EditBFountainFXVelocityMin.Enabled := IsActive;
  EditBFountainFXAngleStartMax.Enabled := IsActive;
  EditBFountainFXAngleStartMin.Enabled := IsActive;
  EditBFountainFXFloor.Enabled := IsActive;
  EditBFountainFXPositionDispersion.Enabled := IsActive;
  EditBFountainFXPositionDispersionRange.Enabled := IsActive;
  EditBFountainFXOffset.Enabled := IsActive;
  EditBFountainFXScaleFactor.Enabled := IsActive;
  EditBFountainFXDirection.Enabled := IsActive;
  EditBFountainFXUp.Enabled := IsActive;
  EditBFountainFXFountainSizeMin.Enabled := IsActive;
  EditBFountainFXFountainSizeMax.Enabled := IsActive;
  EditBFountainFXParticlesSizeMax.Enabled := IsActive;
  EditBFountainFXParticlesSizeMin.Enabled := IsActive;
  EditBFountainFXBoundingFactorMax.Enabled := IsActive;
  EditBFountainFXBoundingFactorMin.Enabled := IsActive;
  EditBFountainFXParticleMassMin.Enabled := IsActive;
  EditBFountainFXParticleMassMax.Enabled := IsActive;
  EditBFountainFXTimesFactorMin.Enabled := IsActive;
  EditBFountainFXTimesFactorMax.Enabled := IsActive;
  EditBFountainFXLifeFactorMin.Enabled := IsActive;
  EditBFountainFXLifeFactorMax.Enabled := IsActive;
  CheckBoxBFountainFXBounding.Enabled := IsActive;
  EditBFountainFXColorStart.Enabled := IsActive;
  EditBFountainFXColorEnd.Enabled := IsActive;
  CheckBoxBFountainFXZWrite.Enabled := IsActive;
  CheckBoxBFountainFXZTest.Enabled := IsActive;
  ComboBoxBFountainFXBlendingMode.Enabled := IsActive;
  ComboBoxBFountainFXSpritesPerTexture.Enabled := IsActive;
  EditBFountainFXLibMaterialName.Enabled := IsActive;
  EditBFountainFXGravity.Enabled := IsActive;
  EditBFountainFXStartScale.Enabled := IsActive;
  EditBFountainFXStopScale.Enabled := IsActive;
  EditBFountainFXPowerScale.Enabled := IsActive;
  EditBFountainFXPowerColor.Enabled := IsActive;
  ButtonBFountainFXPositionDispersionRange.Enabled := IsActive;
  ButtonBFountainFXOffset.Enabled := IsActive;
  ButtonBFountainFXScaleFactor.Enabled := IsActive;
  ButtonBFountainFXDirection.Enabled := IsActive;
  ButtonBFountainFXUp.Enabled := IsActive;
  if IsObjectEffectTrail then
    IsActive := True
  else
    IsActive := False;
  EditBTrailFXVertLimit.Enabled := IsActive;
  EditBTrailFXTimeLimit.Enabled := IsActive;
  EditBTrailFXMinDistance.Enabled := IsActive;
  EditBTrailFXAlpha.Enabled := IsActive;
  CheckBoxBTrailFXAlphaFade.Enabled := IsActive;
  EditBTrailFXUVScale.Enabled := IsActive;
  ComboBoxBTrailFXMarkStyle.Enabled := IsActive;
  EditBTrailFXMarkWidth.Enabled := IsActive;
  CheckBoxBTrailFXEnabled.Enabled := IsActive;
  CheckBoxBTrailFXZWrite.Enabled := IsActive;
  CheckBoxBTrailFXZTest.Enabled := IsActive;
  EditBTrailFXLibMaterialName.Enabled := IsActive;
  EditBTrailFXPosition.Enabled := IsActive;
  EditBTrailFXDirection.Enabled := IsActive;
  EditBTrailFXUp.Enabled := IsActive;
  ButtonBTrailFXPosition.Enabled := IsActive;
  ButtonBTrailFXDirection.Enabled := IsActive;
  ButtonBTrailFXUp.Enabled := IsActive;
  CheckBoxBTrailFXUVRepeat.Enabled := IsActive;
  if IsObjectEffectAtmosphere then
    IsActive := True
  else
    IsActive := False;
  EditBAtmosphereFXSlices.Enabled := IsActive;
  EditBAtmosphereFXOpacity.Enabled := IsActive;
  EditBAtmosphereFXAtmosphereRadius.Enabled := IsActive;
  EditBAtmosphereFXPlanetRadius.Enabled := IsActive;
  EditBAtmosphereFXLowAtmColor.Enabled := IsActive;
  EditBAtmosphereFXHighAtmColor.Enabled := IsActive;
  ComboBoxBAtmosphereFXBlendingMode.Enabled := IsActive;
  EditBAtmosphereFXPosition.Enabled := IsActive;
  CheckBoxBAtmosphereFXVisible.Enabled := IsActive;
  ButtonBAtmosphereFXLowAtmColor.Enabled := IsActive;
  ButtonBAtmosphereFXHighAtmColor.Enabled := IsActive;
  if IsObjectEffectSprite then
    IsActive := True
  else
    IsActive := False;
  EditBSpriteFXWidth.Enabled := IsActive;
  EditBSpriteFXHeight.Enabled := IsActive;
  EditBSpriteFXRotation.Enabled := IsActive;
  EditBSpriteFXAlphaChannel.Enabled := IsActive;
  CheckBoxBSpriteFXNoZWrite.Enabled := IsActive;
  CheckBoxBSpriteFXNoZTest.Enabled := IsActive;
  CheckBoxBSpriteFXMirrorU.Enabled := IsActive;
  CheckBoxBSpriteFXMirrorV.Enabled := IsActive;
  EditBSpriteFXStartColor.Enabled := IsActive;
  EditBSpriteFXLifeColor.Enabled := IsActive;
  EditBSpriteFXEndColor.Enabled := IsActive;
  CheckBoxBSpriteFXUseLifeColor.Enabled := IsActive;
  EditBSpriteFXLibMaterialName.Enabled := IsActive;
  EditBSpriteFXStartTime.Enabled := IsActive;
  EditBSpriteFXLifeTime.Enabled := IsActive;
  EditBSpriteFXEndTime.Enabled := IsActive;
  EditBSpriteFXOnEndTimeState.Enabled := IsActive;
  CheckBoxBSpriteFXOnEndTimeFree.Enabled := IsActive;
  CheckBoxBSpriteFXTimeLoop.Enabled := IsActive;
  CheckBoxBSpriteFXTimeLoopBackward.Enabled := IsActive;
  CheckBoxBSpriteFXTimeBounceBackward.Enabled := IsActive;
  EditBSpriteFXPosition.Enabled := IsActive;
  EditBSpriteFXScale.Enabled := IsActive;
  EditBSpriteFXDirection.Enabled := IsActive;
  EditBSpriteFXUp.Enabled := IsActive;
  CheckBoxBSpriteFXVisible.Enabled := IsActive;
  ButtonBSpriteFXStartColor.Enabled := IsActive;
  ButtonBSpriteFXLifeColor.Enabled := IsActive;
  ButtonBSpriteFXEndColor.Enabled := IsActive;
  ButtonBSpriteFXPosition.Enabled := IsActive;
  ButtonBSpriteFXScale.Enabled := IsActive;
  ButtonBSpriteFXDirection.Enabled := IsActive;
  ButtonBSpriteFXUp.Enabled := IsActive;
  EditBSpriteFXStartPower.Enabled := IsActive;
  EditBSpriteFXEndPower.Enabled := IsActive;
  EditBSpriteFXTurn.Enabled := IsActive;
  EditBSpriteFXStartScale.Enabled := IsActive;
  EditBSpriteFXEndScale.Enabled := IsActive;
  EditBSpriteFXStartRotation.Enabled := IsActive;
  EditBSpriteFXEndRotation.Enabled := IsActive;
  EditBSpriteFXSleepTime.Enabled := IsActive;
  EditBSpriteFXBirthTime.Enabled := IsActive;
  CheckBoxBSpriteFXLerpScale.Enabled := IsActive;
  CheckBoxBSpriteFXLerpRotation.Enabled := IsActive;
  CheckBoxBSpriteFXLerpPosition.Enabled := IsActive;
  EditBSpriteFXStartPosition.Enabled := IsActive;
  ButtonBSpriteFXStartPosition.Enabled := IsActive;
  EditBSpriteFXEndPosition.Enabled := IsActive;
  ButtonBSpriteFXEndPosition.Enabled := IsActive;
  CheckBoxBSpriteFXLerpAround.Enabled := IsActive;
  EditBSpriteFXTexScale.Enabled := IsActive;
  EditBSpriteFXTexScroll.Enabled := IsActive;
  EditBSpriteFXTexOffset.Enabled := IsActive;
  EditBSpriteFXTurnTime.Enabled := IsActive;
  EditBSpriteFXScrollTime.Enabled := IsActive;
  EditBSpriteFXAlphaStartFactor.Enabled := IsActive;
  EditBSpriteFXAlphaEndFactor.Enabled := IsActive;
  EditBSpriteFXAlphaTime.Enabled := IsActive;
  EditBSpriteFXAlphaDelta.Enabled := IsActive;
  EditBSpriteFXAlphaPower.Enabled := IsActive;
  CheckBoxBSpriteFXEnabled.Enabled := IsActive;
  CheckBoxBSpriteFXAlphaReset.Enabled := IsActive;
  CheckBoxBSpriteFXAlphaDisabled.Enabled := IsActive;
  CheckBoxBSpriteFXAlphaInvisible.Enabled := IsActive;
  if IsObjectEffectAnimatedSprite then
    IsActive := True
  else
    IsActive := False;
  ListBoxBAnimatedSpriteFXAnimations.Enabled := IsActive;
  EditBAnimatedSpriteFXInterval.Enabled := IsActive;
  EditBAnimatedSpriteFXAnimationIndex.Enabled := IsActive;
  ComboBoxBAnimatedSpriteFXAnimationMode.Enabled := IsActive;
  EditBAnimatedSpriteFXPixelRatio.Enabled := IsActive;
  EditBAnimatedSpriteFXRotation.Enabled := IsActive;
  CheckBoxBAnimatedSpriteFXMirrorU.Enabled := IsActive;
  CheckBoxBAnimatedSpriteFXMirrorV.Enabled := IsActive;
  EditBAnimatedSpriteFXFrameRate.Enabled := IsActive;
  EditBAnimatedSpriteFXPosition.Enabled := IsActive;
  EditBAnimatedSpriteFXScale.Enabled := IsActive;
  EditBAnimatedSpriteFXDirection.Enabled := IsActive;
  EditBAnimatedSpriteFXUp.Enabled := IsActive;
  CheckBoxBAnimatedSpriteFXVisible.Enabled := IsActive;
  EditBAnimatedSpriteFXOnFrameState.Enabled := IsActive;
  EditBAnimatedSpriteFXOnEndFrameState.Enabled := IsActive;
  EditBAnimatedSpriteFXOnStartFrameState.Enabled := IsActive;
  CheckBoxBAnimatedSpriteFXNoZWrite.Enabled := IsActive;
  CheckBoxBAnimatedSpriteFXNoZTest.Enabled := IsActive;
  CheckBoxBAnimatedSpriteFXUseLifeColor.Enabled := IsActive;
  EditBAnimatedSpriteFXStartColor.Enabled := IsActive;
  EditBAnimatedSpriteFXStartTime.Enabled := IsActive;
  EditBAnimatedSpriteFXLifeColor.Enabled := IsActive;
  EditBAnimatedSpriteFXLifeTime.Enabled := IsActive;
  EditBAnimatedSpriteFXEndColor.Enabled := IsActive;
  EditBAnimatedSpriteFXEndTime.Enabled := IsActive;
  EditBAnimatedSpriteFXOnEndTimeState.Enabled := IsActive;
  CheckBoxBAnimatedSpriteFXTimeLoop.Enabled := IsActive;
  CheckBoxBAnimatedSpriteFXOnEndTimeFree.Enabled := IsActive;
  ButtonBAnimatedSpriteFXAnimationsAdd.Enabled := IsActive;
  if SpriteAnimation <> nil then
  begin
    ListBoxBAnimatedSpriteFXAnimationsFrames.Enabled := IsActive;
    EditBAnimatedSpriteFXAnimationsCurrentFrame.Enabled := IsActive;
    EditBAnimatedSpriteFXAnimationsStartFrame.Enabled := IsActive;
    EditBAnimatedSpriteFXAnimationsEndFrame.Enabled := IsActive;
    EditBAnimatedSpriteFXAnimationsFrameWidth.Enabled := IsActive;
    EditBAnimatedSpriteFXAnimationsFrameHeight.Enabled := IsActive;
    EditBAnimatedSpriteFXAnimationsLibMaterialName.Enabled := IsActive;
    ComboBoxBAnimatedSpriteFXAnimationsDimensions.Enabled := IsActive;
    EditBAnimatedSpriteFXAnimationsInterval.Enabled := IsActive;
    EditBAnimatedSpriteFXAnimationsFrameRate.Enabled := IsActive;
    EditBAnimatedSpriteFXAnimationsMarginsLeft.Enabled := IsActive;
    EditBAnimatedSpriteFXAnimationsMarginsTop.Enabled := IsActive;
    EditBAnimatedSpriteFXAnimationsMarginsRight.Enabled := IsActive;
    EditBAnimatedSpriteFXAnimationsMarginsBottom.Enabled := IsActive;
    EditBAnimatedSpriteFXAnimationsImageWidth.Enabled := IsActive;
    EditBAnimatedSpriteFXAnimationsImageHeight.Enabled := IsActive;
    ButtonBAnimatedSpriteFXAnimationsDelete.Enabled := IsActive;
    ButtonBAnimatedSpriteFXAnimationsFramesAdd.Enabled := IsActive;
  end
  else
  begin
    ListBoxBAnimatedSpriteFXAnimationsFrames.Enabled := False;
    EditBAnimatedSpriteFXAnimationsCurrentFrame.Enabled := False;
    EditBAnimatedSpriteFXAnimationsStartFrame.Enabled := False;
    EditBAnimatedSpriteFXAnimationsEndFrame.Enabled := False;
    EditBAnimatedSpriteFXAnimationsFrameWidth.Enabled := False;
    EditBAnimatedSpriteFXAnimationsFrameHeight.Enabled := False;
    EditBAnimatedSpriteFXAnimationsLibMaterialName.Enabled := False;
    ComboBoxBAnimatedSpriteFXAnimationsDimensions.Enabled := False;
    EditBAnimatedSpriteFXAnimationsInterval.Enabled := False;
    EditBAnimatedSpriteFXAnimationsFrameRate.Enabled := False;
    EditBAnimatedSpriteFXAnimationsMarginsLeft.Enabled := False;
    EditBAnimatedSpriteFXAnimationsMarginsTop.Enabled := False;
    EditBAnimatedSpriteFXAnimationsMarginsRight.Enabled := False;
    EditBAnimatedSpriteFXAnimationsMarginsBottom.Enabled := False;
    EditBAnimatedSpriteFXAnimationsImageWidth.Enabled := False;
    EditBAnimatedSpriteFXAnimationsImageHeight.Enabled := False;
    ButtonBAnimatedSpriteFXAnimationsDelete.Enabled := False;
    ButtonBAnimatedSpriteFXAnimationsFramesAdd.Enabled := False;
  end;
  if SpriteAnimFrame <> nil then
  begin
    EditBAnimatedSpriteFXAnimationsFramesOffsetX.Enabled := IsActive;
    EditBAnimatedSpriteFXAnimationsFramesOffsetY.Enabled := IsActive;
    EditBAnimatedSpriteFXAnimationsFramesWidth.Enabled := IsActive;
    EditBAnimatedSpriteFXAnimationsFramesHeight.Enabled := IsActive;
    ButtonBAnimatedSpriteFXAnimationsFramesDelete.Enabled := IsActive;
  end
  else
  begin
    EditBAnimatedSpriteFXAnimationsFramesOffsetX.Enabled := False;
    EditBAnimatedSpriteFXAnimationsFramesOffsetY.Enabled := False;
    EditBAnimatedSpriteFXAnimationsFramesWidth.Enabled := False;
    EditBAnimatedSpriteFXAnimationsFramesHeight.Enabled := False;
    ButtonBAnimatedSpriteFXAnimationsFramesDelete.Enabled := False;
  end;
  ButtonBAnimatedSpriteFXPosition.Enabled := IsActive;
  ButtonBAnimatedSpriteFXScale.Enabled := IsActive;
  ButtonBAnimatedSpriteFXDirection.Enabled := IsActive;
  ButtonBAnimatedSpriteFXUp.Enabled := IsActive;
  ButtonBAnimatedSpriteFXStartColor.Enabled := IsActive;
  ButtonBAnimatedSpriteFXLifeColor.Enabled := IsActive;
  ButtonBAnimatedSpriteFXEndColor.Enabled := IsActive;
  EditBAnimatedSpriteFXStartPower.Enabled := IsActive;
  EditBAnimatedSpriteFXEndPower.Enabled := IsActive;
  EditBAnimatedSpriteFXTurn.Enabled := IsActive;
  EditBAnimatedSpriteFXStartScale.Enabled := IsActive;
  EditBAnimatedSpriteFXEndScale.Enabled := IsActive;
  EditBAnimatedSpriteFXStartRotation.Enabled := IsActive;
  EditBAnimatedSpriteFXEndRotation.Enabled := IsActive;
  EditBAnimatedSpriteFXSleepTime.Enabled := IsActive;
  EditBAnimatedSpriteFXBirthTime.Enabled := IsActive;
  CheckBoxBAnimatedSpriteFXLerpScale.Enabled := IsActive;
  CheckBoxBAnimatedSpriteFXLerpRotation.Enabled := IsActive;
  CheckBoxBAnimatedSpriteFXLerpPosition.Enabled := IsActive;
  EditBAnimatedSpriteFXStartPosition.Enabled := IsActive;
  ButtonBAnimatedSpriteFXStartPosition.Enabled := IsActive;
  EditBAnimatedSpriteFXEndPosition.Enabled := IsActive;
  ButtonBAnimatedSpriteFXEndPosition.Enabled := IsActive;
  CheckBoxBAnimatedSpriteFXLerpAround.Enabled := IsActive;
  CheckBoxBAnimatedSpriteFXTimeLoopBackward.Enabled := IsActive;
  CheckBoxBAnimatedSpriteFXTimeBounceBackward.Enabled := IsActive;
  EditBAnimatedSpriteFXTurnTime.Enabled := IsActive;
  EditBAnimatedSpriteFXAlphaStartFactor.Enabled := IsActive;
  EditBAnimatedSpriteFXAlphaEndFactor.Enabled := IsActive;
  EditBAnimatedSpriteFXAlphaTime.Enabled := IsActive;
  EditBAnimatedSpriteFXAlphaDelta.Enabled := IsActive;
  EditBAnimatedSpriteFXAlphaPower.Enabled := IsActive;
  CheckBoxBAnimatedSpriteFXEnabled.Enabled := IsActive;
  CheckBoxBAnimatedSpriteFXAlphaReset.Enabled := IsActive;
  CheckBoxBAnimatedSpriteFXAlphaDisabled.Enabled := IsActive;
  CheckBoxBAnimatedSpriteFXAlphaInvisible.Enabled := IsActive;
  CheckBoxBAnimatedSpriteFXAxisAligned.Enabled := IsActive;
  EditBAnimatedSpriteFXAxisAlignedX.Enabled := IsActive;
  EditBAnimatedSpriteFXAxisAlignedY.Enabled := IsActive;
  CheckBoxBAnimatedSpriteFXAxisAlignedToCamera.Enabled := IsActive;
  EditBAnimatedSpriteFXAxisAlignedToCamDir.Enabled := IsActive;
  EditBAnimatedSpriteFXAxisAlignedToCamRot.Enabled := IsActive;
  ButtonBAnimatedSpriteFXAxisAlignedToCamRot.Enabled := IsActive;
end;

procedure TFormPFXSourceEditor.DisableGroupBoxPFXLibSource;
begin
  PanelTop.Enabled := False;
  GroupBoxSourcePFXEffect.Enabled := False;
  GroupBoxBThorFX.Enabled := False;
  GroupBoxBFountainFX.Enabled := False;
  GroupBoxBTrailFX.Enabled := False;
  GroupBoxBAtmosphereFX.Enabled := False;
  GroupBoxBSpriteFX.Enabled := False;
  GroupBoxBAnimatedSpriteFX.Enabled := False;
  EditSrcInitialVelocity.Enabled := False;
  EditSrcVelocityDispersion.Enabled := False;
  EditSrcInitialPosition.Enabled := False;
  EditSrcPositionDispersion.Enabled := False;
  EditSrcPositionDispersionRange.Enabled := False;
  EditSrcParticleInterval.Enabled := False;
  ComboBoxSrcVelocityMode.Enabled := False;
  ComboBoxSrcDispersionMode.Enabled := False;
  EditSrcRotationDispersion.Enabled := False;
  CheckBoxSrcEnabled.Enabled := False;
  CheckBoxSrcDisabledIfOwnerInvisible.Enabled := False;
  EditSrcEffectScale.Enabled := False;
  EditSrcLifeTime.Enabled := False;
  ComboBoxSrcProgressMode.Enabled := False;
  ComboBoxSrcPositionMode.Enabled := False;
  EditSrcExpNumbParticles.Enabled := False;
  EditSrcMinExpInitSpeed.Enabled := False;
  EditSrcMaxExpInitSpeed.Enabled := False;
  EditSrcSleepTime.Enabled := False;
  ButtonSrcInitialVelocity.Enabled := False;
  ButtonSrcInitialPosition.Enabled := False;
  ButtonSrcPositionDispersionRange.Enabled := False;
  EditBThorFXTarget.Enabled := False;
  EditBThorFXOffset.Enabled := False;
  EditBThorFXGlowSize.Enabled := False;
  EditBThorFXCoreSize.Enabled := False;
  EditBThorFXVibrate.Enabled := False;
  EditBThorFXInnerColor.Enabled := False;
  EditBThorFXOuterColor.Enabled := False;
  EditBThorFXCoreColor.Enabled := False;
  CheckBoxBThorFXCore.Enabled := False;
  CheckBoxBThorFXGlow.Enabled := False;
  EditBThorFXWildness.Enabled := False;
  CheckBoxBThorFXZWrite.Enabled := False;
  CheckBoxBThorFXZTest.Enabled := False;
  EditBThorFXOnCalcPointState.Enabled := False;
  ComboBoxBThorFXCoreBlendingMode.Enabled := False;
  ComboBoxBThorFXGlowBlendingMode.Enabled := False;
  ButtonBThorFXTarget.Enabled := False;
  ButtonBThorFXOffset.Enabled := False;
  ButtonBThorFXInnerColor.Enabled := False;
  ButtonBThorFXOuterColor.Enabled := False;
  ButtonBThorFXCoreColor.Enabled := False;
  CheckBoxBFountainFXActived.Enabled := False;
  EditBFountainFXMaxParticles.Enabled := False;
  EditBFountainFXAddPerTime.Enabled := False;
  EditBFountainFXDelPerTime.Enabled := False;
  EditBFountainFXVelocityMax.Enabled := False;
  EditBFountainFXVelocityMin.Enabled := False;
  EditBFountainFXAngleStartMax.Enabled := False;
  EditBFountainFXAngleStartMin.Enabled := False;
  EditBFountainFXFloor.Enabled := False;
  EditBFountainFXPositionDispersion.Enabled := False;
  EditBFountainFXPositionDispersionRange.Enabled := False;
  EditBFountainFXOffset.Enabled := False;
  EditBFountainFXScaleFactor.Enabled := False;
  EditBFountainFXDirection.Enabled := False;
  EditBFountainFXUp.Enabled := False;
  EditBFountainFXFountainSizeMin.Enabled := False;
  EditBFountainFXFountainSizeMax.Enabled := False;
  EditBFountainFXParticlesSizeMax.Enabled := False;
  EditBFountainFXParticlesSizeMin.Enabled := False;
  EditBFountainFXBoundingFactorMax.Enabled := False;
  EditBFountainFXBoundingFactorMin.Enabled := False;
  EditBFountainFXParticleMassMin.Enabled := False;
  EditBFountainFXParticleMassMax.Enabled := False;
  EditBFountainFXTimesFactorMin.Enabled := False;
  EditBFountainFXTimesFactorMax.Enabled := False;
  EditBFountainFXLifeFactorMin.Enabled := False;
  EditBFountainFXLifeFactorMax.Enabled := False;
  CheckBoxBFountainFXBounding.Enabled := False;
  EditBFountainFXColorStart.Enabled := False;
  EditBFountainFXColorEnd.Enabled := False;
  CheckBoxBFountainFXZWrite.Enabled := False;
  CheckBoxBFountainFXZTest.Enabled := False;
  ComboBoxBFountainFXBlendingMode.Enabled := False;
  ComboBoxBFountainFXSpritesPerTexture.Enabled := False;
  EditBFountainFXLibMaterialName.Enabled := False;
  EditBFountainFXGravity.Enabled := False;
  EditBFountainFXStartScale.Enabled := False;
  EditBFountainFXStopScale.Enabled := False;
  EditBFountainFXPowerScale.Enabled := False;
  EditBFountainFXPowerColor.Enabled := False;
  ButtonBFountainFXPositionDispersionRange.Enabled := False;
  ButtonBFountainFXOffset.Enabled := False;
  ButtonBFountainFXScaleFactor.Enabled := False;
  ButtonBFountainFXDirection.Enabled := False;
  ButtonBFountainFXUp.Enabled := False;
  EditBTrailFXVertLimit.Enabled := False;
  EditBTrailFXTimeLimit.Enabled := False;
  EditBTrailFXMinDistance.Enabled := False;
  EditBTrailFXAlpha.Enabled := False;
  CheckBoxBTrailFXAlphaFade.Enabled := False;
  EditBTrailFXUVScale.Enabled := False;
  ComboBoxBTrailFXMarkStyle.Enabled := False;
  EditBTrailFXMarkWidth.Enabled := False;
  CheckBoxBTrailFXEnabled.Enabled := False;
  CheckBoxBTrailFXZWrite.Enabled := False;
  CheckBoxBTrailFXZTest.Enabled := False;
  EditBTrailFXLibMaterialName.Enabled := False;
  EditBTrailFXPosition.Enabled := False;
  EditBTrailFXDirection.Enabled := False;
  EditBTrailFXUp.Enabled := False;
  ButtonBTrailFXPosition.Enabled := False;
  ButtonBTrailFXDirection.Enabled := False;
  ButtonBTrailFXUp.Enabled := False;
  CheckBoxBTrailFXUVRepeat.Enabled := False;
  EditBAtmosphereFXSlices.Enabled := False;
  EditBAtmosphereFXOpacity.Enabled := False;
  EditBAtmosphereFXAtmosphereRadius.Enabled := False;
  EditBAtmosphereFXPlanetRadius.Enabled := False;
  EditBAtmosphereFXLowAtmColor.Enabled := False;
  EditBAtmosphereFXHighAtmColor.Enabled := False;
  ComboBoxBAtmosphereFXBlendingMode.Enabled := False;
  EditBAtmosphereFXPosition.Enabled := False;
  CheckBoxBAtmosphereFXVisible.Enabled := False;
  ButtonBAtmosphereFXLowAtmColor.Enabled := False;
  ButtonBAtmosphereFXHighAtmColor.Enabled := False;
  EditBSpriteFXWidth.Enabled := False;
  EditBSpriteFXHeight.Enabled := False;
  EditBSpriteFXRotation.Enabled := False;
  EditBSpriteFXAlphaChannel.Enabled := False;
  CheckBoxBSpriteFXNoZWrite.Enabled := False;
  CheckBoxBSpriteFXNoZTest.Enabled := False;
  CheckBoxBSpriteFXMirrorU.Enabled := False;
  CheckBoxBSpriteFXMirrorV.Enabled := False;
  EditBSpriteFXStartColor.Enabled := False;
  EditBSpriteFXLifeColor.Enabled := False;
  EditBSpriteFXEndColor.Enabled := False;
  CheckBoxBSpriteFXUseLifeColor.Enabled := False;
  EditBSpriteFXLibMaterialName.Enabled := False;
  EditBSpriteFXStartTime.Enabled := False;
  EditBSpriteFXLifeTime.Enabled := False;
  EditBSpriteFXEndTime.Enabled := False;
  EditBSpriteFXOnEndTimeState.Enabled := False;
  CheckBoxBSpriteFXOnEndTimeFree.Enabled := False;
  CheckBoxBSpriteFXTimeLoop.Enabled := False;
  CheckBoxBSpriteFXTimeLoopBackward.Enabled := False;
  CheckBoxBSpriteFXTimeBounceBackward.Enabled := False;
  EditBSpriteFXPosition.Enabled := False;
  EditBSpriteFXScale.Enabled := False;
  EditBSpriteFXDirection.Enabled := False;
  EditBSpriteFXUp.Enabled := False;
  CheckBoxBSpriteFXVisible.Enabled := False;
  ButtonBSpriteFXStartColor.Enabled := False;
  ButtonBSpriteFXLifeColor.Enabled := False;
  ButtonBSpriteFXEndColor.Enabled := False;
  ButtonBSpriteFXPosition.Enabled := False;
  ButtonBSpriteFXScale.Enabled := False;
  ButtonBSpriteFXDirection.Enabled := False;
  ButtonBSpriteFXUp.Enabled := False;
  EditBSpriteFXStartPower.Enabled := False;
  EditBSpriteFXEndPower.Enabled := False;
  EditBSpriteFXTurn.Enabled := False;
  EditBSpriteFXStartScale.Enabled := False;
  EditBSpriteFXEndScale.Enabled := False;
  EditBSpriteFXStartRotation.Enabled := False;
  EditBSpriteFXEndRotation.Enabled := False;
  EditBSpriteFXSleepTime.Enabled := False;
  EditBSpriteFXBirthTime.Enabled := False;
  CheckBoxBSpriteFXLerpScale.Enabled := False;
  CheckBoxBSpriteFXLerpRotation.Enabled := False;
  CheckBoxBSpriteFXLerpPosition.Enabled := False;
  EditBSpriteFXStartPosition.Enabled := False;
  ButtonBSpriteFXStartPosition.Enabled := False;
  EditBSpriteFXEndPosition.Enabled := False;
  ButtonBSpriteFXEndPosition.Enabled := False;
  CheckBoxBSpriteFXLerpAround.Enabled := False;
  EditBSpriteFXTexScale.Enabled := False;
  EditBSpriteFXTexScroll.Enabled := False;
  EditBSpriteFXTexOffset.Enabled := False;
  EditBSpriteFXTurnTime.Enabled := False;
  EditBSpriteFXScrollTime.Enabled := False;
  EditBSpriteFXAlphaStartFactor.Enabled := False;
  EditBSpriteFXAlphaEndFactor.Enabled := False;
  EditBSpriteFXAlphaTime.Enabled := False;
  EditBSpriteFXAlphaDelta.Enabled := False;
  EditBSpriteFXAlphaPower.Enabled := False;
  CheckBoxBSpriteFXEnabled.Enabled := False;
  CheckBoxBSpriteFXAlphaReset.Enabled := False;
  CheckBoxBSpriteFXAlphaDisabled.Enabled := False;
  CheckBoxBSpriteFXAlphaInvisible.Enabled := False;
  ListBoxBAnimatedSpriteFXAnimations.Enabled := False;
  ListBoxBAnimatedSpriteFXAnimationsFrames.Enabled := False;
  EditBAnimatedSpriteFXAnimationsCurrentFrame.Enabled := False;
  EditBAnimatedSpriteFXAnimationsStartFrame.Enabled := False;
  EditBAnimatedSpriteFXAnimationsEndFrame.Enabled := False;
  EditBAnimatedSpriteFXAnimationsFrameWidth.Enabled := False;
  EditBAnimatedSpriteFXAnimationsFrameHeight.Enabled := False;
  EditBAnimatedSpriteFXAnimationsLibMaterialName.Enabled := False;
  EditBAnimatedSpriteFXAnimationsFramesOffsetX.Enabled := False;
  EditBAnimatedSpriteFXAnimationsFramesOffsetY.Enabled := False;
  EditBAnimatedSpriteFXAnimationsFramesWidth.Enabled := False;
  EditBAnimatedSpriteFXAnimationsFramesHeight.Enabled := False;
  ComboBoxBAnimatedSpriteFXAnimationsDimensions.Enabled := False;
  EditBAnimatedSpriteFXAnimationsInterval.Enabled := False;
  EditBAnimatedSpriteFXAnimationsFrameRate.Enabled := False;
  EditBAnimatedSpriteFXAnimationsMarginsLeft.Enabled := False;
  EditBAnimatedSpriteFXAnimationsMarginsTop.Enabled := False;
  EditBAnimatedSpriteFXAnimationsMarginsRight.Enabled := False;
  EditBAnimatedSpriteFXAnimationsMarginsBottom.Enabled := False;
  EditBAnimatedSpriteFXAnimationsImageWidth.Enabled := False;
  EditBAnimatedSpriteFXAnimationsImageHeight.Enabled := False;
  EditBAnimatedSpriteFXInterval.Enabled := False;
  EditBAnimatedSpriteFXAnimationIndex.Enabled := False;
  ComboBoxBAnimatedSpriteFXAnimationMode.Enabled := False;
  EditBAnimatedSpriteFXPixelRatio.Enabled := False;
  EditBAnimatedSpriteFXRotation.Enabled := False;
  CheckBoxBAnimatedSpriteFXMirrorU.Enabled := False;
  CheckBoxBAnimatedSpriteFXMirrorV.Enabled := False;
  EditBAnimatedSpriteFXFrameRate.Enabled := False;
  EditBAnimatedSpriteFXPosition.Enabled := False;
  EditBAnimatedSpriteFXScale.Enabled := False;
  EditBAnimatedSpriteFXDirection.Enabled := False;
  EditBAnimatedSpriteFXUp.Enabled := False;
  CheckBoxBAnimatedSpriteFXVisible.Enabled := False;
  EditBAnimatedSpriteFXOnFrameState.Enabled := False;
  EditBAnimatedSpriteFXOnEndFrameState.Enabled := False;
  EditBAnimatedSpriteFXOnStartFrameState.Enabled := False;
  CheckBoxBAnimatedSpriteFXNoZWrite.Enabled := False;
  CheckBoxBAnimatedSpriteFXNoZTest.Enabled := False;
  CheckBoxBAnimatedSpriteFXUseLifeColor.Enabled := False;
  EditBAnimatedSpriteFXStartColor.Enabled := False;
  EditBAnimatedSpriteFXStartTime.Enabled := False;
  EditBAnimatedSpriteFXLifeColor.Enabled := False;
  EditBAnimatedSpriteFXLifeTime.Enabled := False;
  EditBAnimatedSpriteFXEndColor.Enabled := False;
  EditBAnimatedSpriteFXEndTime.Enabled := False;
  EditBAnimatedSpriteFXOnEndTimeState.Enabled := False;
  CheckBoxBAnimatedSpriteFXTimeLoop.Enabled := False;
  CheckBoxBAnimatedSpriteFXOnEndTimeFree.Enabled := False;
  ButtonBAnimatedSpriteFXAnimationsAdd.Enabled := False;
  ButtonBAnimatedSpriteFXAnimationsDelete.Enabled := False;
  ButtonBAnimatedSpriteFXAnimationsFramesAdd.Enabled := False;
  ButtonBAnimatedSpriteFXAnimationsFramesDelete.Enabled := False;
  ButtonBAnimatedSpriteFXPosition.Enabled := False;
  ButtonBAnimatedSpriteFXScale.Enabled := False;
  ButtonBAnimatedSpriteFXDirection.Enabled := False;
  ButtonBAnimatedSpriteFXUp.Enabled := False;
  ButtonBAnimatedSpriteFXStartColor.Enabled := False;
  ButtonBAnimatedSpriteFXLifeColor.Enabled := False;
  ButtonBAnimatedSpriteFXEndColor.Enabled := False;
  EditBAnimatedSpriteFXStartPower.Enabled := False;
  EditBAnimatedSpriteFXEndPower.Enabled := False;
  EditBAnimatedSpriteFXTurn.Enabled := False;
  EditBAnimatedSpriteFXStartScale.Enabled := False;
  EditBAnimatedSpriteFXEndScale.Enabled := False;
  EditBAnimatedSpriteFXStartRotation.Enabled := False;
  EditBAnimatedSpriteFXEndRotation.Enabled := False;
  EditBAnimatedSpriteFXSleepTime.Enabled := False;
  EditBAnimatedSpriteFXBirthTime.Enabled := False;
  CheckBoxBAnimatedSpriteFXLerpScale.Enabled := False;
  CheckBoxBAnimatedSpriteFXLerpRotation.Enabled := False;
  CheckBoxBAnimatedSpriteFXLerpPosition.Enabled := False;
  EditBAnimatedSpriteFXStartPosition.Enabled := False;
  ButtonBAnimatedSpriteFXStartPosition.Enabled := False;
  EditBAnimatedSpriteFXEndPosition.Enabled := False;
  ButtonBAnimatedSpriteFXEndPosition.Enabled := False;
  CheckBoxBAnimatedSpriteFXLerpAround.Enabled := False;
  CheckBoxBAnimatedSpriteFXTimeLoopBackward.Enabled := False;
  CheckBoxBAnimatedSpriteFXTimeBounceBackward.Enabled := False;
  EditBAnimatedSpriteFXTurnTime.Enabled := False;
  EditBAnimatedSpriteFXAlphaStartFactor.Enabled := False;
  EditBAnimatedSpriteFXAlphaEndFactor.Enabled := False;
  EditBAnimatedSpriteFXAlphaTime.Enabled := False;
  EditBAnimatedSpriteFXAlphaDelta.Enabled := False;
  EditBAnimatedSpriteFXAlphaPower.Enabled := False;
  CheckBoxBAnimatedSpriteFXEnabled.Enabled := False;
  CheckBoxBAnimatedSpriteFXAlphaReset.Enabled := False;
  CheckBoxBAnimatedSpriteFXAlphaDisabled.Enabled := False;
  CheckBoxBAnimatedSpriteFXAlphaInvisible.Enabled := False;
  CheckBoxBAnimatedSpriteFXAxisAligned.Enabled := False;
  EditBAnimatedSpriteFXAxisAlignedX.Enabled := False;
  EditBAnimatedSpriteFXAxisAlignedY.Enabled := False;
  CheckBoxBAnimatedSpriteFXAxisAlignedToCamera.Enabled := False;
  EditBAnimatedSpriteFXAxisAlignedToCamDir.Enabled := False;
  EditBAnimatedSpriteFXAxisAlignedToCamRot.Enabled := False;
  ButtonBAnimatedSpriteFXAxisAlignedToCamRot.Enabled := False;
end;

procedure TFormPFXSourceEditor.ResetObjectEffects;
begin
  ListBoxEffects.Clear;
end;

procedure TFormPFXSourceEditor.FillObjectEffects;
var
  I: Integer;
begin
  if (ObjectEffects <> nil) and (FObjectEffects <> nil) then
  begin
    for I := 0 to ObjectEffects.Count - 1 do
      ListBoxEffects.Items.Add(ObjectEffects.Effect[I].Name);
  end;
end;

procedure TFormPFXSourceEditor.EnableObjectEffects;
begin
  ListBoxEffects.Enabled := True;
  ButtonRemovePFXLibSource.Enabled := SelectedPFXLibSource <> nil;
  ButtonDeleteEffect.Enabled := (SelectedObjectEffect <> nil) or (AbstractObjectEffect <> nil);
  ButtonAssignToSource.Enabled := (SelectedPFXLibSource <> nil) and (SelectedObjectEffect <> nil);
  ButtonAssignToEffect.Enabled := (SelectedPFXLibSource <> nil) and (SelectedObjectEffect <> nil);
  ButtonFullParser.Enabled := (SelectedPFXLibSource <> nil) or (SelectedObjectEffect <> nil) or
    (AbstractObjectEffect <> nil);
  ButtonSingleParser.Enabled := (SelectedPFXLibSource <> nil) or (SelectedObjectEffect <> nil) or
    (AbstractObjectEffect <> nil);
  ButtonCreateEffect.Enabled := (SelectedPFXLibSource <> nil) and (ObjectEffects <> nil);
end;

procedure TFormPFXSourceEditor.DisableObjectEffects;
begin
  ListBoxEffects.Enabled := False;
  ButtonDeleteEffect.Enabled := False;
  ButtonAssignToSource.Enabled := False;
  ButtonAssignToEffect.Enabled := False;
  ButtonFullParser.Enabled := False;
  ButtonSingleParser.Enabled := False;
  ButtonCreateEffect.Enabled := False;
end;

function TFormPFXSourceEditor.IsSelectedPFXLibSource: Boolean;
begin
  Result := (FActiveListBox = ListBoxPFXSourceLibrary) and (SelectedPFXLibSource <> nil);
end;

function TFormPFXSourceEditor.IsSelectedObjectEffect: Boolean;
begin
  Result := (FActiveListBox = ListBoxEffects) and ((SelectedObjectEffect <> nil) or (AbstractObjectEffect <> nil));
end;

function TFormPFXSourceEditor.IsObjectEffectPerlin: Boolean;
begin
  Result := ObjectEffect is TOSWSourcePFXEffect;
end;

function TFormPFXSourceEditor.IsObjectEffectFire: Boolean;
begin
  Result := ObjectEffect is TOSWBFireFX;
end;

function TFormPFXSourceEditor.IsObjectEffectTracer: Boolean;
begin
  Result := ObjectEffect is TXTracerFX;
end;

function TFormPFXSourceEditor.IsObjectEffectThor: Boolean;
begin
  Result := ObjectEffect is TOSWBThorFX;
end;

function TFormPFXSourceEditor.IsObjectEffectFountain: Boolean;
begin
  Result := ObjectEffect is TOSWBFountainFX;
end;

function TFormPFXSourceEditor.IsObjectEffectTrail: Boolean;
begin
  Result := ObjectEffect is TOSWBTrailFX;
end;

function TFormPFXSourceEditor.IsObjectEffectAtmosphere: Boolean;
begin
  Result := ObjectEffect is TOSWBAtmosphereFX;
end;

function TFormPFXSourceEditor.IsObjectEffectSprite: Boolean;
begin
  Result := ObjectEffect is TOSWBSpriteFX;
end;

function TFormPFXSourceEditor.IsObjectEffectAnimatedSprite: Boolean;
begin
  Result := ObjectEffect is TOSWBAnimatedSpriteFX;
end;

function TFormPFXSourceEditor.GetObjectEffect: TOSWObjectEffect;
begin
  if IsSelectedPFXLibSource then
    Result := SelectedPFXLibSource.EffectData
  else if IsSelectedObjectEffect then
    if (SelectedObjectEffect = nil) and (AbstractObjectEffect <> nil) then
      Result := AbstractObjectEffect
    else
      Result := SelectedObjectEffect;
end;

procedure TFormPFXSourceEditor.ListBoxPFXSourceLibraryClick(Sender: TObject);
begin
  if SelectedPFXLibSource <> nil then
    FActiveListBox := ListBoxPFXSourceLibrary
  else if SelectedObjectEffect <> nil then
    FActiveListBox := ListBoxEffects
  else
    FActiveListBox := nil;
  if SelectedPFXLibSource <> nil then
  begin
    ResetGroupBoxPFXLibSource;
    EnableGroupBoxPFXLibSource;
    FillGroupBoxPFXLibSource;
  end
  else
  begin
    ResetGroupBoxPFXLibSource;
    DisableGroupBoxPFXLibSource;
  end;
  ButtonRemovePFXLibSource.Enabled := SelectedPFXLibSource <> nil;
  ButtonDeleteEffect.Enabled := (SelectedObjectEffect <> nil) or (AbstractObjectEffect <> nil);
  ButtonAssignToSource.Enabled := (SelectedPFXLibSource <> nil) and (SelectedObjectEffect <> nil);
  ButtonAssignToEffect.Enabled := (SelectedPFXLibSource <> nil) and (SelectedObjectEffect <> nil);
  ButtonFullParser.Enabled := (SelectedPFXLibSource <> nil) or (SelectedObjectEffect <> nil) or
    (AbstractObjectEffect <> nil);
  ButtonSingleParser.Enabled := (SelectedPFXLibSource <> nil) or (SelectedObjectEffect <> nil) or
    (AbstractObjectEffect <> nil);
  ButtonCreateEffect.Enabled := (SelectedPFXLibSource <> nil) and (ObjectEffects <> nil);
  if IsSelectedPFXLibSource then
    ListBoxPFXSourceLibrary.Color := clWindow
  else
    ListBoxPFXSourceLibrary.Color := clSilver;
  if IsSelectedObjectEffect then
    ListBoxEffects.Color := clWindow
  else
    ListBoxEffects.Color := clSilver;
  ListBoxPFXSourceLibrary.Hide;
  ListBoxPFXSourceLibrary.Show;
  ListBoxEffects.Hide;
  ListBoxEffects.Show;
end;

procedure TFormPFXSourceEditor.FormCreate(Sender: TObject);
begin
  FPFXSourceLibrary := nil;
  ResetGroupBoxPFXLibSource;
  ResetPFXSourceLibrary;
  DisableGroupBoxPFXLibSource;
  DisablePFXSourceLibrary;
end;

procedure TFormPFXSourceEditor.ButtonAddPFXLibSourceClick(Sender: TObject);
var
  S: string;
begin
  if PFXSourceLibrary <> nil then
  begin
    S := 'PFXSource' + IntToStr(PFXSourceLibrary.Count);
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      PFXSourceLibrary.Add;
      PFXSourceLibrary.LibSource[PFXSourceLibrary.Count - 1].LibSourceName := S;
      ResetPFXSourceLibrary;
      FillPFXSourceLibrary;
      SelectedPFXLibSource := nil;
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonRemovePFXLibSourceClick(Sender: TObject);
begin
  if SelectedPFXLibSource <> nil then
  begin
    SelectedPFXLibSource.Destroy;
    ResetGroupBoxPFXLibSource;
    DisableGroupBoxPFXLibSource;
    ResetPFXSourceLibrary;
    FillPFXSourceLibrary;
    SelectedPFXLibSource := nil;
  end;
end;

procedure TFormPFXSourceEditor.ButtonOpenClick(Sender: TObject);
begin
  if (PFXSourceLibrary <> nil) and OpenDialog.Execute then
  begin
    PFXSourceLibrary.LoadFromFile(OpenDialog.FileName);
    PFXSourceLibrary := PFXSourceLibrary;
  end;
end;

procedure TFormPFXSourceEditor.ButtonSaveAsClick(Sender: TObject);
begin
  if (PFXSourceLibrary <> nil) and SaveDialog.Execute then
    PFXSourceLibrary.SaveToFile(SaveDialog.FileName);
end;

procedure TFormPFXSourceEditor.EditLibSourceIDChange(Sender: TObject);
var
  Value: Integer;
begin
  if IsSelectedPFXLibSource then
  begin
    Value := StrToIntDef(EditLibSourceID.Text, SelectedPFXLibSource.LibSourceID);
    SelectedPFXLibSource.LibSourceID := Value;
  end;
end;

procedure TFormPFXSourceEditor.EditLibSourceNameChange(Sender: TObject);
begin
  if IsSelectedPFXLibSource then
  begin
    SelectedPFXLibSource.LibSourceName := EditLibSourceName.Text;
    ListBoxPFXSourceLibrary.Items[ListBoxPFXSourceLibrary.ItemIndex] := SelectedPFXLibSource.LibSourceName;
  end
  else if IsSelectedObjectEffect then
  begin
    ObjectEffect.Name := EditLibSourceName.Text;
    ListBoxEffects.Items[ListBoxEffects.ItemIndex] := ObjectEffect.Name;
  end;
end;

procedure TFormPFXSourceEditor.ButtonSrcInitialVelocityClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsObjectEffectPerlin then
  begin
    X := TOSWSourcePFXEffect(ObjectEffect).InitialVelocity.X;
    Y := TOSWSourcePFXEffect(ObjectEffect).InitialVelocity.Y;
    Z := TOSWSourcePFXEffect(ObjectEffect).InitialVelocity.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWSourcePFXEffect(ObjectEffect).InitialVelocity.AsAffineVector := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditSrcInitialVelocity, TOSWSourcePFXEffect(ObjectEffect).InitialVelocity.AsString);
    end;
  end;
end;

procedure TFormPFXSourceEditor.EditSrcVelocityDispersionChange(Sender: TObject);
begin
  if IsObjectEffectPerlin then
    TOSWSourcePFXEffect(ObjectEffect).VelocityDispersion := StrToFloatDef(EditSrcVelocityDispersion.Text,
      TOSWSourcePFXEffect(ObjectEffect).VelocityDispersion);
end;

procedure TFormPFXSourceEditor.ButtonSrcInitialPositionClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsObjectEffectPerlin then
  begin
    X := TOSWSourcePFXEffect(ObjectEffect).InitialPosition.X;
    Y := TOSWSourcePFXEffect(ObjectEffect).InitialPosition.Y;
    Z := TOSWSourcePFXEffect(ObjectEffect).InitialPosition.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWSourcePFXEffect(ObjectEffect).InitialPosition.AsAffineVector := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditSrcInitialPosition, TOSWSourcePFXEffect(ObjectEffect).InitialPosition.AsString);
    end;
  end;
end;

procedure TFormPFXSourceEditor.EditSrcPositionDispersionChange(Sender: TObject);
begin
  if IsObjectEffectPerlin then
    TOSWSourcePFXEffect(ObjectEffect).PositionDispersion := StrToFloatDef(EditSrcPositionDispersion.Text,
      TOSWSourcePFXEffect(ObjectEffect).PositionDispersion);
end;

procedure TFormPFXSourceEditor.ButtonSrcPositionDispersionRangeClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsObjectEffectPerlin then
  begin
    X := TOSWSourcePFXEffect(ObjectEffect).PositionDispersionRange.X;
    Y := TOSWSourcePFXEffect(ObjectEffect).PositionDispersionRange.Y;
    Z := TOSWSourcePFXEffect(ObjectEffect).PositionDispersionRange.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWSourcePFXEffect(ObjectEffect).PositionDispersionRange.AsAffineVector := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditSrcPositionDispersionRange,
        TOSWSourcePFXEffect(ObjectEffect).PositionDispersionRange.AsString);
    end;
  end;
end;

procedure TFormPFXSourceEditor.EditSrcParticleIntervalChange(Sender: TObject);
begin
  if IsObjectEffectPerlin then
    TOSWSourcePFXEffect(ObjectEffect).ParticleInterval := StrToFloatDef(EditSrcParticleInterval.Text,
      TOSWSourcePFXEffect(ObjectEffect).ParticleInterval);
end;

procedure TFormPFXSourceEditor.ComboBoxSrcVelocityModeChange(Sender: TObject);
begin
  if IsObjectEffectPerlin then
    TOSWSourcePFXEffect(ObjectEffect).VelocityMode := TOSWSourcePFXVelocityMode(ComboBoxSrcVelocityMode.ItemIndex);
end;

procedure TFormPFXSourceEditor.ComboBoxSrcDispersionModeChange(Sender: TObject);
begin
  if IsObjectEffectPerlin then
    TOSWSourcePFXEffect(ObjectEffect).DispersionMode :=
      TOSWSourcePFXDispersionMode(ComboBoxSrcDispersionMode.ItemIndex);
end;

procedure TFormPFXSourceEditor.EditSrcRotationDispersionChange(Sender: TObject);
begin
  if IsObjectEffectPerlin then
    TOSWSourcePFXEffect(ObjectEffect).RotationDispersion := StrToFloatDef(EditSrcRotationDispersion.Text,
      TOSWSourcePFXEffect(ObjectEffect).RotationDispersion);
end;

procedure TFormPFXSourceEditor.CheckBoxSrcEnabledClick(Sender: TObject);
begin
  if IsObjectEffectPerlin then
    TOSWSourcePFXEffect(ObjectEffect).Enabled := CheckBoxSrcEnabled.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxSrcDisabledIfOwnerInvisibleClick(Sender: TObject);
begin
  if IsObjectEffectPerlin then
    TOSWSourcePFXEffect(ObjectEffect).DisabledIfOwnerInvisible := CheckBoxSrcDisabledIfOwnerInvisible.Checked;
end;

procedure TFormPFXSourceEditor.EditSrcEffectScaleChange(Sender: TObject);
begin
  if IsObjectEffectPerlin then
    TOSWSourcePFXEffect(ObjectEffect).EffectScale := StrToFloatDef(EditSrcEffectScale.Text,
      TOSWSourcePFXEffect(ObjectEffect).EffectScale);
end;

procedure TFormPFXSourceEditor.EditSrcLifeTimeChange(Sender: TObject);
begin
  if IsObjectEffectPerlin then
    TOSWSourcePFXEffect(ObjectEffect).LifeTime := StrToFloatDef(EditSrcLifeTime.Text,
      TOSWSourcePFXEffect(ObjectEffect).LifeTime);
end;

procedure TFormPFXSourceEditor.EditSrcMinExpInitSpeedChange(Sender: TObject);
begin
  if IsObjectEffectPerlin then
    TOSWSourcePFXEffect(ObjectEffect).MinExpInitSpeed := StrToFloatDef(EditSrcMinExpInitSpeed.Text,
      TOSWSourcePFXEffect(ObjectEffect).MinExpInitSpeed);
end;

procedure TFormPFXSourceEditor.EditSrcExpNumbParticlesChange(Sender: TObject);
var
  Value: Integer;
begin
  if IsObjectEffectPerlin then
  begin
    Value := StrToIntDef(EditSrcExpNumbParticles.Text, TOSWSourcePFXEffect(ObjectEffect).ExpNumbParticles);
    TOSWSourcePFXEffect(ObjectEffect).ExpNumbParticles := Value;
  end;
end;

procedure TFormPFXSourceEditor.EditSrcMaxExpInitSpeedChange(Sender: TObject);
begin
  if IsObjectEffectPerlin then
    TOSWSourcePFXEffect(ObjectEffect).MaxExpInitSpeed := StrToFloatDef(EditSrcMaxExpInitSpeed.Text,
      TOSWSourcePFXEffect(ObjectEffect).MaxExpInitSpeed);
end;

procedure TFormPFXSourceEditor.ComboBoxSrcProgressModeChange(Sender: TObject);
begin
  if IsObjectEffectPerlin then
    TOSWSourcePFXEffect(ObjectEffect).ProgressMode := TOSWSourcePFXProgressMode(ComboBoxSrcProgressMode.ItemIndex);
end;

procedure TFormPFXSourceEditor.EditSrcSleepTimeChange(Sender: TObject);
begin
  if IsObjectEffectPerlin then
    TOSWSourcePFXEffect(ObjectEffect).SleepTime := StrToFloatDef(EditSrcSleepTime.Text,
      TOSWSourcePFXEffect(ObjectEffect).SleepTime);
end;

procedure TFormPFXSourceEditor.ButtonLibManagerClick(Sender: TObject);
var
  Manager: TOSWCadenceAbleComponent;
  I: Integer;
begin
  if ObjectEffect <> nil then
  begin
    if IsSelectedPFXLibSource and (SelectedPFXLibSource.PFXItem <> nil) and
      (SelectedPFXLibSource.PFXItem.Manager <> nil) then
    begin
      if IsObjectEffectPerlin then
      begin
        FormPFXPerlin.PerlinPFXManager := TOSWPerlinPFXManager(SelectedPFXLibSource.PFXItem.Manager);
        FormPFXPerlin.Caption := 'PFXPerlin editor [' +
          TOSWPerlinPFXManager(SelectedPFXLibSource.PFXItem.Manager).ManagerName + ']';
        FormPFXPerlin.Show;
      end
      else if IsObjectEffectFire then
      begin
        FormPFXFire.FireFXManager := TOSWFireFXManager(SelectedPFXLibSource.PFXItem.Manager);
        FormPFXFire.Caption := 'PFXFire editor [' +
          TOSWFireFXManager(SelectedPFXLibSource.PFXItem.Manager).ManagerName + ']';
        FormPFXFire.Show;
      end
      else if IsObjectEffectTracer then
      begin
        FormPFXTracer.TracerFXManager := TXTracerFXManager(SelectedPFXLibSource.PFXItem.Manager);
        FormPFXTracer.Caption := 'PFXTracer editor [' +
          TXTracerFXManager(SelectedPFXLibSource.PFXItem.Manager).LibManagerName + ']';
        FormPFXTracer.Show;
      end
      else if IsObjectEffectThor then
      begin
        FormPFXThor.ThorFXManager := TOSWThorFXManager(SelectedPFXLibSource.PFXItem.Manager);
        FormPFXThor.Caption := 'PFXThor editor [' +
          TOSWBThorFX(ObjectEffect).Manager.ManagerName + ']';
        FormPFXThor.Show;
      end
      else if IsObjectEffectFountain then
      begin
        FormPFXFountain.FountainFXManager := TOSWFountainFXManager(SelectedPFXLibSource.PFXItem.Manager);
        FormPFXFountain.Caption := 'PFXFountain editor [' +
          TOSWFountainFXManager(SelectedPFXLibSource.PFXItem.Manager).ManagerName + ']';
        FormPFXFountain.Show;
      end
      else if IsObjectEffectTrail then
      begin
        FormPFXTrail.TrailFXManager := TOSWTrailFXManager(SelectedPFXLibSource.PFXItem.Manager);
        FormPFXTrail.Caption := 'PFXTrail editor [' +
          TOSWTrailFXManager(SelectedPFXLibSource.PFXItem.Manager).ManagerName + ']';
        FormPFXTrail.Show;
      end
      else if IsObjectEffectAtmosphere then
      begin
        FormPFXAtmosphere.AtmosphereFXManager := TOSWAtmosphereFXManager(SelectedPFXLibSource.PFXItem.Manager);
        FormPFXAtmosphere.Caption := 'PFXAtmosphere editor [' +
          TOSWAtmosphereFXManager(SelectedPFXLibSource.PFXItem.Manager).ManagerName + ']';
        FormPFXAtmosphere.Show;
      end
      else if IsObjectEffectSprite then
      begin
        FormPFXSprite.SpriteFXManager := TOSWSpriteFXManager(SelectedPFXLibSource.PFXItem.Manager);
        FormPFXSprite.Caption := 'PFXSprite editor [' +
          TOSWSpriteFXManager(SelectedPFXLibSource.PFXItem.Manager).ManagerName + ']';
        FormPFXSprite.Show;
      end
      else if IsObjectEffectAnimatedSprite then
      begin
        FormPFXAnimatedSprite.AnimatedSpriteFXManager :=
          TOSWAnimatedSpriteFXManager(SelectedPFXLibSource.PFXItem.Manager);
        FormPFXAnimatedSprite.Caption := 'PFXAnimatedSprite editor [' +
          TOSWAnimatedSpriteFXManager(SelectedPFXLibSource.PFXItem.Manager).ManagerName + ']';
        FormPFXAnimatedSprite.Show;
      end;
    end
    else if IsSelectedObjectEffect then
    begin
      if IsObjectEffectPerlin then
        Manager := TOSWSourcePFXEffect(ObjectEffect).Manager
      else if IsObjectEffectFire then
        Manager := TOSWBFireFX(ObjectEffect).Manager
      else if IsObjectEffectTracer then
        Manager := TXTracerFX(ObjectEffect).Manager
      else if IsObjectEffectThor then
        Manager := TOSWBThorFX(ObjectEffect).Manager
      else if IsObjectEffectFountain then
        Manager := TOSWBFountainFX(ObjectEffect).Manager
      else if IsObjectEffectTrail then
        Manager := TOSWBTrailFX(ObjectEffect).Manager
      else if IsObjectEffectAtmosphere then
        Manager := TOSWBAtmosphereFX(ObjectEffect).Manager
      else if IsObjectEffectSprite then
        Manager := TOSWBSpriteFX(ObjectEffect).Manager
      else if IsObjectEffectAnimatedSprite then
        Manager := TOSWBAnimatedSpriteFX(ObjectEffect).Manager;
      for I := 0 to PFXSourceLibrary.PFXCollection.Count - 1 do
        if PFXSourceLibrary.PFXCollection[I].Manager = Manager then
        begin
          if IsObjectEffectPerlin then
          begin
            FormPFXPerlin.PerlinPFXManager := TOSWPerlinPFXManager(TOSWSourcePFXEffect(ObjectEffect).Manager);
            FormPFXPerlin.Caption := 'PFXPerlin editor [' +
              TOSWPerlinPFXManager(TOSWSourcePFXEffect(ObjectEffect).Manager).ManagerName + ']';
            FormPFXPerlin.Show;
          end
          else if IsObjectEffectFire then
          begin
            FormPFXFire.FireFXManager := TOSWBFireFX(ObjectEffect).Manager;
            FormPFXFire.Caption := 'PFXFire editor [' +
              TOSWBFireFX(ObjectEffect).Manager.ManagerName + ']';
            FormPFXFire.Show;
          end
          else if IsObjectEffectTracer then
          begin
            FormPFXTracer.TracerFXManager := TXTracerFX(ObjectEffect).Manager;
            FormPFXTracer.Caption := 'PFXTracer editor [' +
              TXTracerFX(ObjectEffect).Manager.LibManagerName + ']';
            FormPFXTracer.Show;
          end
          else if IsObjectEffectThor then
          begin
            FormPFXThor.ThorFXManager := TOSWBThorFX(ObjectEffect).Manager;
            FormPFXThor.Caption := 'PFXThor editor [' +
              TOSWBThorFX(ObjectEffect).Manager.ManagerName + ']';
            FormPFXThor.Show;
          end
          else if IsObjectEffectFountain then
          begin
            FormPFXFountain.FountainFXManager := TOSWBFountainFX(ObjectEffect).Manager;
            FormPFXFountain.Caption := 'PFXFountain editor [' +
              TOSWBFountainFX(ObjectEffect).Manager.ManagerName + ']';
            FormPFXFountain.Show;
          end
          else if IsObjectEffectTrail then
          begin
            FormPFXTrail.TrailFXManager := TOSWBTrailFX(ObjectEffect).Manager;
            FormPFXTrail.Caption := 'PFXTrail editor [' +
              TOSWBTrailFX(ObjectEffect).Manager.ManagerName + ']';
            FormPFXTrail.Show;
          end
          else if IsObjectEffectAtmosphere then
          begin
            FormPFXAtmosphere.AtmosphereFXManager := TOSWBAtmosphereFX(ObjectEffect).Manager;
            FormPFXAtmosphere.Caption := 'PFXAtmosphere editor [' +
              TOSWBAtmosphereFX(ObjectEffect).Manager.ManagerName + ']';
            FormPFXAtmosphere.Show;
          end
          else if IsObjectEffectSprite then
          begin
            FormPFXSprite.SpriteFXManager := TOSWBSpriteFX(ObjectEffect).Manager;
            FormPFXSprite.Caption := 'PFXSprite editor [' +
              TOSWBSpriteFX(ObjectEffect).Manager.ManagerName + ']';
            FormPFXSprite.Show;
          end
          else if IsObjectEffectAnimatedSprite then
          begin
            FormPFXAnimatedSprite.AnimatedSpriteFXManager := TOSWBAnimatedSpriteFX(ObjectEffect).Manager;
            FormPFXAnimatedSprite.Caption := 'PFXAnimatedSprite editor [' +
              TOSWBAnimatedSpriteFX(ObjectEffect).Manager.ManagerName + ']';
            FormPFXAnimatedSprite.Show;
          end;
          Break;
        end;
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonCreateEffectClick(Sender: TObject);
var
  Effect: TOSWObjectEffect;
begin
  if (SelectedPFXLibSource <> nil) and (GameObjectEffects <> nil) then
  begin
    Effect := SelectedPFXLibSource.GetEffect(GameObjectEffects, SelectedPFXLibSource.LibSourceName);
    if Effect = nil then
      SelectedPFXLibSource.GetOrCreateEffect(GameObjectEffects, SelectedPFXLibSource.LibSourceName)
    else
      SelectedPFXLibSource.SetupEffect(Effect);
    ObjectEffects := ObjectEffects;
  end;
end;

procedure TFormPFXSourceEditor.ButtonAssignToEffectClick(Sender: TObject);
begin
  if (SelectedPFXLibSource <> nil) and (GameObjectEffects <> nil) and (SelectedObjectEffect <> nil) then
  begin
    if SelectedPFXLibSource.EffectClass = SelectedObjectEffect.ClassType then
      SelectedPFXLibSource.SetupEffect(SelectedObjectEffect)
    else
    begin
      SelectedObjectEffect.Destroy;
      SelectedPFXLibSource.GetOrCreateEffect(GameObjectEffects, SelectedPFXLibSource.LibSourceName);
    end;
    ObjectEffects := ObjectEffects;
  end;
end;

procedure TFormPFXSourceEditor.ListBoxEffectsClick(Sender: TObject);
begin
  if SelectedObjectEffect <> nil then
    FActiveListBox := ListBoxEffects
  else if SelectedPFXLibSource <> nil then
    FActiveListBox := ListBoxPFXSourceLibrary
  else if AbstractObjectEffect <> nil then
    FActiveListBox := ListBoxEffects
  else
    FActiveListBox := nil;
  if SelectedObjectEffect <> nil then
  begin
    ResetGroupBoxPFXLibSource;
    EnableGroupBoxPFXLibSource;
    FillGroupBoxPFXLibSource;
  end
  else
  begin
    ResetGroupBoxPFXLibSource;
    DisableGroupBoxPFXLibSource;
  end;
  EnableObjectEffects;
  if IsSelectedPFXLibSource then
    ListBoxPFXSourceLibrary.Color := clWindow
  else
    ListBoxPFXSourceLibrary.Color := clSilver;
  if IsSelectedObjectEffect then
    ListBoxEffects.Color := clWindow
  else
    ListBoxEffects.Color := clSilver;
  ListBoxPFXSourceLibrary.Hide;
  ListBoxPFXSourceLibrary.Show;
  ListBoxEffects.Hide;
  ListBoxEffects.Show;
end;

procedure TFormPFXSourceEditor.ButtonDeleteEffectClick(Sender: TObject);
begin
  if SelectedObjectEffect <> nil then
  begin
    SelectedObjectEffect.Destroy;
    ObjectEffects := ObjectEffects;
    SelectedPFXLibSource := nil;
  end
  else if AbstractObjectEffect <> nil then
  begin
    AbstractObjectEffect.Destroy;
    ObjectEffects := ObjectEffects;
    SelectedPFXLibSource := nil;
  end;
end;

procedure TFormPFXSourceEditor.ButtonAssignToSourceClick(Sender: TObject);
begin
  if (SelectedPFXLibSource <> nil) and (SelectedObjectEffect <> nil) then
  begin
    SelectedPFXLibSource.AssignData(SelectedObjectEffect);
    ObjectEffects := ObjectEffects;
  end;
end;

procedure TFormPFXSourceEditor.DoSingleParser(Sender: TObject);
var
  Stream: TStringStream;
  Parser: TOSWParserEx;
  Struct: TOSWParserStruct;
begin
  if ObjectEffect <> nil then
  begin
    Stream := TStringStream.Create('');
    Stream.WriteString(MemoEditor.Text);
    Parser := TOSWParserEx.Create;
    Stream.Seek(0, soBeginning);
    Parser.LoadFromStream(Stream);
    if Parser.Count > 0 then
    begin
      Struct := Parser.Section[0];
      ObjectEffect.LoadFromStruct(Struct);
      if IsSelectedPFXLibSource then
        ListBoxPFXSourceLibraryClick(Sender)
      else if IsSelectedObjectEffect then
        ListBoxEffectsClick(Sender);
    end;
    Parser.Free;
    Stream.Free;
  end;
  MemoEditor.Text := '';
  MemoEditor.OnApply := nil;
  MemoEditor.OnEnter := nil;
  MemoEditor.OnExit := nil;
  MemoEditor.Hide;
end;

procedure TFormPFXSourceEditor.DoFullParser(Sender: TObject);
begin
  MemoEditor.Text := '';
  MemoEditor.OnApply := nil;
  MemoEditor.OnEnter := nil;
  MemoEditor.OnExit := nil;
  MemoEditor.Hide;
end;

procedure TFormPFXSourceEditor.ButtonSingleParserClick(Sender: TObject);
var
  Stream: TStringStream;
  Parser: TOSWParserEx;
  Struct: TOSWParserStruct;
begin
  if ObjectEffect <> nil then
  begin
    Stream := TStringStream.Create('');
    Parser := TOSWParserEx.Create;
    Struct := Parser.AddSection(nil, '', '', '');
    ObjectEffect.SaveToStruct(Struct);
    Parser.SaveToStream(Stream);
    MemoEditor.Text := Stream.DataString;
    MemoEditor.OnApply := DoSingleParser;
    MemoEditor.Show;
    Parser.Free;
    Stream.Free;
  end;
end;

procedure TFormPFXSourceEditor.ButtonFullParserClick(Sender: TObject);
var
  I: Integer;
  Stream: TStringStream;
  Parser: TOSWParserEx;
  Effect: TOSWObjectEffect;
begin
  if (ObjectEffects <> nil) and (FObjectEffects <> nil) then
  begin
    Stream := TStringStream.Create('');
    Parser := TOSWParserEx.Create;
    for I := 0 to ObjectEffects.Count - 1 do
    begin
      Effect := ObjectEffects.Effect[I];
      Effect.SaveToStruct(Parser.AddSection(nil, '', '', ''));
    end;
    Parser.SaveToStream(Stream);
    MemoEditor.Text := Stream.DataString;
    MemoEditor.OnApply := DoFullParser;
    MemoEditor.Show;
    Parser.Free;
    Stream.Free;
  end
  else
    ButtonSingleParserClick(Sender);
end;

procedure TFormPFXSourceEditor.ButtonBThorFXTargetClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsObjectEffectThor then
  begin
    X := TOSWBThorFX(ObjectEffect).Target.X;
    Y := TOSWBThorFX(ObjectEffect).Target.Y;
    Z := TOSWBThorFX(ObjectEffect).Target.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWBThorFX(ObjectEffect).Target.AsAffineVector := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditBThorFXTarget, TOSWBThorFX(ObjectEffect).Target.AsString);
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonBThorFXOffsetClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsObjectEffectThor then
  begin
    X := TOSWBThorFX(ObjectEffect).Offset.X;
    Y := TOSWBThorFX(ObjectEffect).Offset.Y;
    Z := TOSWBThorFX(ObjectEffect).Offset.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWBThorFX(ObjectEffect).Offset.AsAffineVector := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditBThorFXOffset, TOSWBThorFX(ObjectEffect).Offset.AsString);
    end;
  end;
end;

procedure TFormPFXSourceEditor.EditBThorFXGlowSizeChange(Sender: TObject);
begin
  if IsObjectEffectThor then
    TOSWBThorFX(ObjectEffect).GlowSize := StrToFloatDef(EditBThorFXGlowSize.Text, TOSWBThorFX(ObjectEffect).GlowSize);
end;

procedure TFormPFXSourceEditor.EditBThorFXVibrateChange(Sender: TObject);
begin
  if IsObjectEffectThor then
    TOSWBThorFX(ObjectEffect).Vibrate := StrToFloatDef(EditBThorFXVibrate.Text, TOSWBThorFX(ObjectEffect).Vibrate);
end;

procedure TFormPFXSourceEditor.ButtonBThorFXInnerColorClick(Sender: TObject);
var
  Color: TVector;
begin
  if IsObjectEffectThor then
  begin
    SetVector(Color, TOSWBThorFX(ObjectEffect).InnerColor.Color);
    if ColorEditorForm.Execute(Color) then
    begin
      TOSWBThorFX(ObjectEffect).InnerColor.ColorVector := Color;
      TXFrmTools.SetValue(EditBThorFXInnerColor, TOSWBThorFX(ObjectEffect).InnerColor.AsString);
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonBThorFXOuterColorClick(Sender: TObject);
var
  Color: TVector;
begin
  if IsObjectEffectThor then
  begin
    SetVector(Color, TOSWBThorFX(ObjectEffect).OuterColor.Color);
    if ColorEditorForm.Execute(Color) then
    begin
      TOSWBThorFX(ObjectEffect).OuterColor.ColorVector := Color;
      TXFrmTools.SetValue(EditBThorFXOuterColor, TOSWBThorFX(ObjectEffect).OuterColor.AsString);
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonBThorFXCoreColorClick(Sender: TObject);
var
  Color: TVector;
begin
  if IsObjectEffectThor then
  begin
    SetVector(Color, TOSWBThorFX(ObjectEffect).CoreColor.Color);
    if ColorEditorForm.Execute(Color) then
    begin
      TOSWBThorFX(ObjectEffect).CoreColor.ColorVector := Color;
      TXFrmTools.SetValue(EditBThorFXCoreColor, TOSWBThorFX(ObjectEffect).CoreColor.AsString);
    end;
  end;
end;

procedure TFormPFXSourceEditor.CheckBoxBThorFXGlowClick(Sender: TObject);
begin
  if IsObjectEffectThor then
    TOSWBThorFX(ObjectEffect).Glow := CheckBoxBThorFXGlow.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBThorFXCoreClick(Sender: TObject);
begin
  if IsObjectEffectThor then
    TOSWBThorFX(ObjectEffect).Core := CheckBoxBThorFXCore.Checked;
end;

procedure TFormPFXSourceEditor.EditBThorFXWildnessChange(Sender: TObject);
begin
  if IsObjectEffectThor then
    TOSWBThorFX(ObjectEffect).Wildness := StrToFloatDef(EditBThorFXWildness.Text, TOSWBThorFX(ObjectEffect).Wildness);
end;

procedure TFormPFXSourceEditor.CheckBoxBThorFXZWriteClick(Sender: TObject);
begin
  if IsObjectEffectThor then
    TOSWBThorFX(ObjectEffect).ZWrite := CheckBoxBThorFXZWrite.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBThorFXZTestClick(Sender: TObject);
begin
  if IsObjectEffectThor then
    TOSWBThorFX(ObjectEffect).ZTest := CheckBoxBThorFXZTest.Checked;
end;

procedure TFormPFXSourceEditor.EditBThorFXOnCalcPointStateChange(Sender: TObject);
begin
  if IsObjectEffectThor then
    TOSWBThorFX(ObjectEffect).OnCalcPointState := EditBThorFXOnCalcPointState.Text;
end;

procedure TFormPFXSourceEditor.ComboBoxBThorFXCoreBlendingModeChange(Sender: TObject);
begin
  if IsObjectEffectThor then
    TOSWBThorFX(ObjectEffect).CoreBlendingMode := TBlendingMode(ComboBoxBThorFXCoreBlendingMode.ItemIndex);
end;

procedure TFormPFXSourceEditor.ComboBoxBThorFXGlowBlendingModeChange(Sender: TObject);
begin
  if IsObjectEffectThor then
    TOSWBThorFX(ObjectEffect).GlowBlendingMode := TBlendingMode(ComboBoxBThorFXGlowBlendingMode.ItemIndex);
end;

procedure TFormPFXSourceEditor.ComboBoxLibManagerChange(Sender: TObject);
begin
  if IsSelectedPFXLibSource then
  begin
    SelectedPFXLibSource.LibManagerIndex := ComboBoxLibManager.ItemIndex;
    ListBoxPFXSourceLibraryClick(Sender);
  end;
end;

procedure TFormPFXSourceEditor.ComboBoxSrcPositionModeChange(Sender: TObject);
begin
  if IsObjectEffectPerlin then
    TOSWSourcePFXEffect(ObjectEffect).PositionMode := TOSWSourcePFXPositionMode(ComboBoxSrcPositionMode.ItemIndex);
end;

procedure TFormPFXSourceEditor.CheckBoxBFountainFXZTestClick(Sender: TObject);
begin
  if IsObjectEffectFountain then
    TOSWBFountainFX(ObjectEffect).ZTest := CheckBoxBFountainFXZTest.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBFountainFXActivedClick(Sender: TObject);
begin
  if IsObjectEffectFountain then
    TOSWBFountainFX(ObjectEffect).Actived := CheckBoxBFountainFXActived.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBFountainFXBoundingClick(Sender: TObject);
begin
  if IsObjectEffectFountain then
    TOSWBFountainFX(ObjectEffect).Bounding := CheckBoxBFountainFXBounding.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBFountainFXZWriteClick(Sender: TObject);
begin
  if IsObjectEffectFountain then
    TOSWBFountainFX(ObjectEffect).ZWrite := CheckBoxBFountainFXZWrite.Checked;
end;

procedure TFormPFXSourceEditor.EditBFountainFXMaxParticlesChange(Sender: TObject);
var
  Value: Integer;
begin
  if IsObjectEffectFountain then
  begin
    Value := StrToIntDef(EditBFountainFXMaxParticles.Text, TOSWBFountainFX(ObjectEffect).MaxParticles);
    TOSWBFountainFX(ObjectEffect).MaxParticles := Value;
  end;
end;

procedure TFormPFXSourceEditor.EditBFountainFXAddPerTimeChange(Sender: TObject);
var
  Value: Integer;
begin
  if IsObjectEffectFountain then
  begin
    Value := StrToIntDef(EditBFountainFXAddPerTime.Text, TOSWBFountainFX(ObjectEffect).AddPerTime);
    TOSWBFountainFX(ObjectEffect).AddPerTime := Value;
  end;
end;

procedure TFormPFXSourceEditor.EditBFountainFXDelPerTimeChange(Sender: TObject);
var
  Value: Integer;
begin
  if IsObjectEffectFountain then
  begin
    Value := StrToIntDef(EditBFountainFXDelPerTime.Text, TOSWBFountainFX(ObjectEffect).DelPerTime);
    TOSWBFountainFX(ObjectEffect).DelPerTime := Value;
  end;
end;

procedure TFormPFXSourceEditor.EditBFountainFXVelocityMaxChange(Sender: TObject);
var
  Value: Integer;
begin
  if IsObjectEffectFountain then
  begin
    Value := StrToIntDef(EditBFountainFXVelocityMax.Text, TOSWBFountainFX(ObjectEffect).VelocityMax);
    TOSWBFountainFX(ObjectEffect).VelocityMax := Value;
  end;
end;

procedure TFormPFXSourceEditor.EditBFountainFXVelocityMinChange(Sender: TObject);
var
  Value: Integer;
begin
  if IsObjectEffectFountain then
  begin
    Value := StrToIntDef(EditBFountainFXVelocityMin.Text, TOSWBFountainFX(ObjectEffect).VelocityMin);
    TOSWBFountainFX(ObjectEffect).VelocityMin := Value;
  end;
end;

procedure TFormPFXSourceEditor.EditBFountainFXAngleStartMaxChange(Sender: TObject);
begin
  if IsObjectEffectFountain then
    TOSWBFountainFX(ObjectEffect).AngleStartMax := StrToIntDef(EditBFountainFXAngleStartMax.Text,
      TOSWBFountainFX(ObjectEffect).AngleStartMax);
end;

procedure TFormPFXSourceEditor.EditBFountainFXAngleStartMinChange(Sender: TObject);
begin
  if IsObjectEffectFountain then
    TOSWBFountainFX(ObjectEffect).AngleStartMin := StrToIntDef(EditBFountainFXAngleStartMin.Text,
      TOSWBFountainFX(ObjectEffect).AngleStartMin);
end;

procedure TFormPFXSourceEditor.EditBFountainFXFloorChange(Sender: TObject);
begin
  if IsObjectEffectFountain then
    TOSWBFountainFX(ObjectEffect).Floor := StrToFloatDef(EditBFountainFXFloor.Text,
      TOSWBFountainFX(ObjectEffect).Floor);
end;

procedure TFormPFXSourceEditor.EditBFountainFXPositionDispersionChange(Sender: TObject);
begin
  if IsObjectEffectFountain then
    TOSWBFountainFX(ObjectEffect).PositionDispersion := StrToFloatDef(EditBFountainFXPositionDispersion.Text,
      TOSWBFountainFX(ObjectEffect).PositionDispersion);
end;

procedure TFormPFXSourceEditor.EditBFountainFXFountainSizeMinChange(Sender: TObject);
begin
  if IsObjectEffectFountain then
    TOSWBFountainFX(ObjectEffect).FountainSizeMin := StrToFloatDef(EditBFountainFXFountainSizeMin.Text,
      TOSWBFountainFX(ObjectEffect).FountainSizeMin);
end;

procedure TFormPFXSourceEditor.EditBFountainFXFountainSizeMaxChange(Sender: TObject);
begin
  if IsObjectEffectFountain then
    TOSWBFountainFX(ObjectEffect).FountainSizeMax := StrToFloatDef(EditBFountainFXFountainSizeMax.Text,
      TOSWBFountainFX(ObjectEffect).FountainSizeMax);
end;

procedure TFormPFXSourceEditor.EditBFountainFXParticlesSizeMaxChange(Sender: TObject);
var
  Value: Integer;
begin
  if IsObjectEffectFountain then
  begin
    Value := StrToIntDef(EditBFountainFXParticlesSizeMax.Text, TOSWBFountainFX(ObjectEffect).ParticlesSizeMax);
    TOSWBFountainFX(ObjectEffect).ParticlesSizeMax := Value;
  end;
end;

procedure TFormPFXSourceEditor.EditBFountainFXParticlesSizeMinChange(Sender: TObject);
var
  Value: Integer;
begin
  if IsObjectEffectFountain then
  begin
    Value := StrToIntDef(EditBFountainFXParticlesSizeMin.Text, TOSWBFountainFX(ObjectEffect).ParticlesSizeMin);
    TOSWBFountainFX(ObjectEffect).ParticlesSizeMin := Value;
  end;
end;

procedure TFormPFXSourceEditor.EditBFountainFXBoundingFactorMaxChange(Sender: TObject);
begin
  if IsObjectEffectFountain then
    TOSWBFountainFX(ObjectEffect).BoundingFactorMax := StrToFloatDef(EditBFountainFXBoundingFactorMax.Text,
      TOSWBFountainFX(ObjectEffect).BoundingFactorMax);
end;

procedure TFormPFXSourceEditor.EditBFountainFXBoundingFactorMinChange(Sender: TObject);
begin
  if IsObjectEffectFountain then
    TOSWBFountainFX(ObjectEffect).BoundingFactorMin := StrToFloatDef(EditBFountainFXBoundingFactorMin.Text,
      TOSWBFountainFX(ObjectEffect).BoundingFactorMin);
end;

procedure TFormPFXSourceEditor.EditBFountainFXParticleMassMinChange(Sender: TObject);
begin
  if IsObjectEffectFountain then
    TOSWBFountainFX(ObjectEffect).ParticleMassMin := StrToFloatDef(EditBFountainFXParticleMassMin.Text,
      TOSWBFountainFX(ObjectEffect).ParticleMassMin);
end;

procedure TFormPFXSourceEditor.EditBFountainFXParticleMassMaxChange(Sender: TObject);
begin
  if IsObjectEffectFountain then
    TOSWBFountainFX(ObjectEffect).ParticleMassMax := StrToFloatDef(EditBFountainFXParticleMassMax.Text,
      TOSWBFountainFX(ObjectEffect).ParticleMassMax);
end;

procedure TFormPFXSourceEditor.EditBFountainFXTimesFactorMinChange(Sender: TObject);
begin
  if IsObjectEffectFountain then
    TOSWBFountainFX(ObjectEffect).TimesFactorMin := StrToFloatDef(EditBFountainFXTimesFactorMin.Text,
      TOSWBFountainFX(ObjectEffect).TimesFactorMin);
end;

procedure TFormPFXSourceEditor.EditBFountainFXTimesFactorMaxChange(Sender: TObject);
begin
  if IsObjectEffectFountain then
    TOSWBFountainFX(ObjectEffect).TimesFactorMax := StrToFloatDef(EditBFountainFXTimesFactorMax.Text,
      TOSWBFountainFX(ObjectEffect).TimesFactorMax);
end;

procedure TFormPFXSourceEditor.EditBFountainFXLifeFactorMinChange(Sender: TObject);
begin
  if IsObjectEffectFountain then
    TOSWBFountainFX(ObjectEffect).LifeFactorMin := StrToFloatDef(EditBFountainFXLifeFactorMin.Text,
      TOSWBFountainFX(ObjectEffect).LifeFactorMin);
end;

procedure TFormPFXSourceEditor.EditBFountainFXLifeFactorMaxChange(Sender: TObject);
begin
  if IsObjectEffectFountain then
    TOSWBFountainFX(ObjectEffect).LifeFactorMax := StrToFloatDef(EditBFountainFXLifeFactorMax.Text,
      TOSWBFountainFX(ObjectEffect).LifeFactorMax);
end;

procedure TFormPFXSourceEditor.ButtonBFountainFXPositionDispersionRangeClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsObjectEffectFountain then
  begin
    X := TOSWBFountainFX(ObjectEffect).PositionDispersionRange[0];
    Y := TOSWBFountainFX(ObjectEffect).PositionDispersionRange[1];
    Z := TOSWBFountainFX(ObjectEffect).PositionDispersionRange[2];
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWBFountainFX(ObjectEffect).PositionDispersionRange := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditBFountainFXPositionDispersionRange, Format('(%g; %g; %g)',
        [TOSWBFountainFX(ObjectEffect).PositionDispersionRange[0],
        TOSWBFountainFX(ObjectEffect).PositionDispersionRange[1],
        TOSWBFountainFX(ObjectEffect).PositionDispersionRange[2]]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonBFountainFXScaleFactorClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsObjectEffectFountain then
  begin
    X := TOSWBFountainFX(ObjectEffect).ScaleFactor[0];
    Y := TOSWBFountainFX(ObjectEffect).ScaleFactor[1];
    Z := TOSWBFountainFX(ObjectEffect).ScaleFactor[2];
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWBFountainFX(ObjectEffect).ScaleFactor := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditBFountainFXScaleFactor, Format('(%g; %g; %g)',
        [TOSWBFountainFX(ObjectEffect).ScaleFactor[0], TOSWBFountainFX(ObjectEffect).ScaleFactor[1],
        TOSWBFountainFX(ObjectEffect).ScaleFactor[2]]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonBFountainFXColorStartClick(Sender: TObject);
var
  Color: TVector;
begin
  if IsObjectEffectFountain then
  begin
    SetVector(Color, TOSWBFountainFX(ObjectEffect).ColorStart);
    if ColorEditorForm.Execute(Color) then
    begin
      TOSWBFountainFX(ObjectEffect).ColorStart := Color;
      TXFrmTools.SetValue(EditBFountainFXColorStart, Format('(%g; %g; %g; %g)',
        [TOSWBFountainFX(ObjectEffect).ColorStart[0], TOSWBFountainFX(ObjectEffect).ColorStart[1],
        TOSWBFountainFX(ObjectEffect).ColorStart[2], TOSWBFountainFX(ObjectEffect).ColorStart[3]]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonBFountainFXColorEndClick(Sender: TObject);
var
  Color: TVector;
begin
  if IsObjectEffectFountain then
  begin
    SetVector(Color, TOSWBFountainFX(ObjectEffect).ColorEnd);
    if ColorEditorForm.Execute(Color) then
    begin
      TOSWBFountainFX(ObjectEffect).ColorEnd := Color;
      TXFrmTools.SetValue(EditBFountainFXColorEnd, Format('(%g; %g; %g; %g)',
        [TOSWBFountainFX(ObjectEffect).ColorEnd[0], TOSWBFountainFX(ObjectEffect).ColorEnd[1],
        TOSWBFountainFX(ObjectEffect).ColorEnd[2], TOSWBFountainFX(ObjectEffect).ColorEnd[3]]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.EditBFountainFXPowerScaleChange(Sender: TObject);
begin
  if IsObjectEffectFountain then
    TOSWBFountainFX(ObjectEffect).PowerScale := StrToFloatDef(EditBFountainFXPowerScale.Text,
      TOSWBFountainFX(ObjectEffect).PowerScale);
end;

procedure TFormPFXSourceEditor.EditBFountainFXStopScaleChange(Sender: TObject);
begin
  if IsObjectEffectFountain then
    TOSWBFountainFX(ObjectEffect).StopScale := StrToFloatDef(EditBFountainFXStopScale.Text,
      TOSWBFountainFX(ObjectEffect).StopScale);
end;

procedure TFormPFXSourceEditor.ButtonBFountainFXOffsetClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsObjectEffectFountain then
  begin
    X := TOSWBFountainFX(ObjectEffect).Offset[0];
    Y := TOSWBFountainFX(ObjectEffect).Offset[1];
    Z := TOSWBFountainFX(ObjectEffect).Offset[2];
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWBFountainFX(ObjectEffect).Offset := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditBFountainFXOffset, Format('(%g; %g; %g)', [TOSWBFountainFX(ObjectEffect).Offset[0],
        TOSWBFountainFX(ObjectEffect).Offset[1], TOSWBFountainFX(ObjectEffect).Offset[2]]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonBFountainFXDirectionClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsObjectEffectFountain then
  begin
    X := TOSWBFountainFX(ObjectEffect).Direction[0];
    Y := TOSWBFountainFX(ObjectEffect).Direction[1];
    Z := TOSWBFountainFX(ObjectEffect).Direction[2];
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWBFountainFX(ObjectEffect).Direction := VectorMake(X, Y, Z, TOSWBFountainFX(ObjectEffect).Direction[3]);
      TXFrmTools.SetValue(EditBFountainFXDirection, Format('(%g; %g; %g)',
        [TOSWBFountainFX(ObjectEffect).Direction[0], TOSWBFountainFX(ObjectEffect).Direction[1],
        TOSWBFountainFX(ObjectEffect).Direction[2]]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonBFountainFXUpClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsObjectEffectFountain then
  begin
    X := TOSWBFountainFX(ObjectEffect).Up[0];
    Y := TOSWBFountainFX(ObjectEffect).Up[1];
    Z := TOSWBFountainFX(ObjectEffect).Up[2];
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWBFountainFX(ObjectEffect).Up := VectorMake(X, Y, Z, TOSWBFountainFX(ObjectEffect).Up[3]);
      TXFrmTools.SetValue(EditBFountainFXUp, Format('(%g; %g; %g)', [TOSWBFountainFX(ObjectEffect).Up[0],
        TOSWBFountainFX(ObjectEffect).Up[1], TOSWBFountainFX(ObjectEffect).Up[2]]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.ComboBoxBFountainFXBlendingModeChange(Sender: TObject);
begin
  if IsObjectEffectFountain then
    TOSWBFountainFX(ObjectEffect).BlendingMode := TBlendingMode(ComboBoxBFountainFXBlendingMode.ItemIndex);
end;

procedure TFormPFXSourceEditor.ComboBoxBFountainFXSpritesPerTextureChange(Sender: TObject);
begin
  if IsObjectEffectFountain then
    TOSWBFountainFX(ObjectEffect).SpritesPerTexture :=
      TSpritesPerTexture(ComboBoxBFountainFXSpritesPerTexture.ItemIndex);
end;

procedure TFormPFXSourceEditor.EditBFountainFXLibMaterialNameChange(Sender: TObject);
begin
  if IsObjectEffectFountain then
    TOSWBFountainFX(ObjectEffect).LibMaterialName := EditBFountainFXLibMaterialName.Text;
end;

procedure TFormPFXSourceEditor.EditBFountainFXGravityChange(Sender: TObject);
begin
  if IsObjectEffectFountain then
    TOSWBFountainFX(ObjectEffect).Gravity := StrToFloatDef(EditBFountainFXGravity.Text,
      TOSWBFountainFX(ObjectEffect).Gravity);
end;

procedure TFormPFXSourceEditor.EditBFountainFXStartScaleChange(Sender: TObject);
begin
  if IsObjectEffectFountain then
    TOSWBFountainFX(ObjectEffect).StartScale := StrToFloatDef(EditBFountainFXStartScale.Text,
      TOSWBFountainFX(ObjectEffect).StartScale);
end;

procedure TFormPFXSourceEditor.EditBFountainFXPowerColorChange(Sender: TObject);
begin
  if IsObjectEffectFountain then
    TOSWBFountainFX(ObjectEffect).PowerColor := StrToFloatDef(EditBFountainFXPowerColor.Text,
      TOSWBFountainFX(ObjectEffect).PowerColor);
end;

procedure TFormPFXSourceEditor.EditBTrailFXVertLimitChange(Sender: TObject);
begin
  if IsObjectEffectTrail then
    TOSWBTrailFX(ObjectEffect).Trail.VertLimit := StrToIntDef(EditBTrailFXVertLimit.Text,
      TOSWBTrailFX(ObjectEffect).Trail.VertLimit);
end;

procedure TFormPFXSourceEditor.EditBTrailFXTimeLimitChange(Sender: TObject);
begin
  if IsObjectEffectTrail then
    TOSWBTrailFX(ObjectEffect).Trail.TimeLimit := StrToFloatDef(EditBTrailFXTimeLimit.Text,
      TOSWBTrailFX(ObjectEffect).Trail.TimeLimit);
end;

procedure TFormPFXSourceEditor.EditBTrailFXMinDistanceChange(Sender: TObject);
begin
  if IsObjectEffectTrail then
    TOSWBTrailFX(ObjectEffect).Trail.MinDistance := StrToFloatDef(EditBTrailFXMinDistance.Text,
      TOSWBTrailFX(ObjectEffect).Trail.MinDistance);
end;

procedure TFormPFXSourceEditor.EditBTrailFXAlphaChange(Sender: TObject);
begin
  if IsObjectEffectTrail then
    TOSWBTrailFX(ObjectEffect).Trail.Alpha := StrToFloatDef(EditBTrailFXAlpha.Text,
      TOSWBTrailFX(ObjectEffect).Trail.Alpha);
end;

procedure TFormPFXSourceEditor.CheckBoxBTrailFXAlphaFadeClick(Sender: TObject);
begin
  if IsObjectEffectTrail then
    TOSWBTrailFX(ObjectEffect).Trail.AlphaFade := CheckBoxBTrailFXAlphaFade.Checked;
end;

procedure TFormPFXSourceEditor.EditBTrailFXUVScaleChange(Sender: TObject);
begin
  if IsObjectEffectTrail then
    TOSWBTrailFX(ObjectEffect).Trail.UVScale := StrToFloatDef(EditBTrailFXUVScale.Text,
      TOSWBTrailFX(ObjectEffect).Trail.UVScale);
end;

procedure TFormPFXSourceEditor.ComboBoxBTrailFXMarkStyleChange(Sender: TObject);
begin
  if IsObjectEffectTrail then
    TOSWBTrailFX(ObjectEffect).Trail.MarkStyle := TMarkStyle(ComboBoxBTrailFXMarkStyle.ItemIndex);
end;

procedure TFormPFXSourceEditor.EditBTrailFXMarkWidthChange(Sender: TObject);
begin
  if IsObjectEffectTrail then
    TOSWBTrailFX(ObjectEffect).Trail.MarkWidth := StrToFloatDef(EditBTrailFXMarkWidth.Text,
      TOSWBTrailFX(ObjectEffect).Trail.MarkWidth);
end;

procedure TFormPFXSourceEditor.CheckBoxBTrailFXEnabledClick(Sender: TObject);
begin
  if IsObjectEffectTrail then
    TOSWBTrailFX(ObjectEffect).Trail.Enabled := CheckBoxBTrailFXEnabled.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBTrailFXZWriteClick(Sender: TObject);
begin
  if IsObjectEffectTrail then
    TOSWBTrailFX(ObjectEffect).Trail.ZWrite := CheckBoxBTrailFXZWrite.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBTrailFXZTestClick(Sender: TObject);
begin
  if IsObjectEffectTrail then
    TOSWBTrailFX(ObjectEffect).Trail.ZTest := CheckBoxBTrailFXZTest.Checked;
end;

procedure TFormPFXSourceEditor.EditBTrailFXLibMaterialNameChange(Sender: TObject);
begin
  if IsObjectEffectTrail then
    TOSWBTrailFX(ObjectEffect).Trail.Material.LibMaterialName := EditBTrailFXLibMaterialName.Text;
end;

procedure TFormPFXSourceEditor.ButtonBTrailFXPositionClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsObjectEffectTrail then
  begin
    X := TOSWBTrailFX(ObjectEffect).Trail.Position.X;
    Y := TOSWBTrailFX(ObjectEffect).Trail.Position.Y;
    Z := TOSWBTrailFX(ObjectEffect).Trail.Position.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWBTrailFX(ObjectEffect).Trail.Position.AsAffineVector := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditBTrailFXPosition, Format('(%g; %g; %g)', [TOSWBTrailFX(ObjectEffect).Trail.Position.X,
        TOSWBTrailFX(ObjectEffect).Trail.Position.Y, TOSWBTrailFX(ObjectEffect).Trail.Position.Z]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonBTrailFXDirectionClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsObjectEffectTrail then
  begin
    X := TOSWBTrailFX(ObjectEffect).Trail.Direction.X;
    Y := TOSWBTrailFX(ObjectEffect).Trail.Direction.Y;
    Z := TOSWBTrailFX(ObjectEffect).Trail.Direction.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWBTrailFX(ObjectEffect).Trail.Direction.AsAffineVector := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditBTrailFXDirection, Format('(%g; %g; %g)',
        [TOSWBTrailFX(ObjectEffect).Trail.Direction.X, TOSWBTrailFX(ObjectEffect).Trail.Direction.Y,
        TOSWBTrailFX(ObjectEffect).Trail.Direction.Z]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonBTrailFXUpClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsObjectEffectTrail then
  begin
    X := TOSWBTrailFX(ObjectEffect).Trail.Up.X;
    Y := TOSWBTrailFX(ObjectEffect).Trail.Up.Y;
    Z := TOSWBTrailFX(ObjectEffect).Trail.Up.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWBTrailFX(ObjectEffect).Trail.Up.AsAffineVector := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditBTrailFXUp, Format('(%g; %g; %g)', [TOSWBTrailFX(ObjectEffect).Trail.Up.X,
        TOSWBTrailFX(ObjectEffect).Trail.Up.Y, TOSWBTrailFX(ObjectEffect).Trail.Up.Z]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.EditBAtmosphereFXSlicesChange(Sender: TObject);
begin
  if IsObjectEffectAtmosphere then
    TOSWBAtmosphereFX(ObjectEffect).Atmosphere.Slices := StrToIntDef(EditBAtmosphereFXSlices.Text,
      TOSWBAtmosphereFX(ObjectEffect).Atmosphere.Slices);
end;

procedure TFormPFXSourceEditor.EditBAtmosphereFXOpacityChange(Sender: TObject);
begin
  if IsObjectEffectAtmosphere then
    TOSWBAtmosphereFX(ObjectEffect).Atmosphere.Opacity := StrToFloatDef(EditBAtmosphereFXOpacity.Text,
      TOSWBAtmosphereFX(ObjectEffect).Atmosphere.Opacity);
end;

procedure TFormPFXSourceEditor.EditBAtmosphereFXAtmosphereRadiusChange(Sender: TObject);
begin
  if IsObjectEffectAtmosphere then
    TOSWBAtmosphereFX(ObjectEffect).Atmosphere.AtmosphereRadius :=
      StrToFloatDef(EditBAtmosphereFXAtmosphereRadius.Text,
      TOSWBAtmosphereFX(ObjectEffect).Atmosphere.AtmosphereRadius);
end;

procedure TFormPFXSourceEditor.EditBAtmosphereFXPlanetRadiusChange(Sender: TObject);
begin
  if IsObjectEffectAtmosphere then
    TOSWBAtmosphereFX(ObjectEffect).Atmosphere.PlanetRadius := StrToFloatDef(EditBAtmosphereFXPlanetRadius.Text,
      TOSWBAtmosphereFX(ObjectEffect).Atmosphere.PlanetRadius);
end;

procedure TFormPFXSourceEditor.ButtonBAtmosphereFXLowAtmColorClick(Sender: TObject);
var
  Color: TVector;
begin
  if IsObjectEffectAtmosphere then
  begin
    SetVector(Color, TOSWBAtmosphereFX(ObjectEffect).Atmosphere.LowAtmColor.Color);
    if ColorEditorForm.Execute(Color) then
    begin
      TOSWBAtmosphereFX(ObjectEffect).Atmosphere.LowAtmColor.ColorVector := Color;
      TXFrmTools.SetValue(EditBAtmosphereFXLowAtmColor, Format('(%g; %g; %g; %g)',
        [TOSWBAtmosphereFX(ObjectEffect).Atmosphere.LowAtmColor.Color[0],
        TOSWBAtmosphereFX(ObjectEffect).Atmosphere.LowAtmColor.Color[1],
        TOSWBAtmosphereFX(ObjectEffect).Atmosphere.LowAtmColor.Color[2],
        TOSWBAtmosphereFX(ObjectEffect).Atmosphere.LowAtmColor.Color[3]]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonBAtmosphereFXHighAtmColorClick(Sender: TObject);
var
  Color: TVector;
begin
  if IsObjectEffectAtmosphere then
  begin
    SetVector(Color, TOSWBAtmosphereFX(ObjectEffect).Atmosphere.HighAtmColor.Color);
    if ColorEditorForm.Execute(Color) then
    begin
      TOSWBAtmosphereFX(ObjectEffect).Atmosphere.HighAtmColor.ColorVector := Color;
      TXFrmTools.SetValue(EditBAtmosphereFXHighAtmColor, Format('(%g; %g; %g; %g)',
        [TOSWBAtmosphereFX(ObjectEffect).Atmosphere.HighAtmColor.Color[0],
        TOSWBAtmosphereFX(ObjectEffect).Atmosphere.HighAtmColor.Color[1],
        TOSWBAtmosphereFX(ObjectEffect).Atmosphere.HighAtmColor.Color[2],
        TOSWBAtmosphereFX(ObjectEffect).Atmosphere.HighAtmColor.Color[3]]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.ComboBoxBAtmosphereFXBlendingModeChange(Sender: TObject);
begin
  if IsObjectEffectAtmosphere then
    TOSWBAtmosphereFX(ObjectEffect).Atmosphere.BlendingMode :=
      TOSWAtmosphereBlendingMode(ComboBoxBAtmosphereFXBlendingMode.ItemIndex);
end;

procedure TFormPFXSourceEditor.ButtonBAtmosphereFXPositionClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsObjectEffectAtmosphere then
  begin
    X := TOSWBAtmosphereFX(ObjectEffect).Atmosphere.Position.X;
    Y := TOSWBAtmosphereFX(ObjectEffect).Atmosphere.Position.Y;
    Z := TOSWBAtmosphereFX(ObjectEffect).Atmosphere.Position.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWBAtmosphereFX(ObjectEffect).Atmosphere.Position.AsAffineVector := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditBAtmosphereFXPosition, Format('(%g; %g; %g)',
        [TOSWBAtmosphereFX(ObjectEffect).Atmosphere.Position.X,
        TOSWBAtmosphereFX(ObjectEffect).Atmosphere.Position.Y,
        TOSWBAtmosphereFX(ObjectEffect).Atmosphere.Position.Z]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.CheckBoxBAtmosphereFXVisibleClick(Sender: TObject);
begin
  if IsObjectEffectAtmosphere then
    TOSWBAtmosphereFX(ObjectEffect).Atmosphere.Visible := CheckBoxBAtmosphereFXVisible.Checked;
end;

procedure TFormPFXSourceEditor.EditBSpriteFXWidthChange(Sender: TObject);
begin
  if IsObjectEffectSprite then
    TOSWBSpriteFX(ObjectEffect).Sprite.Width := StrToFloatDef(EditBSpriteFXWidth.Text,
      TOSWBSpriteFX(ObjectEffect).Sprite.Width);
end;

procedure TFormPFXSourceEditor.EditBSpriteFXHeightChange(Sender: TObject);
begin
  if IsObjectEffectSprite then
    TOSWBSpriteFX(ObjectEffect).Sprite.Height := StrToFloatDef(EditBSpriteFXHeight.Text,
      TOSWBSpriteFX(ObjectEffect).Sprite.Height);
end;

procedure TFormPFXSourceEditor.EditBSpriteFXRotationChange(Sender: TObject);
begin
  if IsObjectEffectSprite then
    TOSWBSpriteFX(ObjectEffect).Sprite.Rotation := StrToFloatDef(EditBSpriteFXRotation.Text,
      TOSWBSpriteFX(ObjectEffect).Sprite.Rotation);
end;

procedure TFormPFXSourceEditor.EditBSpriteFXAlphaChannelChange(Sender: TObject);
begin
  if IsObjectEffectSprite then
    TOSWBSpriteFX(ObjectEffect).Sprite.AlphaChannel := StrToFloatDef(EditBSpriteFXAlphaChannel.Text,
      TOSWBSpriteFX(ObjectEffect).Sprite.AlphaChannel);
end;

procedure TFormPFXSourceEditor.CheckBoxBSpriteFXNoZWriteClick(Sender: TObject);
begin
  if IsObjectEffectSprite then
    TOSWBSpriteFX(ObjectEffect).Sprite.NoZWrite := CheckBoxBSpriteFXNoZWrite.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBSpriteFXNoZTestClick(Sender: TObject);
begin
  if IsObjectEffectSprite then
    TOSWBSpriteFX(ObjectEffect).Sprite.NoZTest := CheckBoxBSpriteFXNoZTest.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBSpriteFXMirrorUClick(Sender: TObject);
begin
  if IsObjectEffectSprite then
    TOSWBSpriteFX(ObjectEffect).Sprite.MirrorU := CheckBoxBSpriteFXMirrorU.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBSpriteFXMirrorVClick(Sender: TObject);
begin
  if IsObjectEffectSprite then
    TOSWBSpriteFX(ObjectEffect).Sprite.MirrorV := CheckBoxBSpriteFXMirrorV.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBSpriteFXTimeLoopClick(Sender: TObject);
begin
  if IsObjectEffectSprite then
    TOSWBSpriteFX(ObjectEffect).Sprite.TimeLoop := CheckBoxBSpriteFXTimeLoop.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBSpriteFXOnEndTimeFreeClick(Sender: TObject);
begin
  if IsObjectEffectSprite then
    TOSWBSpriteFX(ObjectEffect).OnEndTimeFree := CheckBoxBSpriteFXOnEndTimeFree.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBSpriteFXUseLifeColorClick(Sender: TObject);
begin
  if IsObjectEffectSprite then
    TOSWBSpriteFX(ObjectEffect).Sprite.UseLifeColor := CheckBoxBSpriteFXUseLifeColor.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBSpriteFXVisibleClick(Sender: TObject);
begin
  if IsObjectEffectSprite then
    TOSWBSpriteFX(ObjectEffect).Sprite.Visible := CheckBoxBSpriteFXVisible.Checked;
end;

procedure TFormPFXSourceEditor.ButtonBSpriteFXStartColorClick(Sender: TObject);
var
  Color: TVector;
begin
  if IsObjectEffectSprite then
  begin
    SetVector(Color, TOSWBSpriteFX(ObjectEffect).Sprite.StartColor.Color);
    if ColorEditorForm.Execute(Color) then
    begin
      TOSWBSpriteFX(ObjectEffect).Sprite.StartColor.ColorVector := Color;
      TXFrmTools.SetValue(EditBSpriteFXStartColor, Format('(%g; %g; %g; %g)',
        [TOSWBSpriteFX(ObjectEffect).Sprite.StartColor.Color[0],
        TOSWBSpriteFX(ObjectEffect).Sprite.StartColor.Color[1],
        TOSWBSpriteFX(ObjectEffect).Sprite.StartColor.Color[2],
        TOSWBSpriteFX(ObjectEffect).Sprite.StartColor.Color[3]]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonBSpriteFXLifeColorClick(Sender: TObject);
var
  Color: TVector;
begin
  if IsObjectEffectSprite then
  begin
    SetVector(Color, TOSWBSpriteFX(ObjectEffect).Sprite.LifeColor.Color);
    if ColorEditorForm.Execute(Color) then
    begin
      TOSWBSpriteFX(ObjectEffect).Sprite.LifeColor.ColorVector := Color;
      TXFrmTools.SetValue(EditBSpriteFXLifeColor, Format('(%g; %g; %g; %g)',
        [TOSWBSpriteFX(ObjectEffect).Sprite.LifeColor.Color[0],
        TOSWBSpriteFX(ObjectEffect).Sprite.LifeColor.Color[1], TOSWBSpriteFX(ObjectEffect).Sprite.LifeColor.Color[2],
        TOSWBSpriteFX(ObjectEffect).Sprite.LifeColor.Color[3]]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonBSpriteFXEndColorClick(Sender: TObject);
var
  Color: TVector;
begin
  if IsObjectEffectSprite then
  begin
    SetVector(Color, TOSWBSpriteFX(ObjectEffect).Sprite.EndColor.Color);
    if ColorEditorForm.Execute(Color) then
    begin
      TOSWBSpriteFX(ObjectEffect).Sprite.EndColor.ColorVector := Color;
      TXFrmTools.SetValue(EditBSpriteFXEndColor, Format('(%g; %g; %g; %g)',
        [TOSWBSpriteFX(ObjectEffect).Sprite.EndColor.Color[0], TOSWBSpriteFX(ObjectEffect).Sprite.EndColor.Color[1],
        TOSWBSpriteFX(ObjectEffect).Sprite.EndColor.Color[2], TOSWBSpriteFX(ObjectEffect).Sprite.EndColor.Color[3]]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonBSpriteFXPositionClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsObjectEffectSprite then
  begin
    X := TOSWBSpriteFX(ObjectEffect).Sprite.Position.X;
    Y := TOSWBSpriteFX(ObjectEffect).Sprite.Position.Y;
    Z := TOSWBSpriteFX(ObjectEffect).Sprite.Position.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWBSpriteFX(ObjectEffect).Sprite.Position.AsAffineVector := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditBSpriteFXPosition, Format('(%g; %g; %g)',
        [TOSWBSpriteFX(ObjectEffect).Sprite.Position.X, TOSWBSpriteFX(ObjectEffect).Sprite.Position.Y,
        TOSWBSpriteFX(ObjectEffect).Sprite.Position.Z]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonBSpriteFXScaleClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsObjectEffectSprite then
  begin
    X := TOSWBSpriteFX(ObjectEffect).Sprite.Scale.X;
    Y := TOSWBSpriteFX(ObjectEffect).Sprite.Scale.Y;
    Z := TOSWBSpriteFX(ObjectEffect).Sprite.Scale.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWBSpriteFX(ObjectEffect).Sprite.Scale.AsAffineVector := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditBSpriteFXScale, Format('(%g; %g; %g)', [TOSWBSpriteFX(ObjectEffect).Sprite.Scale.X,
        TOSWBSpriteFX(ObjectEffect).Sprite.Scale.Y, TOSWBSpriteFX(ObjectEffect).Sprite.Scale.Z]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonBSpriteFXDirectionClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsObjectEffectSprite then
  begin
    X := TOSWBSpriteFX(ObjectEffect).Sprite.Direction.X;
    Y := TOSWBSpriteFX(ObjectEffect).Sprite.Direction.Y;
    Z := TOSWBSpriteFX(ObjectEffect).Sprite.Direction.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWBSpriteFX(ObjectEffect).Sprite.Direction.AsAffineVector := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditBSpriteFXDirection, Format('(%g; %g; %g)',
        [TOSWBSpriteFX(ObjectEffect).Sprite.Direction.X, TOSWBSpriteFX(ObjectEffect).Sprite.Direction.Y,
        TOSWBSpriteFX(ObjectEffect).Sprite.Direction.Z]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonBSpriteFXUpClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsObjectEffectSprite then
  begin
    X := TOSWBSpriteFX(ObjectEffect).Sprite.Up.X;
    Y := TOSWBSpriteFX(ObjectEffect).Sprite.Up.Y;
    Z := TOSWBSpriteFX(ObjectEffect).Sprite.Up.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWBSpriteFX(ObjectEffect).Sprite.Up.AsAffineVector := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditBSpriteFXUp, Format('(%g; %g; %g)', [TOSWBSpriteFX(ObjectEffect).Sprite.Up.X,
        TOSWBSpriteFX(ObjectEffect).Sprite.Up.Y, TOSWBSpriteFX(ObjectEffect).Sprite.Up.Z]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.EditBSpriteFXLibMaterialNameChange(Sender: TObject);
begin
  if IsObjectEffectSprite then
    TOSWBSpriteFX(ObjectEffect).Sprite.Material.LibMaterialName := EditBSpriteFXLibMaterialName.Text;
end;

procedure TFormPFXSourceEditor.EditBSpriteFXStartTimeChange(Sender: TObject);
begin
  if IsObjectEffectSprite then
    TOSWBSpriteFX(ObjectEffect).Sprite.StartTime := StrToFloatDef(EditBSpriteFXStartTime.Text,
      TOSWBSpriteFX(ObjectEffect).Sprite.StartTime);
end;

procedure TFormPFXSourceEditor.EditBSpriteFXLifeTimeChange(Sender: TObject);
begin
  if IsObjectEffectSprite then
    TOSWBSpriteFX(ObjectEffect).Sprite.LifeTime := StrToFloatDef(EditBSpriteFXLifeTime.Text,
      TOSWBSpriteFX(ObjectEffect).Sprite.LifeTime);
end;

procedure TFormPFXSourceEditor.EditBSpriteFXEndTimeChange(Sender: TObject);
begin
  if IsObjectEffectSprite then
    TOSWBSpriteFX(ObjectEffect).Sprite.EndTime := StrToFloatDef(EditBSpriteFXEndTime.Text,
      TOSWBSpriteFX(ObjectEffect).Sprite.EndTime);
end;

procedure TFormPFXSourceEditor.EditBSpriteFXOnEndTimeStateChange(Sender: TObject);
begin
  if IsObjectEffectSprite then
    TOSWBSpriteFX(ObjectEffect).OnEndTimeState := EditBSpriteFXOnEndTimeState.Text;
end;

procedure TFormPFXSourceEditor.ListBoxBAnimatedSpriteFXAnimationsClick(Sender: TObject);
var
  I: Integer;
  Animation: TSpriteAnimation;
begin
  Animation := SpriteAnimation;
  if Animation <> nil then
  begin
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsCurrentFrame, Animation.CurrentFrame);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsStartFrame, Animation.StartFrame);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsEndFrame, Animation.EndFrame);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFrameWidth, Animation.FrameWidth);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFrameHeight, Animation.FrameHeight);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsLibMaterialName, Animation.LibMaterialName);
    TXFrmTools.SetValue(ComboBoxBAnimatedSpriteFXAnimationsDimensions, Ord(Animation.Dimensions));
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsInterval, Animation.Interval);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFrameRate, Animation.FrameRate, '%0.4f');
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsMarginsLeft, Animation.Margins.Left);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsMarginsTop, Animation.Margins.Top);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsMarginsRight, Animation.Margins.Right);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsMarginsBottom, Animation.Margins.Bottom);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsImageWidth, Animation.ImageWidth);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsImageHeight, Animation.ImageHeight);
    ListBoxBAnimatedSpriteFXAnimationsFrames.Clear;
    for I := 0 to Animation.Frames.Count - 1 do
      ListBoxBAnimatedSpriteFXAnimationsFrames.Items.Add(IntToStr(I));
  end
  else
  begin
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsCurrentFrame, 0);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsStartFrame, 0);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsEndFrame, 0);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFrameWidth, 0);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFrameHeight, 0);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsLibMaterialName, '');
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesOffsetX, 0);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesOffsetY, 0);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesWidth, 0);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesHeight, 0);
    TXFrmTools.SetValue(ComboBoxBAnimatedSpriteFXAnimationsDimensions, -1);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsInterval, 0);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFrameRate, 0);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsMarginsLeft, 0);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsMarginsTop, 0);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsMarginsRight, 0);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsMarginsBottom, 0);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsImageWidth, 0);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsImageHeight, 0);
    ListBoxBAnimatedSpriteFXAnimationsFrames.Clear;
  end;
  EnableGroupBoxPFXLibSource;
end;

procedure TFormPFXSourceEditor.ButtonBAnimatedSpriteFXAnimationsAddClick(Sender: TObject);
begin
  if IsObjectEffectAnimatedSprite then
  begin
    TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Animations.Add;
    ListBoxPFXSourceLibraryClick(Sender);
    ListBoxBAnimatedSpriteFXAnimationsClick(Sender);
  end;
end;

procedure TFormPFXSourceEditor.ButtonBAnimatedSpriteFXAnimationsDeleteClick(Sender: TObject);
begin
  if SpriteAnimation <> nil then
  begin
    SpriteAnimation.Destroy;
    ListBoxPFXSourceLibraryClick(Sender);
    ListBoxBAnimatedSpriteFXAnimationsClick(Sender);
  end;
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationsCurrentFrameChange(Sender: TObject);
begin
  if SpriteAnimation <> nil then
    SpriteAnimation.CurrentFrame := StrToIntDef(EditBAnimatedSpriteFXAnimationsCurrentFrame.Text,
      SpriteAnimation.CurrentFrame);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationsStartFrameChange(Sender: TObject);
var
  Value: Integer;
begin
  if SpriteAnimation <> nil then
  begin
    Value := StrToIntDef(EditBAnimatedSpriteFXAnimationsStartFrame.Text, SpriteAnimation.StartFrame);
    SpriteAnimation.StartFrame := Value;
  end;
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationsEndFrameChange(Sender: TObject);
var
  Value: Integer;
begin
  if SpriteAnimation <> nil then
  begin
    Value := StrToIntDef(EditBAnimatedSpriteFXAnimationsEndFrame.Text, SpriteAnimation.EndFrame);
    SpriteAnimation.EndFrame := Value;
  end;
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationsFrameWidthChange(Sender: TObject);
begin
  if SpriteAnimation <> nil then
    SpriteAnimation.FrameWidth := StrToIntDef(EditBAnimatedSpriteFXAnimationsFrameWidth.Text,
      SpriteAnimation.FrameWidth);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationsFrameHeightChange(Sender: TObject);
begin
  if SpriteAnimation <> nil then
    SpriteAnimation.FrameHeight := StrToIntDef(EditBAnimatedSpriteFXAnimationsFrameHeight.Text,
      SpriteAnimation.FrameHeight);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationsLibMaterialNameChange(Sender: TObject);
begin
  if SpriteAnimation <> nil then
    SpriteAnimation.LibMaterialName := EditBAnimatedSpriteFXAnimationsLibMaterialName.Text;
end;

procedure TFormPFXSourceEditor.ComboBoxBAnimatedSpriteFXAnimationsDimensionsChange(Sender: TObject);
begin
  if SpriteAnimation <> nil then
    SpriteAnimation.Dimensions := TSpriteFrameDimensions(ComboBoxBAnimatedSpriteFXAnimationsDimensions.ItemIndex);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationsIntervalChange(Sender: TObject);
begin
  if SpriteAnimation <> nil then
    SpriteAnimation.Interval := StrToIntDef(EditBAnimatedSpriteFXAnimationsInterval.Text, SpriteAnimation.Interval);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationsFrameRateChange(Sender: TObject);
begin
  if SpriteAnimation <> nil then
    SpriteAnimation.FrameRate := StrToFloatDef(EditBAnimatedSpriteFXAnimationsFrameRate.Text,
      SpriteAnimation.FrameRate);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationsMarginsLeftChange(Sender: TObject);
begin
  if SpriteAnimation <> nil then
    SpriteAnimation.Margins.Left := StrToIntDef(EditBAnimatedSpriteFXAnimationsMarginsLeft.Text,
      SpriteAnimation.Margins.Left);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationsMarginsTopChange(Sender: TObject);
begin
  if SpriteAnimation <> nil then
    SpriteAnimation.Margins.Top := StrToIntDef(EditBAnimatedSpriteFXAnimationsMarginsTop.Text,
      SpriteAnimation.Margins.Top);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationsMarginsRightChange(Sender: TObject);
begin
  if SpriteAnimation <> nil then
    SpriteAnimation.Margins.Right := StrToIntDef(EditBAnimatedSpriteFXAnimationsMarginsRight.Text,
      SpriteAnimation.Margins.Right);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationsMarginsBottomChange(Sender: TObject);
begin
  if SpriteAnimation <> nil then
    SpriteAnimation.Margins.Bottom := StrToIntDef(EditBAnimatedSpriteFXAnimationsMarginsBottom.Text,
      SpriteAnimation.Margins.Bottom);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationsImageWidthChange(Sender: TObject);
var
  Value: Integer;
begin
  if SpriteAnimation <> nil then
  begin
    Value := StrToIntDef(EditBAnimatedSpriteFXAnimationsImageWidth.Text, SpriteAnimation.ImageWidth);
    SpriteAnimation.ImageWidth := Value;
  end;
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationsImageHeightChange(Sender: TObject);
var
  Value: Integer;
begin
  if SpriteAnimation <> nil then
  begin
    Value := StrToIntDef(EditBAnimatedSpriteFXAnimationsImageHeight.Text, SpriteAnimation.ImageHeight);
    SpriteAnimation.ImageHeight := Value;
  end;
end;

procedure TFormPFXSourceEditor.ListBoxBAnimatedSpriteFXAnimationsFramesClick(Sender: TObject);
var
  Frame: TSpriteAnimFrame;
begin
  Frame := SpriteAnimFrame;
  if Frame <> nil then
  begin
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesOffsetX, Frame.OffsetX);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesOffsetY, Frame.OffsetY);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesWidth, Frame.Width);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesHeight, Frame.Height);
  end
  else
  begin
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesOffsetX, 0);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesOffsetY, 0);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesWidth, 0);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesHeight, 0);
  end;
  EnableGroupBoxPFXLibSource;
end;

procedure TFormPFXSourceEditor.ButtonBAnimatedSpriteFXAnimationsFramesAddClick(Sender: TObject);
var
  I: Integer;
begin
  if SpriteAnimation <> nil then
  begin
    SpriteAnimation.Frames.Add;
    ListBoxBAnimatedSpriteFXAnimationsFrames.Clear;
    for I := 0 to SpriteAnimation.Frames.Count - 1 do
      ListBoxBAnimatedSpriteFXAnimationsFrames.Items.Add(IntToStr(I));
    if SpriteAnimFrame <> nil then
    begin
      ListBoxBAnimatedSpriteFXAnimationsFrames.ItemIndex := SpriteAnimFrame.Index;
      TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesOffsetX, SpriteAnimFrame.OffsetX);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesOffsetY, SpriteAnimFrame.OffsetY);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesWidth, SpriteAnimFrame.Width);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesHeight, SpriteAnimFrame.Height);
    end
    else
    begin
      TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesOffsetX, 0);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesOffsetY, 0);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesWidth, 0);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesHeight, 0);
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonBAnimatedSpriteFXAnimationsFramesDeleteClick(Sender: TObject);
var
  I: Integer;
begin
  if SpriteAnimFrame <> nil then
  begin
    SpriteAnimFrame.Destroy;
    ListBoxBAnimatedSpriteFXAnimationsFrames.Clear;
    for I := 0 to SpriteAnimation.Frames.Count - 1 do
      ListBoxBAnimatedSpriteFXAnimationsFrames.Items.Add(IntToStr(I));
    if SpriteAnimFrame <> nil then
    begin
      ListBoxBAnimatedSpriteFXAnimationsFrames.ItemIndex := SpriteAnimFrame.Index;
      TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesOffsetX, SpriteAnimFrame.OffsetX);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesOffsetY, SpriteAnimFrame.OffsetY);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesWidth, SpriteAnimFrame.Width);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesHeight, SpriteAnimFrame.Height);
    end
    else
    begin
      TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesOffsetX, 0);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesOffsetY, 0);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesWidth, 0);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesHeight, 0);
    end;
  end;
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationsFramesOffsetXChange(Sender: TObject);
begin
  if SpriteAnimFrame <> nil then
    SpriteAnimFrame.OffsetX := StrToIntDef(EditBAnimatedSpriteFXAnimationsFramesOffsetX.Text,
      SpriteAnimFrame.OffsetX);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationsFramesOffsetYChange(Sender: TObject);
begin
  if SpriteAnimFrame <> nil then
    SpriteAnimFrame.OffsetY := StrToIntDef(EditBAnimatedSpriteFXAnimationsFramesOffsetY.Text,
      SpriteAnimFrame.OffsetY);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationsFramesWidthChange(Sender: TObject);
begin
  if SpriteAnimFrame <> nil then
    SpriteAnimFrame.Width := StrToIntDef(EditBAnimatedSpriteFXAnimationsFramesWidth.Text, SpriteAnimFrame.Width);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationsFramesHeightChange(Sender: TObject);
begin
  if SpriteAnimFrame <> nil then
    SpriteAnimFrame.Height := StrToIntDef(EditBAnimatedSpriteFXAnimationsFramesHeight.Text, SpriteAnimFrame.Height);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXIntervalChange(Sender: TObject);
begin
  if IsObjectEffectAnimatedSprite then
    TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Interval := StrToIntDef(EditBAnimatedSpriteFXInterval.Text,
      TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Interval);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationIndexChange(Sender: TObject);
begin
  if IsObjectEffectAnimatedSprite then
    TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.AnimationIndex :=
      StrToIntDef(EditBAnimatedSpriteFXAnimationIndex.Text,
      TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.AnimationIndex);
end;

procedure TFormPFXSourceEditor.ComboBoxBAnimatedSpriteFXAnimationModeChange(Sender: TObject);
begin
  if IsObjectEffectAnimatedSprite then
    TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.AnimationMode :=
      TSpriteAnimationMode(ComboBoxBAnimatedSpriteFXAnimationMode.ItemIndex);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXPixelRatioChange(Sender: TObject);
begin
  if IsObjectEffectAnimatedSprite then
    TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.PixelRatio := StrToIntDef(EditBAnimatedSpriteFXPixelRatio.Text,
      TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.PixelRatio);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXRotationChange(Sender: TObject);
begin
  if IsObjectEffectAnimatedSprite then
    TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Rotation := StrToFloatDef(EditBAnimatedSpriteFXRotation.Text,
      TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Rotation);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXFrameRateChange(Sender: TObject);
begin
  if IsObjectEffectAnimatedSprite then
    TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.FrameRate := StrToFloatDef(EditBAnimatedSpriteFXFrameRate.Text,
      TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.FrameRate);
end;

procedure TFormPFXSourceEditor.ButtonBAnimatedSpriteFXPositionClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsObjectEffectAnimatedSprite then
  begin
    X := TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Position.X;
    Y := TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Position.Y;
    Z := TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Position.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Position.AsAffineVector := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXPosition, Format('(%g; %g; %g)',
        [TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Position.X,
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Position.Y,
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Position.Z]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonBAnimatedSpriteFXScaleClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsObjectEffectAnimatedSprite then
  begin
    X := TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Scale.X;
    Y := TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Scale.Y;
    Z := TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Scale.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Scale.AsAffineVector := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXScale, Format('(%g; %g; %g)',
        [TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Scale.X, TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Scale.Y,
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Scale.Z]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonBAnimatedSpriteFXDirectionClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsObjectEffectAnimatedSprite then
  begin
    X := TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Direction.X;
    Y := TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Direction.Y;
    Z := TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Direction.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Direction.AsAffineVector := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXDirection, Format('(%g; %g; %g)',
        [TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Direction.X,
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Direction.Y,
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Direction.Z]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonBAnimatedSpriteFXUpClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsObjectEffectAnimatedSprite then
  begin
    X := TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Up.X;
    Y := TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Up.Y;
    Z := TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Up.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Up.AsAffineVector := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXUp, Format('(%g; %g; %g)',
        [TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Up.X, TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Up.Y,
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Up.Z]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXOnFrameStateChange(Sender: TObject);
begin
  if IsObjectEffectAnimatedSprite then
    TOSWBAnimatedSpriteFX(ObjectEffect).OnFrameState := EditBAnimatedSpriteFXOnFrameState.Text;
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXOnEndFrameStateChange(Sender: TObject);
begin
  if IsObjectEffectAnimatedSprite then
    TOSWBAnimatedSpriteFX(ObjectEffect).OnEndFrameState := EditBAnimatedSpriteFXOnEndFrameState.Text;
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXOnStartFrameStateChange(Sender: TObject);
begin
  if IsObjectEffectAnimatedSprite then
    TOSWBAnimatedSpriteFX(ObjectEffect).OnStartFrameState := EditBAnimatedSpriteFXOnStartFrameState.Text;
end;

procedure TFormPFXSourceEditor.ButtonBAnimatedSpriteFXStartColorClick(Sender: TObject);
var
  Color: TVector;
begin
  if IsObjectEffectAnimatedSprite then
  begin
    SetVector(Color, TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.StartColor.Color);
    if ColorEditorForm.Execute(Color) then
    begin
      TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.StartColor.ColorVector := Color;
      TXFrmTools.SetValue(EditBAnimatedSpriteFXStartColor, Format('(%g; %g; %g; %g)',
        [TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.StartColor.Color[0],
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.StartColor.Color[1],
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.StartColor.Color[2],
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.StartColor.Color[3]]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXNoZWriteClick(Sender: TObject);
begin
  if IsObjectEffectAnimatedSprite then
    TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.NoZWrite := CheckBoxBAnimatedSpriteFXNoZWrite.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXNoZTestClick(Sender: TObject);
begin
  if IsObjectEffectAnimatedSprite then
    TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.NoZTest := CheckBoxBAnimatedSpriteFXNoZTest.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXUseLifeColorClick(Sender: TObject);
begin
  if IsObjectEffectAnimatedSprite then
    TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.UseLifeColor := CheckBoxBAnimatedSpriteFXUseLifeColor.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXMirrorUClick(Sender: TObject);
begin
  if IsObjectEffectAnimatedSprite then
    TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.MirrorU := CheckBoxBAnimatedSpriteFXMirrorU.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXMirrorVClick(Sender: TObject);
begin
  if IsObjectEffectAnimatedSprite then
    TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.MirrorV := CheckBoxBAnimatedSpriteFXMirrorV.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXVisibleClick(Sender: TObject);
begin
  if IsObjectEffectAnimatedSprite then
    TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Visible := CheckBoxBAnimatedSpriteFXVisible.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXTimeLoopClick(Sender: TObject);
begin
  if IsObjectEffectAnimatedSprite then
    TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.TimeLoop := CheckBoxBAnimatedSpriteFXTimeLoop.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXOnEndTimeFreeClick(Sender: TObject);
begin
  if IsObjectEffectAnimatedSprite then
    TOSWBAnimatedSpriteFX(ObjectEffect).OnEndTimeFree := CheckBoxBAnimatedSpriteFXOnEndTimeFree.Checked;
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXStartTimeChange(Sender: TObject);
begin
  if IsObjectEffectAnimatedSprite then
    TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.StartTime := StrToFloatDef(EditBAnimatedSpriteFXStartTime.Text,
      TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.StartTime);
end;

procedure TFormPFXSourceEditor.ButtonBAnimatedSpriteFXLifeColorClick(Sender: TObject);
var
  Color: TVector;
begin
  if IsObjectEffectAnimatedSprite then
  begin
    SetVector(Color, TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.LifeColor.Color);
    if ColorEditorForm.Execute(Color) then
    begin
      TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.LifeColor.ColorVector := Color;
      TXFrmTools.SetValue(EditBAnimatedSpriteFXLifeColor, Format('(%g; %g; %g; %g)',
        [TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.LifeColor.Color[0],
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.LifeColor.Color[1],
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.LifeColor.Color[2],
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.LifeColor.Color[3]]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXLifeTimeChange(Sender: TObject);
begin
  if IsObjectEffectAnimatedSprite then
    TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.LifeTime := StrToFloatDef(EditBAnimatedSpriteFXLifeTime.Text,
      TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.LifeTime);
end;

procedure TFormPFXSourceEditor.ButtonBAnimatedSpriteFXEndColorClick(Sender: TObject);
var
  Color: TVector;
begin
  if IsObjectEffectAnimatedSprite then
  begin
    SetVector(Color, TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.EndColor.Color);
    if ColorEditorForm.Execute(Color) then
    begin
      TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.EndColor.ColorVector := Color;
      TXFrmTools.SetValue(EditBAnimatedSpriteFXEndColor, Format('(%g; %g; %g; %g)',
        [TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.EndColor.Color[0],
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.EndColor.Color[1],
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.EndColor.Color[2],
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.EndColor.Color[3]]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXEndTimeChange(Sender: TObject);
begin
  if IsObjectEffectAnimatedSprite then
    TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.EndTime := StrToFloatDef(EditBAnimatedSpriteFXEndTime.Text,
      TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.EndTime);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXOnEndTimeStateChange(Sender: TObject);
begin
  if IsObjectEffectAnimatedSprite then
    TOSWBAnimatedSpriteFX(ObjectEffect).OnEndTimeState := EditBAnimatedSpriteFXOnEndTimeState.Text;
end;

procedure TFormPFXSourceEditor.ButtonCreateAbstractEffectClick(Sender: TObject);
var
  EffectName, EffectClassName: string;
  EffectClass: TOSWCollectionItemClass;
begin
  if (ObjectEffects <> nil) and (ComboBoxAbstractEffects.ItemIndex >= 0) and
    (ComboBoxAbstractEffects.ItemIndex < ComboBoxAbstractEffects.Items.Count) then
  begin
    EffectClassName := ComboBoxAbstractEffects.Items[ComboBoxAbstractEffects.ItemIndex];
    EffectName := EffectClassName + IntToStr(ObjectEffects.Count);
    if InputQuery('Create effect', 'uniq name of effect', EffectName) then
    begin
      EffectClass := FindOSWCollectionItemClass(EffectClassName);
      if (EffectClass <> nil) and EffectClass.InheritsFrom(TOSWBaseBehaviour) then
      begin
        ObjectEffects.AddNew(EffectClass).Name := EffectName;
        ObjectEffects := ObjectEffects;
      end;
    end;
  end;
end;

procedure TFormPFXSourceEditor.EditBThorFXCoreSizeChange(Sender: TObject);
begin
  if IsObjectEffectThor then
    TOSWBThorFX(ObjectEffect).CoreSize := StrToFloatDef(EditBThorFXCoreSize.Text, TOSWBThorFX(ObjectEffect).CoreSize);
end;

procedure TFormPFXSourceEditor.EditBSpriteFXStartPowerChange(Sender: TObject);
begin
  if IsObjectEffectSprite then
    TOSWBSpriteFX(ObjectEffect).Sprite.StartPower := StrToFloatDef(EditBSpriteFXStartPower.Text,
      TOSWBSpriteFX(ObjectEffect).Sprite.StartPower);
end;

procedure TFormPFXSourceEditor.EditBSpriteFXEndPowerChange(Sender: TObject);
begin
  if IsObjectEffectSprite then
    TOSWBSpriteFX(ObjectEffect).Sprite.EndPower := StrToFloatDef(EditBSpriteFXEndPower.Text,
      TOSWBSpriteFX(ObjectEffect).Sprite.EndPower);
end;

procedure TFormPFXSourceEditor.EditBSpriteFXTurnChange(Sender: TObject);
begin
  if IsObjectEffectSprite then
    TOSWBSpriteFX(ObjectEffect).Sprite.Turn := StrToFloatDef(EditBSpriteFXTurn.Text,
      TOSWBSpriteFX(ObjectEffect).Sprite.Turn);
end;

procedure TFormPFXSourceEditor.EditBSpriteFXStartScaleChange(Sender: TObject);
begin
  if IsObjectEffectSprite then
    TOSWBSpriteFX(ObjectEffect).Sprite.StartScale := StrToFloatDef(EditBSpriteFXStartScale.Text,
      TOSWBSpriteFX(ObjectEffect).Sprite.StartScale);
end;

procedure TFormPFXSourceEditor.EditBSpriteFXStartRotationChange(Sender: TObject);
begin
  if IsObjectEffectSprite then
    TOSWBSpriteFX(ObjectEffect).Sprite.StartRotation := StrToFloatDef(EditBSpriteFXStartRotation.Text,
      TOSWBSpriteFX(ObjectEffect).Sprite.StartRotation);
end;

procedure TFormPFXSourceEditor.EditBSpriteFXEndRotationChange(Sender: TObject);
begin
  if IsObjectEffectSprite then
    TOSWBSpriteFX(ObjectEffect).Sprite.EndRotation := StrToFloatDef(EditBSpriteFXEndRotation.Text,
      TOSWBSpriteFX(ObjectEffect).Sprite.EndRotation);
end;

procedure TFormPFXSourceEditor.EditBSpriteFXSleepTimeChange(Sender: TObject);
begin
  if IsObjectEffectSprite then
    TOSWBSpriteFX(ObjectEffect).Sprite.SleepTime := StrToFloatDef(EditBSpriteFXSleepTime.Text,
      TOSWBSpriteFX(ObjectEffect).Sprite.SleepTime);
end;

procedure TFormPFXSourceEditor.EditBSpriteFXEndScaleChange(Sender: TObject);
begin
  if IsObjectEffectSprite then
    TOSWBSpriteFX(ObjectEffect).Sprite.EndScale := StrToFloatDef(EditBSpriteFXEndScale.Text,
      TOSWBSpriteFX(ObjectEffect).Sprite.EndScale);
end;

procedure TFormPFXSourceEditor.EditBSpriteFXBirthTimeChange(Sender: TObject);
begin
  if IsObjectEffectSprite then
    TOSWBSpriteFX(ObjectEffect).Sprite.BirthTime := StrToFloatDef(EditBSpriteFXBirthTime.Text,
      TOSWBSpriteFX(ObjectEffect).Sprite.BirthTime);
end;

procedure TFormPFXSourceEditor.CheckBoxBSpriteFXLerpScaleClick(Sender: TObject);
begin
  if IsObjectEffectSprite then
    TOSWBSpriteFX(ObjectEffect).Sprite.LerpScale := CheckBoxBSpriteFXLerpScale.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBSpriteFXLerpRotationClick(Sender: TObject);
begin
  if IsObjectEffectSprite then
    TOSWBSpriteFX(ObjectEffect).Sprite.LerpRotation := CheckBoxBSpriteFXLerpRotation.Checked;
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXStartPowerChange(Sender: TObject);
begin
  if IsObjectEffectAnimatedSprite then
    TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.StartPower := StrToFloatDef(EditBAnimatedSpriteFXStartPower.Text,
      TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.StartPower);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXEndPowerChange(Sender: TObject);
begin
  if IsObjectEffectAnimatedSprite then
    TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.EndPower := StrToFloatDef(EditBAnimatedSpriteFXEndPower.Text,
      TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.EndPower);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXTurnChange(Sender: TObject);
begin
  if IsObjectEffectAnimatedSprite then
    TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Turn := StrToFloatDef(EditBAnimatedSpriteFXTurn.Text,
      TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Turn);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXStartScaleChange(Sender: TObject);
begin
  if IsObjectEffectAnimatedSprite then
    TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.StartScale := StrToFloatDef(EditBAnimatedSpriteFXStartScale.Text,
      TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.StartScale);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXStartRotationChange(Sender: TObject);
begin
  if IsObjectEffectAnimatedSprite then
    TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.StartRotation :=
      StrToFloatDef(EditBAnimatedSpriteFXStartRotation.Text,
      TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.StartRotation);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXEndRotationChange(Sender: TObject);
begin
  if IsObjectEffectAnimatedSprite then
    TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.EndRotation := StrToFloatDef(EditBAnimatedSpriteFXEndRotation.Text,
      TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.EndRotation);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXSleepTimeChange(Sender: TObject);
begin
  if IsObjectEffectAnimatedSprite then
    TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.SleepTime := StrToFloatDef(EditBAnimatedSpriteFXSleepTime.Text,
      TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.SleepTime);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXEndScaleChange(Sender: TObject);
begin
  if IsObjectEffectAnimatedSprite then
    TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.EndScale := StrToFloatDef(EditBAnimatedSpriteFXEndScale.Text,
      TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.EndScale);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXBirthTimeChange(Sender: TObject);
begin
  if IsObjectEffectAnimatedSprite then
    TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.BirthTime := StrToFloatDef(EditBAnimatedSpriteFXBirthTime.Text,
      TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.BirthTime);
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXLerpScaleClick(Sender: TObject);
begin
  if IsObjectEffectAnimatedSprite then
    TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.LerpScale := CheckBoxBAnimatedSpriteFXLerpScale.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXLerpRotationClick(Sender: TObject);
begin
  if IsObjectEffectAnimatedSprite then
    TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.LerpRotation := CheckBoxBAnimatedSpriteFXLerpRotation.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBSpriteFXLerpPositionClick(Sender: TObject);
begin
  if IsObjectEffectSprite then
    TOSWBSpriteFX(ObjectEffect).Sprite.UseOffset := CheckBoxBSpriteFXLerpPosition.Checked;
end;

procedure TFormPFXSourceEditor.ButtonBSpriteFXStartPositionClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsObjectEffectSprite then
  begin
    X := TOSWBSpriteFX(ObjectEffect).Sprite.StartOffset[0];
    Y := TOSWBSpriteFX(ObjectEffect).Sprite.StartOffset[1];
    Z := TOSWBSpriteFX(ObjectEffect).Sprite.StartOffset[2];
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWBSpriteFX(ObjectEffect).Sprite.StartOffset := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditBSpriteFXStartPosition, Format('(%g; %g; %g)',
        [TOSWBSpriteFX(ObjectEffect).Sprite.StartOffset[0], TOSWBSpriteFX(ObjectEffect).Sprite.StartOffset[1],
        TOSWBSpriteFX(ObjectEffect).Sprite.StartOffset[2]]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonBSpriteFXEndPositionClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsObjectEffectSprite then
  begin
    X := TOSWBSpriteFX(ObjectEffect).Sprite.EndOffset[0];
    Y := TOSWBSpriteFX(ObjectEffect).Sprite.EndOffset[1];
    Z := TOSWBSpriteFX(ObjectEffect).Sprite.EndOffset[2];
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWBSpriteFX(ObjectEffect).Sprite.EndOffset := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditBSpriteFXEndPosition, Format('(%g; %g; %g)',
        [TOSWBSpriteFX(ObjectEffect).Sprite.EndOffset[0], TOSWBSpriteFX(ObjectEffect).Sprite.EndOffset[1],
        TOSWBSpriteFX(ObjectEffect).Sprite.EndOffset[2]]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXLerpPositionClick(Sender: TObject);
begin
  if IsObjectEffectAnimatedSprite then
    TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.LerpPosition := CheckBoxBAnimatedSpriteFXLerpPosition.Checked;
end;

procedure TFormPFXSourceEditor.ButtonBAnimatedSpriteFXStartPositionClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsObjectEffectAnimatedSprite then
  begin
    X := TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.StartPosition[0];
    Y := TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.StartPosition[1];
    Z := TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.StartPosition[2];
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.StartPosition := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXStartPosition, Format('(%g; %g; %g)',
        [TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.StartPosition[0],
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.StartPosition[1],
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.StartPosition[2]]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonBAnimatedSpriteFXEndPositionClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsObjectEffectAnimatedSprite then
  begin
    X := TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.EndPosition[0];
    Y := TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.EndPosition[1];
    Z := TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.EndPosition[2];
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.EndPosition := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXEndPosition, Format('(%g; %g; %g)',
        [TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.EndPosition[0],
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.EndPosition[1],
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.EndPosition[2]]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.CheckBoxBSpriteFXLerpAroundClick(Sender: TObject);
begin
  if IsObjectEffectSprite then
    TOSWBSpriteFX(ObjectEffect).Sprite.OffsetAfterRotation := CheckBoxBSpriteFXLerpAround.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBSpriteFXTimeLoopBackwardClick(Sender: TObject);
begin
  if IsObjectEffectSprite then
    TOSWBSpriteFX(ObjectEffect).Sprite.TimeLoopBackward := CheckBoxBSpriteFXTimeLoopBackward.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBSpriteFXTimeBounceBackwardClick(Sender: TObject);
begin
  if IsObjectEffectSprite then
    TOSWBSpriteFX(ObjectEffect).Sprite.TimeBounceBackward := CheckBoxBSpriteFXTimeBounceBackward.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXLerpAroundClick(Sender: TObject);
begin
  if IsObjectEffectAnimatedSprite then
    TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.LerpAround := CheckBoxBAnimatedSpriteFXLerpAround.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXTimeLoopBackwardClick(Sender: TObject);
begin
  if IsObjectEffectAnimatedSprite then
    TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.TimeLoopBackward := CheckBoxBAnimatedSpriteFXTimeLoopBackward.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXTimeBounceBackwardClick(Sender: TObject);
begin
  if IsObjectEffectAnimatedSprite then
    TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.TimeBounceBackward :=
      CheckBoxBAnimatedSpriteFXTimeBounceBackward.Checked;
end;

procedure TFormPFXSourceEditor.ButtonBSpriteFXTexScaleClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsObjectEffectSprite then
  begin
    X := TOSWBSpriteFX(ObjectEffect).Sprite.TexScale[0];
    Y := TOSWBSpriteFX(ObjectEffect).Sprite.TexScale[1];
    Z := TOSWBSpriteFX(ObjectEffect).Sprite.TexScale[2];
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWBSpriteFX(ObjectEffect).Sprite.TexScale := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditBSpriteFXTexScale, Format('(%g; %g; %g)',
        [TOSWBSpriteFX(ObjectEffect).Sprite.TexScale[0], TOSWBSpriteFX(ObjectEffect).Sprite.TexScale[1],
        TOSWBSpriteFX(ObjectEffect).Sprite.TexScale[2]]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonBSpriteFXTexScrollClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsObjectEffectSprite then
  begin
    X := TOSWBSpriteFX(ObjectEffect).Sprite.TexScroll[0];
    Y := TOSWBSpriteFX(ObjectEffect).Sprite.TexScroll[1];
    Z := TOSWBSpriteFX(ObjectEffect).Sprite.TexScroll[2];
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWBSpriteFX(ObjectEffect).Sprite.TexScroll := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditBSpriteFXTexScroll, Format('(%g; %g; %g)',
        [TOSWBSpriteFX(ObjectEffect).Sprite.TexScroll[0], TOSWBSpriteFX(ObjectEffect).Sprite.TexScroll[1],
        TOSWBSpriteFX(ObjectEffect).Sprite.TexScroll[2]]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonBSpriteFXTexOffsetClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsObjectEffectSprite then
  begin
    X := TOSWBSpriteFX(ObjectEffect).Sprite.TexOffset[0];
    Y := TOSWBSpriteFX(ObjectEffect).Sprite.TexOffset[1];
    Z := TOSWBSpriteFX(ObjectEffect).Sprite.TexOffset[2];
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWBSpriteFX(ObjectEffect).Sprite.TexOffset := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditBSpriteFXTexOffset, Format('(%g; %g; %g)',
        [TOSWBSpriteFX(ObjectEffect).Sprite.TexOffset[0], TOSWBSpriteFX(ObjectEffect).Sprite.TexOffset[1],
        TOSWBSpriteFX(ObjectEffect).Sprite.TexOffset[2]]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.EditBSpriteFXTurnTimeChange(Sender: TObject);
begin
  if IsObjectEffectSprite then
    TOSWBSpriteFX(ObjectEffect).Sprite.TurnTime := StrToFloatDef(EditBSpriteFXTurnTime.Text,
      TOSWBSpriteFX(ObjectEffect).Sprite.TurnTime);
end;

procedure TFormPFXSourceEditor.EditBSpriteFXScrollTimeChange(Sender: TObject);
begin
  if IsObjectEffectSprite then
    TOSWBSpriteFX(ObjectEffect).Sprite.ScrollTime := StrToFloatDef(EditBSpriteFXScrollTime.Text,
      TOSWBSpriteFX(ObjectEffect).Sprite.ScrollTime);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXTurnTimeChange(Sender: TObject);
begin
  if IsObjectEffectAnimatedSprite then
    TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.TurnTime := StrToFloatDef(EditBAnimatedSpriteFXTurnTime.Text,
      TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.TurnTime);
end;

procedure TFormPFXSourceEditor.EditBSpriteFXAlphaStartFactorChange(Sender: TObject);
begin
  if IsObjectEffectSprite then
    TOSWBSpriteFX(ObjectEffect).Sprite.AlphaStartFactor := StrToFloatDef(EditBSpriteFXAlphaStartFactor.Text,
      TOSWBSpriteFX(ObjectEffect).Sprite.AlphaStartFactor);
end;

procedure TFormPFXSourceEditor.EditBSpriteFXAlphaEndFactorChange(Sender: TObject);
begin
  if IsObjectEffectSprite then
    TOSWBSpriteFX(ObjectEffect).Sprite.AlphaEndFactor := StrToFloatDef(EditBSpriteFXAlphaEndFactor.Text,
      TOSWBSpriteFX(ObjectEffect).Sprite.AlphaEndFactor);
end;

procedure TFormPFXSourceEditor.EditBSpriteFXAlphaTimeChange(Sender: TObject);
begin
  if IsObjectEffectSprite then
    TOSWBSpriteFX(ObjectEffect).Sprite.AlphaTime := StrToFloatDef(EditBSpriteFXAlphaTime.Text,
      TOSWBSpriteFX(ObjectEffect).Sprite.AlphaTime);
end;

procedure TFormPFXSourceEditor.EditBSpriteFXAlphaDeltaChange(Sender: TObject);
begin
  if IsObjectEffectSprite then
    TOSWBSpriteFX(ObjectEffect).Sprite.AlphaDelta := StrToFloatDef(EditBSpriteFXAlphaDelta.Text,
      TOSWBSpriteFX(ObjectEffect).Sprite.AlphaDelta);
end;

procedure TFormPFXSourceEditor.EditBSpriteFXAlphaPowerChange(Sender: TObject);
begin
  if IsObjectEffectSprite then
    TOSWBSpriteFX(ObjectEffect).Sprite.AlphaPower := StrToFloatDef(EditBSpriteFXAlphaPower.Text,
      TOSWBSpriteFX(ObjectEffect).Sprite.AlphaPower);
end;

procedure TFormPFXSourceEditor.CheckBoxBSpriteFXAlphaResetClick(Sender: TObject);
begin
  if IsObjectEffectSprite then
    TOSWBSpriteFX(ObjectEffect).Sprite.AlphaReset := CheckBoxBSpriteFXAlphaReset.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBSpriteFXAlphaDisabledClick(Sender: TObject);
begin
  if IsObjectEffectSprite then
    TOSWBSpriteFX(ObjectEffect).Sprite.AlphaDisabled := CheckBoxBSpriteFXAlphaDisabled.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBSpriteFXAlphaInvisibleClick(Sender: TObject);
begin
  if IsObjectEffectSprite then
    TOSWBSpriteFX(ObjectEffect).Sprite.AlphaInvisible := CheckBoxBSpriteFXAlphaInvisible.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBSpriteFXEnabledClick(Sender: TObject);
begin
  if IsObjectEffectSprite then
    TOSWBSpriteFX(ObjectEffect).Sprite.Enabled := CheckBoxBSpriteFXEnabled.Checked;
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAlphaStartFactorChange(Sender: TObject);
begin
  if IsObjectEffectAnimatedSprite then
    TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.AlphaStartFactor :=
      StrToFloatDef(EditBAnimatedSpriteFXAlphaStartFactor.Text,
      TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.AlphaStartFactor);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAlphaEndFactorChange(Sender: TObject);
begin
  if IsObjectEffectAnimatedSprite then
    TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.AlphaEndFactor :=
      StrToFloatDef(EditBAnimatedSpriteFXAlphaEndFactor.Text,
      TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.AlphaEndFactor);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAlphaTimeChange(Sender: TObject);
begin
  if IsObjectEffectAnimatedSprite then
    TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.AlphaTime := StrToFloatDef(EditBAnimatedSpriteFXAlphaTime.Text,
      TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.AlphaTime);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAlphaDeltaChange(Sender: TObject);
begin
  if IsObjectEffectAnimatedSprite then
    TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.AlphaDelta := StrToFloatDef(EditBAnimatedSpriteFXAlphaDelta.Text,
      TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.AlphaDelta);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAlphaPowerChange(Sender: TObject);
begin
  if IsObjectEffectAnimatedSprite then
    TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.AlphaPower := StrToFloatDef(EditBAnimatedSpriteFXAlphaPower.Text,
      TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.AlphaPower);
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXAlphaResetClick(Sender: TObject);
begin
  if IsObjectEffectAnimatedSprite then
    TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.AlphaReset := CheckBoxBAnimatedSpriteFXAlphaReset.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXAlphaDisabledClick(Sender: TObject);
begin
  if IsObjectEffectAnimatedSprite then
    TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.AlphaDisabled := CheckBoxBAnimatedSpriteFXAlphaDisabled.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXAlphaInvisibleClick(Sender: TObject);
begin
  if IsObjectEffectAnimatedSprite then
    TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.AlphaInvisible := CheckBoxBAnimatedSpriteFXAlphaInvisible.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXEnabledClick(Sender: TObject);
begin
  if IsObjectEffectAnimatedSprite then
    TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.Enabled := CheckBoxBAnimatedSpriteFXEnabled.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBTrailFXUVRepeatClick(Sender: TObject);
begin
  if IsObjectEffectTrail then
    TOSWBTrailFX(ObjectEffect).Trail.UVRepeat := CheckBoxBTrailFXUVRepeat.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXAxisAlignedClick(Sender: TObject);
begin
  if IsObjectEffectAnimatedSprite then
    TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.AxisAligned := CheckBoxBAnimatedSpriteFXAxisAligned.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXAxisAlignedToCameraClick(Sender: TObject);
begin
  if IsObjectEffectAnimatedSprite then
    TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.AxisAlignedToCamera :=
      CheckBoxBAnimatedSpriteFXAxisAlignedToCamera.Checked;
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAxisAlignedXChange(Sender: TObject);
begin
  if IsObjectEffectAnimatedSprite then
    TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.AxisAlignedX := StrToIntDef(EditBAnimatedSpriteFXAxisAlignedX.Text,
      TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.AxisAlignedX);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAxisAlignedYChange(Sender: TObject);
begin
  if IsObjectEffectAnimatedSprite then
    TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.AxisAlignedY := StrToIntDef(EditBAnimatedSpriteFXAxisAlignedY.Text,
      TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.AxisAlignedY);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAxisAlignedToCamDirChange(Sender: TObject);
begin
  if IsObjectEffectAnimatedSprite then
    TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.AxisAlignedToCamDir :=
      StrToIntDef(EditBAnimatedSpriteFXAxisAlignedToCamDir.Text,
      TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.AxisAlignedToCamDir);
end;

procedure TFormPFXSourceEditor.ButtonBAnimatedSpriteFXAxisAlignedToCamRotClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsObjectEffectAnimatedSprite then
  begin
    X := TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.AxisAlignedToCamRot[0];
    Y := TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.AxisAlignedToCamRot[1];
    Z := TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.AxisAlignedToCamRot[2];
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.AxisAlignedToCamRot := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXAxisAlignedToCamRot, Format('(%g; %g; %g)',
        [TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.AxisAlignedToCamRot[0],
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.AxisAlignedToCamRot[1],
        TOSWBAnimatedSpriteFX(ObjectEffect).Sprite.AxisAlignedToCamRot[2]]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonReloadClick(Sender: TObject);
begin
  if (PFXSourceLibrary <> nil) and (gProject <> nil) then
  begin
    gProject.Resource.PFXSourceLibraryFileName := gProject.Resource.PFXSourceLibraryFileName;
    PFXSourceLibrary := PFXSourceLibrary;
  end;
end;

initialization

finalization
  ReleaseFormPFXSourceEditor;

end.
