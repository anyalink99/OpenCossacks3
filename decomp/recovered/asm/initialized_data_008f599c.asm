bits 32
; OSWTexture.TOSWTextureCompression derived from decomp/recovered/source-initialized-data/enum-names.json
    dd 5149252 ; tcDefault
    dd 5149272 ; tcNone
    dd 5149288 ; tcStandard
    dd 5149308 ; tcHighQuality
    dd 5149332 ; tcHighSpeed
bits 32
; OSWTexture.TOSWTextureFilteringQuality derived from decomp/recovered/source-initialized-data/enum-names.json
    dd 5149352 ; tfNone
    dd 5149368 ; tfIsotropic
    dd 5149388 ; tfAnisotropic
    dd 5149412 ; tfAnisotropic4x
    dd 5149436 ; tfAnisotropic8x
    dd 5149460 ; tfAnisotropic16x
bits 32
; OSWTexture.TOSWTextureImageAlpha derived from decomp/recovered/source-initialized-data/enum-names.json
    dd 5149488 ; tiaDefault
    dd 5149508 ; tiaAlphaFromIntensity
    dd 5149540 ; tiaSuperBlackTransparent
    dd 5149576 ; tiaLuminance
    dd 5149600 ; tiaLuminanceSqrt
    dd 5149628 ; tiaOpaque
    dd 5149648 ; tiaTopLeftPointColorTransparent
    dd 5149688 ; tiaInverseLuminance
    dd 5149716 ; tiaInverseLuminanceSqrt
bits 32
; OSWTexture.TOSWTextureMappingMode derived from decomp/recovered/source-initialized-data/enum-names.json
    dd 5149748 ; tmmUser
    dd 5149764 ; tmmObjectLinear
    dd 5149788 ; tmmEyeLinear
    dd 5149812 ; tmmSphere
    dd 5149832 ; tmmCubeMapReflection
    dd 5149864 ; tmmCubeMapNormal
    dd 5149892 ; tmmCubeMapLight0
    dd 5149920 ; tmmEyePlane
    dd 5149940 ; tmmCubeMapCamera
bits 32
; OSWTexture.TOSWTextureFormat derived from decomp/recovered/source-initialized-data/enum-names.json
    dd 5149968 ; tfDefault
    dd 5149988 ; tfRGB
    dd 5150004 ; tfRGBA
    dd 5150020 ; tfRGB16
    dd 5150036 ; tfRGBA16
    dd 5150056 ; tfAlpha
    dd 5150072 ; tfLuminance
    dd 5150092 ; tfLuminanceAlpha
    dd 5150120 ; tfIntensity
    dd 5150140 ; tfDepth
    dd 5150156 ; tfDepth16
    dd 5150176 ; tfDepth24
    dd 5150196 ; tfNormalMap
    dd 5150216 ; tfRGBAFloat16
    dd 5150240 ; tfRGBAFloat32
bits 32
; OSWTexture.TOSWTextureMode derived from decomp/recovered/source-initialized-data/enum-names.json
    dd 5150264 ; tmDecal
    dd 5150280 ; tmModulate
    dd 5150300 ; tmBlend
    dd 5150316 ; tmReplace
bits 32
; OSWTexture.TOSWTextureWrap derived from decomp/recovered/source-initialized-data/enum-names.json
    dd 5150336 ; twBoth
    dd 5150352 ; twNone
    dd 5150368 ; twVertical
    dd 5150388 ; twHorizontal
bits 32
; OSWState.TPolygonMode derived from decomp/recovered/source-initialized-data/enum-names.json
    dd 5150412 ; pmFill
    dd 5150428 ; pmLines
    dd 5150444 ; pmPoints
bits 32
; OSWTexture.TBlendingMode derived from decomp/recovered/source-initialized-data/enum-names.json
    dd 5150464 ; bmOpaque
    dd 5150484 ; bmTransparency
    dd 5150508 ; bmAdditive
    dd 5150528 ; bmAlphaTest50
    dd 5150552 ; bmAlphaTest100
    dd 5150576 ; bmModulate
bits 32
; OSWTexture.TFaceCulling derived from decomp/recovered/source-initialized-data/enum-names.json
    dd 5150596 ; fcBufferDefault
    dd 5150620 ; fcCull
    dd 5150636 ; fcNoCull
bits 32
; OSWTexture.TMaterialOption derived from decomp/recovered/source-initialized-data/enum-names.json
    dd 5150656 ; moIgnoreFog
    dd 5150676 ; moNoLighting
