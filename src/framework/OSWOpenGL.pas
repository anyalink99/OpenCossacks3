unit OSWOpenGL;

// Win32 entry points recovered from GLScene OpenGL1x and OpenGLTokens, January 2011.
// The extension registration order and driver queries follow the OSW build.

{$IFDEF LINUX}
// OpenGL uses the C calling convention on i386 Linux.
{$MACRO ON}
{$DEFINE stdcall:=cdecl}
{$ENDIF}

interface

uses OSWOpenGLTokens, SysUtils{$IFDEF LINUX}, Xlib, XUtil{$ENDIF};

const
  GLU_FILL = 100012;
  GLU_FLAT = 100001;
  GLU_INSIDE = 100021;
  GLU_NONE = 100002;
  GLU_OUTSIDE = 100020;
  GLU_SMOOTH = 100000;
  GL_CLIP_PLANE0 = $3000;
  GL_COLOR_ARRAY = $8076;
  GL_CURRENT_COLOR = $0B00;
  GL_DISTANCE_ATTENUATION_ARB = $8129;
  GL_FILL = $1B02;
  GL_FLOAT = $1406;
  GL_FRONT = $0404;
  GL_LINES = $0001;
  GL_LINE_STRIP = $0003;
  GL_MAP2_TEXTURE_COORD_2 = $0DB4;
  GL_MAP2_VERTEX_3 = $0DB7;
  GL_MODELVIEW = $1700;
  GL_MODELVIEW_MATRIX = $0BA6;
  GL_POINTS = $0000;
  GL_POINT_FADE_THRESHOLD_SIZE_ARB = $8128;
  GL_POINT_SIZE_MAX_ARB = $8127;
  GL_POINT_SIZE_MIN_ARB = $8126;
  GL_PROJECTION = $1701;
  GL_PROJECTION_MATRIX = $0BA7;
  GL_QUADS = $0007;
  GL_STENCIL_BUFFER_BIT = $00000400;
  GL_TEXTURE_2D = $0DE1;
  GL_TRIANGLES = $0004;
  GL_TRIANGLE_FAN = $0006;
  GL_VERTEX_ARRAY = $8074;
  GL_VERSION = $1F02;
  GL_EXTENSIONS = $1F03;
  GLU_VERSION = $189C0;
  GLU_EXTENSIONS = $189C1;
  GL_MAX_TEXTURE_MAX_ANISOTROPY_EXT = $84FF;
  GL_ACCUM_ALPHA_BITS = $0D5B;
  GL_ACCUM_BLUE_BITS = $0D5A;
  GL_ACCUM_GREEN_BITS = $0D59;
  GL_ACCUM_RED_BITS = $0D58;
  GL_ALPHA_BITS = $0D55;
  GL_AUX_BUFFERS = $0C00;
  GL_BLUE_BITS = $0D54;
  GL_DEPTH_BITS = $0D56;
  GL_DOUBLEBUFFER = $0C32;
  GL_GREEN_BITS = $0D53;
  GL_INDEX_BITS = $0D51;
  GL_MAX_CLIP_PLANES = $0D32;
  GL_MAX_EVAL_ORDER = $0D30;
  GL_MAX_LIGHTS = $0D31;
  GL_MAX_LIST_NESTING = $0B31;
  GL_MAX_MODELVIEW_STACK_DEPTH = $0D36;
  GL_MAX_NAME_STACK_DEPTH = $0D37;
  GL_MAX_PIXEL_MAP_TABLE = $0D34;
  GL_MAX_PROJECTION_STACK_DEPTH = $0D38;
  GL_MAX_TEXTURE_SIZE = $0D33;
  GL_MAX_TEXTURE_STACK_DEPTH = $0D39;
  GL_MAX_TEXTURE_UNITS_ARB = $84E2;
  GL_MAX_VIEWPORT_DIMS = $0D3A;
  GL_RED_BITS = $0D52;
  GL_RENDER = $1C00;
  GL_SELECT = $1C02;
  GL_STENCIL_BITS = $0D57;
  GL_STEREO = $0C33;
  GL_SUBPIXEL_BITS = $0D50;

const
  MRT_BUFFERS: array[0..3] of Cardinal = ($0400, $0409, $040A, $040B); // @addr $8F4C78 @indirect $8FC498

var
  vIgnoreOpenGLErrors: Boolean = True; // @addr $8F4C88 @indirect $8FC7A0
  vMaxAnisotropy: Single = 1.0; // @addr $8F4C8C
  vTextureMinLOD: Single = -1000.0; // @unbound
  vTextureMaxLOD: Single = 1000.0; // @unbound
  vTextureLODBias: Single = 0.0; // @addr $8F4C90 @indirect $8FCCE8
  vTextureLODBiasMax: Single = 16.0; // @unbound
  vTextureBaseLevel: Integer = 0; // @unbound
  vTextureMaxLevel: Integer = 1000; // @unbound

var
  GL_VERSION_1_0: Boolean; // @addr $901B04
  GL_VERSION_1_1: Boolean; // @addr $901B05
  GL_VERSION_1_2: Boolean; // @addr $901B06
  GL_VERSION_1_3: Boolean; // @addr $901B07
  GL_VERSION_1_4: Boolean; // @addr $901B08
  GL_VERSION_1_5: Boolean; // @addr $901B09
  GL_VERSION_2_0: Boolean; // @addr $901B0A
  GL_VERSION_2_1: Boolean; // @addr $901B0B
  GL_VERSION_3_0: Boolean; // @addr $901B0C
  GL_VERSION_3_1: Boolean; // @addr $901B0D
  GL_VERSION_3_2: Boolean; // @addr $901B0E
  GL_VERSION_3_3: Boolean; // @addr $901B0F
  GL_VERSION_4_0: Boolean; // @addr $901B10
  GL_VERSION_4_1: Boolean; // @addr $901B11
  GL_VERSION_4_2: Boolean; // @unbound
  GL_VERSION_4_3: Boolean; // @unbound
  GL_VERSION_4_4: Boolean; // @unbound
  GLU_VERSION_1_1: Boolean; // @addr $901B12
  GLU_VERSION_1_2: Boolean; // @addr $901B13
  GLU_VERSION_1_3: Boolean; // @addr $901B14
  GL_ARB_blend_func_extended: Boolean; // @addr $901B15
  GL_ARB_color_buffer_float: Boolean; // @addr $901B16
  GL_ARB_compatibility: Boolean; // @addr $901B17
  GL_ARB_copy_buffer: Boolean; // @addr $901B18
  GL_ARB_debug_output: Boolean; // @addr $901B19
  GL_ARB_depth_buffer_float: Boolean; // @addr $901B1A
  GL_ARB_depth_clamp: Boolean; // @addr $901B1B
  GL_ARB_depth_texture: Boolean; // @addr $901B1C
  GL_ARB_draw_buffers: Boolean; // @addr $901B1D
  GL_ARB_draw_buffers_blend: Boolean; // @addr $901B1E
  GL_ARB_draw_elements_base_vertex: Boolean; // @addr $901B1F
  GL_ARB_draw_indirect: Boolean; // @addr $901B20
  GL_ARB_draw_instanced: Boolean; // @addr $901B21
  GL_ARB_ES2_compatibility: Boolean; // @addr $901B22
  GL_ARB_explicit_attrib_location: Boolean; // @addr $901B23
  GL_ARB_fragment_coord_conventions: Boolean; // @addr $901B24
  GL_ARB_fragment_program: Boolean; // @addr $901B25
  GL_ARB_fragment_program_shadow: Boolean; // @addr $901B26
  GL_ARB_fragment_shader: Boolean; // @addr $901B27
  GL_ARB_framebuffer_object: Boolean; // @addr $901B28
  GL_ARB_framebuffer_sRGB: Boolean; // @addr $901B29
  GL_ARB_geometry_shader4: Boolean; // @addr $901B2A
  GL_ARB_get_program_binary: Boolean; // @addr $901B2B
  GL_ARB_gpu_shader_fp64: Boolean; // @addr $901B2C
  GL_ARB_gpu_shader5: Boolean; // @addr $901B2D
  GL_ARB_half_float_pixel: Boolean; // @addr $901B2E
  GL_ARB_half_float_vertex: Boolean; // @addr $901B2F
  GL_ARB_imaging: Boolean; // @addr $901B30
  GL_ARB_instanced_arrays: Boolean; // @addr $901B31
  GL_ARB_map_buffer_range: Boolean; // @addr $901B32
  GL_ARB_matrix_palette: Boolean; // @addr $901B33
  GL_ARB_multisample: Boolean; // @addr $901B34
  GL_ARB_multitexture: Boolean; // @addr $901B35 @indirect $8FC6B8
  GL_ARB_occlusion_query: Boolean; // @addr $901B36 @indirect $8FCC98
  GL_ARB_occlusion_query2: Boolean; // @addr $901B37
  GL_ARB_pixel_buffer_object: Boolean; // @addr $901B38
  GL_ARB_point_parameters: Boolean; // @addr $901B39
  GL_ARB_point_sprite: Boolean; // @addr $901B3A
  GL_ARB_provoking_vertex: Boolean; // @addr $901B3B
  GL_ARB_robustness: Boolean; // @addr $901B3C
  GL_ARB_sample_shading: Boolean; // @addr $901B3D
  GL_ARB_sampler_objects: Boolean; // @addr $901B3E
  GL_ARB_seamless_cube_map: Boolean; // @addr $901B3F
  GL_ARB_separate_shader_objects: Boolean; // @addr $901B40
  GL_ARB_shader_bit_encoding: Boolean; // @addr $901B41
  GL_ARB_shader_precision: Boolean; // @addr $901B42
  GL_ARB_shader_stencil_export: Boolean; // @addr $901B43
  GL_ARB_shader_subroutine: Boolean; // @addr $901B44
  GL_ARB_shader_texture_lod: Boolean; // @addr $901B45
  GL_ARB_shading_language_100: Boolean; // @addr $901B46
  GL_ARB_shadow: Boolean; // @addr $901B47
  GL_ARB_shadow_ambient: Boolean; // @addr $901B48
  GL_ARB_shader_objects: Boolean; // @addr $901B49
  GL_ARB_sync: Boolean; // @addr $901B4A
  GL_ARB_tessellation_shader: Boolean; // @addr $901B4B
  GL_ARB_texture_border_clamp: Boolean; // @addr $901B4C
  GL_ARB_texture_buffer_object: Boolean; // @addr $901B4D
  GL_ARB_texture_buffer_object_rgb32: Boolean; // @addr $901B4E
  GL_ARB_texture_compression: Boolean; // @addr $901B4F @indirect $8FC438
  GL_ARB_texture_compression_rgtc: Boolean; // @addr $901B50
  GL_ARB_texture_cube_map: Boolean; // @addr $901B51
  GL_ARB_texture_cube_map_array: Boolean; // @addr $901B52
  GL_ARB_texture_env_add: Boolean; // @addr $901B53
  GL_ARB_texture_env_combine: Boolean; // @addr $901B54 @indirect $8FCB00
  GL_ARB_texture_env_crossbar: Boolean; // @addr $901B55 @indirect $8FC4A8
  GL_ARB_texture_env_dot3: Boolean; // @addr $901B56 @indirect $8FC88C
  GL_ARB_texture_float: Boolean; // @addr $901B57
  GL_ARB_texture_gather: Boolean; // @addr $901B58
  GL_ARB_texture_mirrored_repeat: Boolean; // @addr $901B59
  GL_ARB_texture_multisample: Boolean; // @addr $901B5A
  GL_ARB_texture_non_power_of_two: Boolean; // @addr $901B5B
  GL_ARB_texture_query_lod: Boolean; // @addr $901B5C
  GL_ARB_texture_rectangle: Boolean; // @addr $901B5D
  GL_ARB_texture_rg: Boolean; // @addr $901B5E
  GL_ARB_texture_rgb10_a2ui: Boolean; // @addr $901B5F
  GL_ARB_texture_swizzle: Boolean; // @addr $901B60
  GL_ARB_timer_query: Boolean; // @addr $901B61
  GL_ARB_transform_feedback2: Boolean; // @addr $901B62
  GL_ARB_transform_feedback3: Boolean; // @addr $901B63
  GL_ARB_transpose_matrix: Boolean; // @addr $901B64
  GL_ARB_uniform_buffer_object: Boolean; // @addr $901B65
  GL_ARB_vertex_array_bgra: Boolean; // @addr $901B66
  GL_ARB_vertex_array_object: Boolean; // @addr $901B67
  GL_ARB_vertex_attrib_64bit: Boolean; // @addr $901B68
  GL_ARB_vertex_blend: Boolean; // @addr $901B69
  GL_ARB_vertex_buffer_object: Boolean; // @addr $901B6A
  GL_ARB_vertex_program: Boolean; // @addr $901B6B
  GL_ARB_vertex_shader: Boolean; // @addr $901B6C
  GL_ARB_vertex_type_2_10_10_10_rev: Boolean; // @addr $901B6D
  GL_ARB_viewport_array: Boolean; // @addr $901B6E
  GL_ARB_window_pos: Boolean; // @addr $901B6F
  GL_ARB_texture_compression_bptc: Boolean; // @addr $901B70
  GL_3DFX_multisample: Boolean; // @addr $901B71
  GL_3DFX_tbuffer: Boolean; // @addr $901B72
  GL_3DFX_texture_compression_FXT1: Boolean; // @addr $901B73
  GL_ATI_draw_buffers: Boolean; // @addr $901B74
  GL_ATI_texture_compression_3dc: Boolean; // @addr $901B75
  GL_ATI_texture_float: Boolean; // @addr $901B76
  GL_ATI_texture_mirror_once: Boolean; // @addr $901B77
  GL_S3_s3tc: Boolean; // @addr $901B78
  GL_EXT_abgr: Boolean; // @addr $901B79
  GL_EXT_bgra: Boolean; // @addr $901B7A
  GL_EXT_bindable_uniform: Boolean; // @addr $901B7B
  GL_EXT_blend_color: Boolean; // @addr $901B7C
  GL_EXT_blend_equation_separate: Boolean; // @addr $901B7D
  GL_EXT_blend_func_separate: Boolean; // @addr $901B7E
  GL_EXT_blend_logic_op: Boolean; // @addr $901B7F
  GL_EXT_blend_minmax: Boolean; // @addr $901B80
  GL_EXT_blend_subtract: Boolean; // @addr $901B81
  GL_EXT_Cg_shader: Boolean; // @addr $901B82
  GL_EXT_clip_volume_hint: Boolean; // @addr $901B83
  GL_EXT_compiled_vertex_array: Boolean; // @addr $901B84 @indirect $8FBBEC
  GL_EXT_copy_texture: Boolean; // @addr $901B85
  GL_EXT_depth_bounds_test: Boolean; // @addr $901B86
  GL_EXT_draw_buffers2: Boolean; // @addr $901B87
  GL_EXT_draw_instanced: Boolean; // @addr $901B88
  GL_EXT_draw_range_elements: Boolean; // @addr $901B89
  GL_EXT_fog_coord: Boolean; // @addr $901B8A
  GL_EXT_framebuffer_blit: Boolean; // @addr $901B8B
  GL_EXT_framebuffer_multisample: Boolean; // @addr $901B8C
  GL_EXT_framebuffer_object: Boolean; // @addr $901B8D
  GL_EXT_framebuffer_sRGB: Boolean; // @addr $901B8E
  GL_EXT_geometry_shader4: Boolean; // @addr $901B8F
  GL_EXT_gpu_program_parameters: Boolean; // @addr $901B90
  GL_EXT_gpu_shader4: Boolean; // @addr $901B91
  GL_EXT_multi_draw_arrays: Boolean; // @addr $901B92
  GL_EXT_multisample: Boolean; // @addr $901B93
  GL_EXT_packed_depth_stencil: Boolean; // @addr $901B94
  GL_EXT_packed_float: Boolean; // @addr $901B95
  GL_EXT_packed_pixels: Boolean; // @addr $901B96
  GL_EXT_paletted_texture: Boolean; // @addr $901B97
  GL_EXT_pixel_buffer_object: Boolean; // @addr $901B98
  GL_EXT_polygon_offset: Boolean; // @addr $901B99
  GL_EXT_rescale_normal: Boolean; // @addr $901B9A
  GL_EXT_secondary_color: Boolean; // @addr $901B9B
  GL_EXT_separate_specular_color: Boolean; // @addr $901B9C
  GL_EXT_shadow_funcs: Boolean; // @addr $901B9D
  GL_EXT_shared_texture_palette: Boolean; // @addr $901B9E
  GL_EXT_stencil_clear_tag: Boolean; // @addr $901B9F
  GL_EXT_stencil_two_side: Boolean; // @addr $901BA0
  GL_EXT_stencil_wrap: Boolean; // @addr $901BA1
  GL_EXT_texture3D: Boolean; // @addr $901BA2
  GL_EXT_texture_array: Boolean; // @addr $901BA3
  GL_EXT_texture_buffer_object: Boolean; // @addr $901BA4
  GL_EXT_texture_compression_latc: Boolean; // @addr $901BA5
  GL_EXT_texture_compression_rgtc: Boolean; // @addr $901BA6
  GL_EXT_texture_compression_s3tc: Boolean; // @addr $901BA7
  GL_EXT_texture_cube_map: Boolean; // @addr $901BA8
  GL_EXT_texture_edge_clamp: Boolean; // @addr $901BA9 @indirect $8FC8FC
  GL_EXT_texture_env_add: Boolean; // @addr $901BAA
  GL_EXT_texture_env_combine: Boolean; // @addr $901BAB
  GL_EXT_texture_env_dot3: Boolean; // @addr $901BAC
  GL_EXT_texture_filter_anisotropic: Boolean; // @addr $901BAD
  GL_EXT_texture_integer: Boolean; // @addr $901BAE
  GL_EXT_texture_lod: Boolean; // @addr $901BAF
  GL_EXT_texture_lod_bias: Boolean; // @addr $901BB0
  GL_EXT_texture_mirror_clamp: Boolean; // @addr $901BB1
  GL_EXT_texture_object: Boolean; // @addr $901BB2
  GL_EXT_texture_rectangle: Boolean; // @addr $901BB3
  GL_EXT_texture_sRGB: Boolean; // @addr $901BB4
  GL_EXT_texture_shared_exponent: Boolean; // @addr $901BB5
  GL_EXT_timer_query: Boolean; // @addr $901BB6
  GL_EXT_transform_feedback: Boolean; // @addr $901BB7
  GL_EXT_vertex_array: Boolean; // @addr $901BB8
  GL_HP_occlusion_test: Boolean; // @addr $901BB9 @indirect $8FC234
  GL_IBM_rasterpos_clip: Boolean; // @addr $901BBA
  GL_KTX_buffer_region: Boolean; // @addr $901BBB
  GL_MESA_resize_buffers: Boolean; // @addr $901BBC
  GL_NV_blend_square: Boolean; // @addr $901BBD
  GL_NV_conditional_render: Boolean; // @addr $901BBE
  GL_NV_copy_image: Boolean; // @addr $901BBF
  GL_NV_depth_buffer_float: Boolean; // @addr $901BC0
  GL_NV_fence: Boolean; // @addr $901BC1
  GL_NV_float_buffer: Boolean; // @addr $901BC2
  GL_NV_fog_distance: Boolean; // @addr $901BC3
  GL_NV_geometry_program4: Boolean; // @addr $901BC4
  GL_NV_light_max_exponent: Boolean; // @addr $901BC5
  GL_NV_multisample_filter_hint: Boolean; // @addr $901BC6
  GL_NV_occlusion_query: Boolean; // @addr $901BC7
  GL_NV_point_sprite: Boolean; // @addr $901BC8
  GL_NV_primitive_restart: Boolean; // @addr $901BC9
  GL_NV_register_combiners: Boolean; // @addr $901BCA
  GL_NV_shader_buffer_load: Boolean; // @addr $901BCB
  GL_NV_texgen_reflection: Boolean; // @addr $901BCC
  GL_NV_texture_compression_vtc: Boolean; // @addr $901BCD
  GL_NV_texture_env_combine4: Boolean; // @addr $901BCE @indirect $8FBE80
  GL_NV_texture_rectangle: Boolean; // @addr $901BCF
  GL_NV_texture_shader: Boolean; // @addr $901BD0
  GL_NV_texture_shader2: Boolean; // @addr $901BD1
  GL_NV_texture_shader3: Boolean; // @addr $901BD2
  GL_NV_transform_feedback: Boolean; // @addr $901BD3
  GL_NV_vertex_array_range: Boolean; // @addr $901BD4
  GL_NV_vertex_array_range2: Boolean; // @addr $901BD5
  GL_NV_vertex_buffer_unified_memory: Boolean; // @addr $901BD6
  GL_NV_vertex_program: Boolean; // @addr $901BD7
  GL_NV_framebuffer_multisample_coverage: Boolean; // @addr $901BD8
  GL_SGI_color_matrix: Boolean; // @addr $901BD9
  GL_SGIS_generate_mipmap: Boolean; // @addr $901BDA @indirect $8FCD2C
  GL_SGIS_multisample: Boolean; // @addr $901BDB
  GL_SGIS_texture_border_clamp: Boolean; // @addr $901BDC
  GL_SGIS_texture_color_mask: Boolean; // @addr $901BDD
  GL_SGIS_texture_edge_clamp: Boolean; // @addr $901BDE
  GL_SGIS_texture_lod: Boolean; // @addr $901BDF
  GL_SGIX_depth_texture: Boolean; // @addr $901BE0
  GL_SGIX_shadow: Boolean; // @addr $901BE1
  GL_SGIX_shadow_ambient: Boolean; // @addr $901BE2
  GL_AMD_vertex_shader_tessellator: Boolean; // @addr $901BE3
  GL_WIN_swap_hint: Boolean; // @addr $901BE4
  WGL_ARB_buffer_region: Boolean; // @addr $901BE5
  WGL_ARB_create_context: Boolean; // @addr $901BE6
  WGL_ARB_create_context_profile: Boolean; // @addr $901BE7
  WGL_ARB_extensions_string: Boolean; // @addr $901BE8
  WGL_ARB_framebuffer_sRGB: Boolean; // @addr $901BE9
  WGL_ARB_make_current_read: Boolean; // @addr $901BEA
  WGL_ARB_multisample: Boolean; // @addr $901BEB
  WGL_ARB_pbuffer: Boolean; // @addr $901BEC @indirect $8FC3EC
  WGL_ARB_pixel_format: Boolean; // @addr $901BED @indirect $8FBA9C
  WGL_ARB_pixel_format_float: Boolean; // @addr $901BEE
  WGL_ARB_render_texture: Boolean; // @addr $901BEF
  WGL_ATI_pixel_format_float: Boolean; // @addr $901BF0
  WGL_EXT_framebuffer_sRGB: Boolean; // @addr $901BF1
  WGL_EXT_pixel_format_packed_float: Boolean; // @addr $901BF2
  WGL_EXT_swap_control: Boolean; // @addr $901BF3
  WGL_NV_gpu_affinity: Boolean; // @addr $901BF4
  WGL_NV_render_depth_texture: Boolean; // @addr $901BF5
  WGL_NV_render_texture_rectangle: Boolean; // @addr $901BF6
  WGL_NV_float_buffer: Boolean; // @addr $901BF7
{$IFDEF LINUX}
  GLX_VERSION_1_1: Boolean;
  GLX_VERSION_1_2: Boolean;
  GLX_VERSION_1_3: Boolean;
  GLX_VERSION_1_4: Boolean;
  GLX_ARB_create_context: Boolean;
  GLX_ARB_create_context_profile: Boolean;
  GLX_ARB_framebuffer_sRGB: Boolean;
  GLX_ARB_multisample: Boolean;
  GLX_EXT_framebuffer_sRGB: Boolean;
  GLX_EXT_fbconfig_packed_float: Boolean;
  GLX_SGIS_multisample: Boolean;
  GLX_EXT_visual_info: Boolean;
  GLX_SGI_swap_control: Boolean;
  GLX_SGI_video_sync: Boolean;
  GLX_SGI_make_current_read: Boolean;
  GLX_SGIX_video_source: Boolean;
  GLX_EXT_visual_rating: Boolean;
  GLX_EXT_import_context: Boolean;
  GLX_SGIX_fbconfig: Boolean;
  GLX_SGIX_pbuffer: Boolean;
  GLX_SGI_cushion: Boolean;
  GLX_SGIX_video_resize: Boolean;
  GLX_SGIX_dmbuffer: Boolean;
  GLX_SGIX_swap_group: Boolean;
  GLX_SGIX_swap_barrier: Boolean;
  GLX_SGIS_blended_overlay: Boolean;
  GLX_SGIS_shared_multisample: Boolean;
  GLX_SUN_get_transparent_index: Boolean;
  GLX_3DFX_multisample: Boolean;
  GLX_MESA_copy_sub_buffer: Boolean;
  GLX_MESA_pixmap_colormap: Boolean;
  GLX_MESA_release_buffers: Boolean;
  GLX_MESA_set_3dfx_mode: Boolean;
  GLX_SGIX_visual_select_group: Boolean;
  GLX_SGIX_hyperpipe: Boolean;
  GLX_NV_multisample_coverage: Boolean;
{$ENDIF}
  GL_GREMEDY_frame_terminator: Boolean; // @addr $901BF8
  GL_GREMEDY_string_marker: Boolean; // @addr $901BF9
  GLU_EXT_object_space_tess: Boolean; // @addr $901BFA
  GLU_EXT_nurbs_tessellator: Boolean; // @addr $901BFB
  GLU_EXT_TEXTURE: Boolean; // @addr $901BFC
  glBlendColor: PFNGLBLENDCOLORPROC; // @addr $901C00
  glBlendEquation: PFNGLBLENDEQUATIONPROC; // @addr $901C04
  glDrawRangeElements: PFNGLDRAWRANGEELEMENTSPROC; // @addr $901C08
  glTexImage3D: PFNGLTEXIMAGE3DPROC; // @addr $901C0C
  glTexSubImage3D: PFNGLTEXSUBIMAGE3DPROC; // @addr $901C10
  glCopyTexSubImage3D: PFNGLCOPYTEXSUBIMAGE3DPROC; // @addr $901C14
  glColorTable: PFNGLCOLORTABLEPROC; // @addr $901C18
  glColorTableParameterfv: PFNGLCOLORTABLEPARAMETERFVPROC; // @addr $901C1C
  glColorTableParameteriv: PFNGLCOLORTABLEPARAMETERIVPROC; // @addr $901C20
  glCopyColorTable: PFNGLCOPYCOLORTABLEPROC; // @addr $901C24
  glGetColorTable: PFNGLGETCOLORTABLEPROC; // @addr $901C28
  glGetColorTableParameterfv: PFNGLGETCOLORTABLEPARAMETERFVPROC; // @addr $901C2C
  glGetColorTableParameteriv: PFNGLGETCOLORTABLEPARAMETERIVPROC; // @addr $901C30
  glColorSubTable: PFNGLCOLORSUBTABLEPROC; // @addr $901C34
  glCopyColorSubTable: PFNGLCOPYCOLORSUBTABLEPROC; // @addr $901C38
  glConvolutionFilter1D: PFNGLCONVOLUTIONFILTER1DPROC; // @addr $901C3C
  glConvolutionFilter2D: PFNGLCONVOLUTIONFILTER2DPROC; // @addr $901C40
  glConvolutionParameterf: PFNGLCONVOLUTIONPARAMETERFPROC; // @addr $901C44
  glConvolutionParameterfv: PFNGLCONVOLUTIONPARAMETERFVPROC; // @addr $901C48
  glConvolutionParameteri: PFNGLCONVOLUTIONPARAMETERIPROC; // @addr $901C4C
  glConvolutionParameteriv: PFNGLCONVOLUTIONPARAMETERIVPROC; // @addr $901C50
  glCopyConvolutionFilter1D: PFNGLCOPYCONVOLUTIONFILTER1DPROC; // @addr $901C54
  glCopyConvolutionFilter2D: PFNGLCOPYCONVOLUTIONFILTER2DPROC; // @addr $901C58
  glGetConvolutionFilter: PFNGLGETCONVOLUTIONFILTERPROC; // @addr $901C5C
  glGetConvolutionParameterfv: PFNGLGETCONVOLUTIONPARAMETERFVPROC; // @addr $901C60
  glGetConvolutionParameteriv: PFNGLGETCONVOLUTIONPARAMETERIVPROC; // @addr $901C64
  glGetSeparableFilter: PFNGLGETSEPARABLEFILTERPROC; // @addr $901C68
  glSeparableFilter2D: PFNGLSEPARABLEFILTER2DPROC; // @addr $901C6C
  glGetHistogram: PFNGLGETHISTOGRAMPROC; // @addr $901C70
  glGetHistogramParameterfv: PFNGLGETHISTOGRAMPARAMETERFVPROC; // @addr $901C74
  glGetHistogramParameteriv: PFNGLGETHISTOGRAMPARAMETERIVPROC; // @addr $901C78
  glGetMinmax: PFNGLGETMINMAXPROC; // @addr $901C7C
  glGetMinmaxParameterfv: PFNGLGETMINMAXPARAMETERFVPROC; // @addr $901C80
  glGetMinmaxParameteriv: PFNGLGETMINMAXPARAMETERIVPROC; // @addr $901C84
  glHistogram: PFNGLHISTOGRAMPROC; // @addr $901C88
  glMinmax: PFNGLMINMAXPROC; // @addr $901C8C
  glResetHistogram: PFNGLRESETHISTOGRAMPROC; // @addr $901C90
  glResetMinmax: PFNGLRESETMINMAXPROC; // @addr $901C94
  glActiveTexture: PFNGLACTIVETEXTUREPROC; // @addr $901C98
  glSampleCoverage: PFNGLSAMPLECOVERAGEPROC; // @addr $901C9C
  glCompressedTexImage3D: PFNGLCOMPRESSEDTEXIMAGE3DPROC; // @addr $901CA0
  glCompressedTexImage2D: PFNGLCOMPRESSEDTEXIMAGE2DPROC; // @addr $901CA4
  glCompressedTexImage1D: PFNGLCOMPRESSEDTEXIMAGE1DPROC; // @addr $901CA8
  glCompressedTexSubImage3D: PFNGLCOMPRESSEDTEXSUBIMAGE3DPROC; // @addr $901CAC
  glCompressedTexSubImage2D: PFNGLCOMPRESSEDTEXSUBIMAGE2DPROC; // @addr $901CB0
  glCompressedTexSubImage1D: PFNGLCOMPRESSEDTEXSUBIMAGE1DPROC; // @addr $901CB4
  glGetCompressedTexImage: PFNGLGETCOMPRESSEDTEXIMAGEPROC; // @addr $901CB8
  glClientActiveTexture: PFNGLCLIENTACTIVETEXTUREPROC; // @addr $901CBC
  glMultiTexCoord1d: PFNGLMULTITEXCOORD1DPROC; // @addr $901CC0
  glMultiTexCoord1dV: PFNGLMULTITEXCOORD1DVPROC; // @addr $901CC4
  glMultiTexCoord1f: PFNGLMULTITEXCOORD1FPROC; // @addr $901CC8
  glMultiTexCoord1fV: PFNGLMULTITEXCOORD1FVPROC; // @addr $901CCC
  glMultiTexCoord1i: PFNGLMULTITEXCOORD1IPROC; // @addr $901CD0
  glMultiTexCoord1iV: PFNGLMULTITEXCOORD1IVPROC; // @addr $901CD4
  glMultiTexCoord1s: PFNGLMULTITEXCOORD1SPROC; // @addr $901CD8
  glMultiTexCoord1sV: PFNGLMULTITEXCOORD1SVPROC; // @addr $901CDC
  glMultiTexCoord2d: PFNGLMULTITEXCOORD2DPROC; // @addr $901CE0
  glMultiTexCoord2dv: PFNGLMULTITEXCOORD2DVPROC; // @addr $901CE4
  glMultiTexCoord2f: PFNGLMULTITEXCOORD2FPROC; // @addr $901CE8
  glMultiTexCoord2fv: PFNGLMULTITEXCOORD2FVPROC; // @addr $901CEC
  glMultiTexCoord2i: PFNGLMULTITEXCOORD2IPROC; // @addr $901CF0
  glMultiTexCoord2iv: PFNGLMULTITEXCOORD2IVPROC; // @addr $901CF4
  glMultiTexCoord2s: PFNGLMULTITEXCOORD2SPROC; // @addr $901CF8
  glMultiTexCoord2sv: PFNGLMULTITEXCOORD2SVPROC; // @addr $901CFC
  glMultiTexCoord3d: PFNGLMULTITEXCOORD3DPROC; // @addr $901D00
  glMultiTexCoord3dv: PFNGLMULTITEXCOORD3DVPROC; // @addr $901D04
  glMultiTexCoord3f: PFNGLMULTITEXCOORD3FPROC; // @addr $901D08
  glMultiTexCoord3fv: PFNGLMULTITEXCOORD3FVPROC; // @addr $901D0C
  glMultiTexCoord3i: PFNGLMULTITEXCOORD3IPROC; // @addr $901D10
  glMultiTexCoord3iv: PFNGLMULTITEXCOORD3IVPROC; // @addr $901D14
  glMultiTexCoord3s: PFNGLMULTITEXCOORD3SPROC; // @addr $901D18
  glMultiTexCoord3sv: PFNGLMULTITEXCOORD3SVPROC; // @addr $901D1C
  glMultiTexCoord4d: PFNGLMULTITEXCOORD4DPROC; // @addr $901D20
  glMultiTexCoord4dv: PFNGLMULTITEXCOORD4DVPROC; // @addr $901D24
  glMultiTexCoord4f: PFNGLMULTITEXCOORD4FPROC; // @addr $901D28
  glMultiTexCoord4fv: PFNGLMULTITEXCOORD4FVPROC; // @addr $901D2C
  glMultiTexCoord4i: PFNGLMULTITEXCOORD4IPROC; // @addr $901D30
  glMultiTexCoord4iv: PFNGLMULTITEXCOORD4IVPROC; // @addr $901D34
  glMultiTexCoord4s: PFNGLMULTITEXCOORD4SPROC; // @addr $901D38
  glMultiTexCoord4sv: PFNGLMULTITEXCOORD4SVPROC; // @addr $901D3C
  glLoadTransposeMatrixf: PFNGLLOADTRANSPOSEMATRIXFPROC; // @addr $901D40
  glLoadTransposeMatrixd: PFNGLLOADTRANSPOSEMATRIXDPROC; // @addr $901D44
  glMultTransposeMatrixf: PFNGLMULTTRANSPOSEMATRIXFPROC; // @addr $901D48
  glMultTransposeMatrixd: PFNGLMULTTRANSPOSEMATRIXDPROC; // @addr $901D4C
  glBlendFuncSeparate: PFNGLBLENDFUNCSEPARATEPROC; // @addr $901D50
  glMultiDrawArrays: PFNGLMULTIDRAWARRAYSPROC; // @addr $901D54
  glMultiDrawElements: PFNGLMULTIDRAWELEMENTSPROC; // @addr $901D58
  glPointParameterf: PFNGLPOINTPARAMETERFPROC; // @addr $901D5C
  glPointParameterfv: PFNGLPOINTPARAMETERFVPROC; // @addr $901D60
  glPointParameteri: PFNGLPOINTPARAMETERIPROC; // @addr $901D64
  glPointParameteriv: PFNGLPOINTPARAMETERIVPROC; // @addr $901D68
  glFogCoordf: PFNGLFOGCOORDFPROC; // @addr $901D6C
  glFogCoordfv: PFNGLFOGCOORDFVPROC; // @addr $901D70
  glFogCoordd: PFNGLFOGCOORDDPROC; // @addr $901D74
  glFogCoorddv: PFNGLFOGCOORDDVPROC; // @addr $901D78
  glFogCoordPointer: PFNGLFOGCOORDPOINTERPROC; // @addr $901D7C
  glSecondaryColor3b: PFNGLSECONDARYCOLOR3BPROC; // @addr $901D80
  glSecondaryColor3bv: PFNGLSECONDARYCOLOR3BVPROC; // @addr $901D84
  glSecondaryColor3d: PFNGLSECONDARYCOLOR3DPROC; // @addr $901D88
  glSecondaryColor3dv: PFNGLSECONDARYCOLOR3DVPROC; // @addr $901D8C
  glSecondaryColor3f: PFNGLSECONDARYCOLOR3FPROC; // @addr $901D90
  glSecondaryColor3fv: PFNGLSECONDARYCOLOR3FVPROC; // @addr $901D94
  glSecondaryColor3i: PFNGLSECONDARYCOLOR3IPROC; // @addr $901D98
  glSecondaryColor3iv: PFNGLSECONDARYCOLOR3IVPROC; // @addr $901D9C
  glSecondaryColor3s: PFNGLSECONDARYCOLOR3SPROC; // @addr $901DA0
  glSecondaryColor3sv: PFNGLSECONDARYCOLOR3SVPROC; // @addr $901DA4
  glSecondaryColor3ub: PFNGLSECONDARYCOLOR3UBPROC; // @addr $901DA8
  glSecondaryColor3ubv: PFNGLSECONDARYCOLOR3UBVPROC; // @addr $901DAC
  glSecondaryColor3ui: PFNGLSECONDARYCOLOR3UIPROC; // @addr $901DB0
  glSecondaryColor3uiv: PFNGLSECONDARYCOLOR3UIVPROC; // @addr $901DB4
  glSecondaryColor3us: PFNGLSECONDARYCOLOR3USPROC; // @addr $901DB8
  glSecondaryColor3usv: PFNGLSECONDARYCOLOR3USVPROC; // @addr $901DBC
  glSecondaryColorPointer: PFNGLSECONDARYCOLORPOINTERPROC; // @addr $901DC0
  glWindowPos2d: PFNGLWINDOWPOS2DPROC; // @addr $901DC4
  glWindowPos2dv: PFNGLWINDOWPOS2DVPROC; // @addr $901DC8
  glWindowPos2f: PFNGLWINDOWPOS2FPROC; // @addr $901DCC
  glWindowPos2fv: PFNGLWINDOWPOS2FVPROC; // @addr $901DD0
  glWindowPos2i: PFNGLWINDOWPOS2IPROC; // @addr $901DD4
  glWindowPos2iv: PFNGLWINDOWPOS2IVPROC; // @addr $901DD8
  glWindowPos2s: PFNGLWINDOWPOS2SPROC; // @addr $901DDC
  glWindowPos2sv: PFNGLWINDOWPOS2SVPROC; // @addr $901DE0
  glWindowPos3d: PFNGLWINDOWPOS3DPROC; // @addr $901DE4
  glWindowPos3dv: PFNGLWINDOWPOS3DVPROC; // @addr $901DE8
  glWindowPos3f: PFNGLWINDOWPOS3FPROC; // @addr $901DEC
  glWindowPos3fv: PFNGLWINDOWPOS3FVPROC; // @addr $901DF0
  glWindowPos3i: PFNGLWINDOWPOS3IPROC; // @addr $901DF4
  glWindowPos3iv: PFNGLWINDOWPOS3IVPROC; // @addr $901DF8
  glWindowPos3s: PFNGLWINDOWPOS3SPROC; // @addr $901DFC
  glWindowPos3sv: PFNGLWINDOWPOS3SVPROC; // @addr $901E00
  glGenQueries: PFNGLGENQUERIESPROC; // @addr $901E04
  glDeleteQueries: PFNGLDELETEQUERIESPROC; // @addr $901E08
  glIsQuery: PFNGLISQUERYPROC; // @addr $901E0C
  glBeginQuery: PFNGLBEGINQUERYPROC; // @addr $901E10
  glEndQuery: PFNGLENDQUERYPROC; // @addr $901E14
  glGetQueryiv: PFNGLGETQUERYIVPROC; // @addr $901E18
  glGetQueryObjectiv: PFNGLGETQUERYOBJECTIVPROC; // @addr $901E1C
  glGetQueryObjectuiv: PFNGLGETQUERYOBJECTUIVPROC; // @addr $901E20
  glBindBuffer: PFNGLBINDBUFFERPROC; // @addr $901E24
  glDeleteBuffers: PFNGLDELETEBUFFERSPROC; // @addr $901E28
  glGenBuffers: PFNGLGENBUFFERSPROC; // @addr $901E2C
  glIsBuffer: PFNGLISBUFFERPROC; // @addr $901E30
  glBufferData: PFNGLBUFFERDATAPROC; // @addr $901E34
  glBufferSubData: PFNGLBUFFERSUBDATAPROC; // @addr $901E38
  glGetBufferSubData: PFNGLGETBUFFERSUBDATAPROC; // @addr $901E3C
  glMapBuffer: PFNGLMAPBUFFERPROC; // @addr $901E40
  glUnmapBuffer: PFNGLUNMAPBUFFERPROC; // @addr $901E44
  glGetBufferParameteriv: PFNGLGETBUFFERPARAMETERIVPROC; // @addr $901E48
  glGetBufferPointerv: PFNGLGETBUFFERPOINTERVPROC; // @addr $901E4C
  glBlendEquationSeparate: PFNGLBLENDEQUATIONSEPARATEPROC; // @addr $901E50
  glDrawBuffers: PFNGLDRAWBUFFERSPROC; // @addr $901E54
  glStencilOpSeparate: PFNGLSTENCILOPSEPARATEPROC; // @addr $901E58
  glStencilFuncSeparate: PFNGLSTENCILFUNCSEPARATEPROC; // @addr $901E5C
  glStencilMaskSeparate: PFNGLSTENCILMASKSEPARATEPROC; // @addr $901E60
  glAttachShader: PFNGLATTACHSHADERPROC; // @addr $901E64
  glBindAttribLocation: PFNGLBINDATTRIBLOCATIONPROC; // @addr $901E68
  glCompileShader: PFNGLCOMPILESHADERPROC; // @addr $901E6C
  glCreateProgram: PFNGLCREATEPROGRAMPROC; // @addr $901E70
  glCreateShader: PFNGLCREATESHADERPROC; // @addr $901E74
  glDeleteProgram: PFNGLDELETEPROGRAMPROC; // @addr $901E78
  glDeleteShader: PFNGLDELETESHADERPROC; // @addr $901E7C
  glDetachShader: PFNGLDETACHSHADERPROC; // @addr $901E80
  glDisableVertexAttribArray: PFNGLDISABLEVERTEXATTRIBARRAYPROC; // @addr $901E84
  glEnableVertexAttribArray: PFNGLENABLEVERTEXATTRIBARRAYPROC; // @addr $901E88
  glGetActiveAttrib: PFNGLGETACTIVEATTRIBPROC; // @addr $901E8C
  glGetActiveUniform: PFNGLGETACTIVEUNIFORMPROC; // @addr $901E90
  glGetAttachedShaders: PFNGLGETATTACHEDSHADERSPROC; // @addr $901E94
  glGetAttribLocation: PFNGLGETATTRIBLOCATIONPROC; // @addr $901E98
  glGetProgramiv: PFNGLGETPROGRAMIVPROC; // @addr $901E9C
  glGetProgramInfoLog: PFNGLGETPROGRAMINFOLOGPROC; // @addr $901EA0
  glGetShaderiv: PFNGLGETSHADERIVPROC; // @addr $901EA4
  glGetShaderInfoLog: PFNGLGETSHADERINFOLOGPROC; // @addr $901EA8
  glGetShaderSource: PFNGLGETSHADERSOURCEPROC; // @addr $901EAC
  glGetUniformLocation: PFNGLGETUNIFORMLOCATIONPROC; // @addr $901EB0
  glGetUniformfv: PFNGLGETUNIFORMFVPROC; // @addr $901EB4
  glGetUniformiv: PFNGLGETUNIFORMIVPROC; // @addr $901EB8
  glGetVertexAttribdv: PFNGLGETVERTEXATTRIBDVPROC; // @addr $901EBC
  glGetVertexAttribfv: PFNGLGETVERTEXATTRIBFVPROC; // @addr $901EC0
  glGetVertexAttribiv: PFNGLGETVERTEXATTRIBIVPROC; // @addr $901EC4
  glGetVertexAttribPointerv: PFNGLGETVERTEXATTRIBPOINTERVPROC; // @addr $901EC8
  glIsProgram: PFNGLISPROGRAMPROC; // @addr $901ECC
  glIsShader: PFNGLISSHADERPROC; // @addr $901ED0
  glLinkProgram: PFNGLLINKPROGRAMPROC; // @addr $901ED4
  glShaderSource: PFNGLSHADERSOURCEPROC; // @addr $901ED8
  glUseProgram: PFNGLUSEPROGRAMPROC; // @addr $901EDC
  glUniform1f: PFNGLUNIFORM1FPROC; // @addr $901EE0
  glUniform2f: PFNGLUNIFORM2FPROC; // @addr $901EE4
  glUniform3f: PFNGLUNIFORM3FPROC; // @addr $901EE8
  glUniform4f: PFNGLUNIFORM4FPROC; // @addr $901EEC
  glUniform1i: PFNGLUNIFORM1IPROC; // @addr $901EF0
  glUniform2i: PFNGLUNIFORM2IPROC; // @addr $901EF4
  glUniform3i: PFNGLUNIFORM3IPROC; // @addr $901EF8
  glUniform4i: PFNGLUNIFORM4IPROC; // @addr $901EFC
  glUniform1fv: PFNGLUNIFORM1FVPROC; // @addr $901F00
  glUniform2fv: PFNGLUNIFORM2FVPROC; // @addr $901F04
  glUniform3fv: PFNGLUNIFORM3FVPROC; // @addr $901F08
  glUniform4fv: PFNGLUNIFORM4FVPROC; // @addr $901F0C
  glUniform1iv: PFNGLUNIFORM1IVPROC; // @addr $901F10
  glUniform2iv: PFNGLUNIFORM2IVPROC; // @addr $901F14
  glUniform3iv: PFNGLUNIFORM3IVPROC; // @addr $901F18
  glUniform4iv: PFNGLUNIFORM4IVPROC; // @addr $901F1C
  glUniformMatrix2fv: PFNGLUNIFORMMATRIX2FVPROC; // @addr $901F20
  glUniformMatrix3fv: PFNGLUNIFORMMATRIX3FVPROC; // @addr $901F24
  glUniformMatrix4fv: PFNGLUNIFORMMATRIX4FVPROC; // @addr $901F28
  glValidateProgram: PFNGLVALIDATEPROGRAMPROC; // @addr $901F2C
  glVertexAttrib1d: PFNGLVERTEXATTRIB1DPROC; // @addr $901F30
  glVertexAttrib1dv: PFNGLVERTEXATTRIB1DVPROC; // @addr $901F34
  glVertexAttrib1f: PFNGLVERTEXATTRIB1FPROC; // @addr $901F38
  glVertexAttrib1fv: PFNGLVERTEXATTRIB1FVPROC; // @addr $901F3C
  glVertexAttrib1s: PFNGLVERTEXATTRIB1SPROC; // @addr $901F40
  glVertexAttrib1sv: PFNGLVERTEXATTRIB1SVPROC; // @addr $901F44
  glVertexAttrib2d: PFNGLVERTEXATTRIB2DPROC; // @addr $901F48
  glVertexAttrib2dv: PFNGLVERTEXATTRIB2DVPROC; // @addr $901F4C
  glVertexAttrib2f: PFNGLVERTEXATTRIB2FPROC; // @addr $901F50
  glVertexAttrib2fv: PFNGLVERTEXATTRIB2FVPROC; // @addr $901F54
  glVertexAttrib2s: PFNGLVERTEXATTRIB2SPROC; // @addr $901F58
  glVertexAttrib2sv: PFNGLVERTEXATTRIB2SVPROC; // @addr $901F5C
  glVertexAttrib3d: PFNGLVERTEXATTRIB3DPROC; // @addr $901F60
  glVertexAttrib3dv: PFNGLVERTEXATTRIB3DVPROC; // @addr $901F64
  glVertexAttrib3f: PFNGLVERTEXATTRIB3FPROC; // @addr $901F68
  glVertexAttrib3fv: PFNGLVERTEXATTRIB3FVPROC; // @addr $901F6C
  glVertexAttrib3s: PFNGLVERTEXATTRIB3SPROC; // @addr $901F70
  glVertexAttrib3sv: PFNGLVERTEXATTRIB3SVPROC; // @addr $901F74
  glVertexAttrib4Nbv: PFNGLVERTEXATTRIB4NBVPROC; // @addr $901F78
  glVertexAttrib4Niv: PFNGLVERTEXATTRIB4NIVPROC; // @addr $901F7C
  glVertexAttrib4Nsv: PFNGLVERTEXATTRIB4NSVPROC; // @addr $901F80
  glVertexAttrib4Nub: PFNGLVERTEXATTRIB4NUBPROC; // @addr $901F84
  glVertexAttrib4Nubv: PFNGLVERTEXATTRIB4NUBVPROC; // @addr $901F88
  glVertexAttrib4Nuiv: PFNGLVERTEXATTRIB4NUIVPROC; // @addr $901F8C
  glVertexAttrib4Nusv: PFNGLVERTEXATTRIB4NUSVPROC; // @addr $901F90
  glVertexAttrib4bv: PFNGLVERTEXATTRIB4BVPROC; // @addr $901F94
  glVertexAttrib4d: PFNGLVERTEXATTRIB4DPROC; // @addr $901F98
  glVertexAttrib4dv: PFNGLVERTEXATTRIB4DVPROC; // @addr $901F9C
  glVertexAttrib4f: PFNGLVERTEXATTRIB4FPROC; // @addr $901FA0
  glVertexAttrib4fv: PFNGLVERTEXATTRIB4FVPROC; // @addr $901FA4
  glVertexAttrib4iv: PFNGLVERTEXATTRIB4IVPROC; // @addr $901FA8
  glVertexAttrib4s: PFNGLVERTEXATTRIB4SPROC; // @addr $901FAC
  glVertexAttrib4sv: PFNGLVERTEXATTRIB4SVPROC; // @addr $901FB0
  glVertexAttrib4ubv: PFNGLVERTEXATTRIB4UBVPROC; // @addr $901FB4
  glVertexAttrib4uiv: PFNGLVERTEXATTRIB4UIVPROC; // @addr $901FB8
  glVertexAttrib4usv: PFNGLVERTEXATTRIB4USVPROC; // @addr $901FBC
  glVertexAttribPointer: PFNGLVERTEXATTRIBPOINTERPROC; // @addr $901FC0
  glUniformMatrix2x3fv: PFNGLUNIFORMMATRIX2X3FVPROC; // @addr $901FC4
  glUniformMatrix3x2fv: PFNGLUNIFORMMATRIX3X2FVPROC; // @addr $901FC8
  glUniformMatrix2x4fv: PFNGLUNIFORMMATRIX2X4FVPROC; // @addr $901FCC
  glUniformMatrix4x2fv: PFNGLUNIFORMMATRIX4X2FVPROC; // @addr $901FD0
  glUniformMatrix3x4fv: PFNGLUNIFORMMATRIX3X4FVPROC; // @addr $901FD4
  glUniformMatrix4x3fv: PFNGLUNIFORMMATRIX4X3FVPROC; // @addr $901FD8
  glVertexAttribI1i: PFNGLVERTEXATTRIBI1IPROC; // @addr $901FDC
  glVertexAttribI2i: PFNGLVERTEXATTRIBI2IPROC; // @addr $901FE0
  glVertexAttribI3i: PFNGLVERTEXATTRIBI3IPROC; // @addr $901FE4
  glVertexAttribI4i: PFNGLVERTEXATTRIBI4IPROC; // @addr $901FE8
  glVertexAttribI1ui: PFNGLVERTEXATTRIBI1UIPROC; // @addr $901FEC
  glVertexAttribI2ui: PFNGLVERTEXATTRIBI2UIPROC; // @addr $901FF0
  glVertexAttribI3ui: PFNGLVERTEXATTRIBI3UIPROC; // @addr $901FF4
  glVertexAttribI4ui: PFNGLVERTEXATTRIBI4UIPROC; // @addr $901FF8
  glVertexAttribI1iv: PFNGLVERTEXATTRIBI1IVPROC; // @addr $901FFC
  glVertexAttribI2iv: PFNGLVERTEXATTRIBI2IVPROC; // @addr $902000
  glVertexAttribI3iv: PFNGLVERTEXATTRIBI3IVPROC; // @addr $902004
  glVertexAttribI4iv: PFNGLVERTEXATTRIBI4IVPROC; // @addr $902008
  glVertexAttribI1uiv: PFNGLVERTEXATTRIBI1UIVPROC; // @addr $90200C
  glVertexAttribI2uiv: PFNGLVERTEXATTRIBI2UIVPROC; // @addr $902010
  glVertexAttribI3uiv: PFNGLVERTEXATTRIBI3UIVPROC; // @addr $902014
  glVertexAttribI4uiv: PFNGLVERTEXATTRIBI4UIVPROC; // @addr $902018
  glVertexAttribI4bv: PFNGLVERTEXATTRIBI4BVPROC; // @addr $90201C
  glVertexAttribI4sv: PFNGLVERTEXATTRIBI4SVPROC; // @addr $902020
  glVertexAttribI4ubv: PFNGLVERTEXATTRIBI4UBVPROC; // @addr $902024
  glVertexAttribI4usv: PFNGLVERTEXATTRIBI4USVPROC; // @addr $902028
  glVertexAttribIPointer: PFNGLVERTEXATTRIBIPOINTERPROC; // @addr $90202C
  glGetVertexAttribIiv: PFNGLGETVERTEXATTRIBIIVPROC; // @addr $902030
  glGetVertexAttribIuiv: PFNGLGETVERTEXATTRIBIUIVPROC; // @addr $902034
  glUniform1ui: PFNGLUNIFORM1UIPROC; // @addr $902038
  glUniform2ui: PFNGLUNIFORM2UIPROC; // @addr $90203C
  glUniform3ui: PFNGLUNIFORM3UIPROC; // @addr $902040
  glUniform4ui: PFNGLUNIFORM4UIPROC; // @addr $902044
  glUniform1uiv: PFNGLUNIFORM1UIVPROC; // @addr $902048
  glUniform2uiv: PFNGLUNIFORM2UIVPROC; // @addr $90204C
  glUniform3uiv: PFNGLUNIFORM3UIVPROC; // @addr $902050
  glUniform4uiv: PFNGLUNIFORM4UIVPROC; // @addr $902054
  glGetUniformuiv: PFNGLGETUNIFORMUIVPROC; // @addr $902058
  glBindFragDataLocation: PFNGLBINDFRAGDATALOCATIONPROC; // @addr $90205C
  glGetFragDataLocation: PFNGLGETFRAGDATALOCATIONPROC; // @addr $902060
  glBeginConditionalRender: PFNGLBEGINCONDITIONALRENDERPROC; // @addr $902064
  glEndConditionalRender: PFNGLENDCONDITIONALRENDERPROC; // @addr $902068
  glClampColor: PFNGLCLAMPCOLORPROC; // @addr $90206C
  glTexParameterIiv: PFNGLTEXPARAMETERIIVPROC; // @addr $902070
  glTexParameterIuiv: PFNGLTEXPARAMETERIUIVPROC; // @addr $902074
  glGetTexParameterIiv: PFNGLGETTEXPARAMETERIIVPROC; // @addr $902078
  glGetTexParameterIuiv: PFNGLGETTEXPARAMETERIUIVPROC; // @addr $90207C
  glColorMaski: PFNGLCOLORMASKIPROC; // @addr $902080
  glGetBooleani_v: PFNGLGETBOOLEANI_VPROC; // @addr $902084
  glGetIntegeri_v: PFNGLGETINTEGERI_VPROC; // @addr $902088
  glEnablei: PFNGLENABLEIPROC; // @addr $90208C
  glDisablei: PFNGLDISABLEIPROC; // @addr $902090
  glIsEnabledi: PFNGLISENABLEDIPROC; // @addr $902094
  glBindBufferRange: PFNGLBINDBUFFERRANGEPROC; // @addr $902098
  glBindBufferBase: PFNGLBINDBUFFERBASEPROC; // @addr $90209C
  glBeginTransformFeedback: PFNGLBEGINTRANSFORMFEEDBACKPROC; // @addr $9020A0
  glEndTransformFeedback: PFNGLENDTRANSFORMFEEDBACKPROC; // @addr $9020A4
  glTransformFeedbackVaryings: PFNGLTRANSFORMFEEDBACKVARYINGSPROC; // @addr $9020A8
  glGetTransformFeedbackVarying: PFNGLGETTRANSFORMFEEDBACKVARYINGPROC; // @addr $9020AC
  glClearBufferiv: PFNGLCLEARBUFFERIVPROC; // @addr $9020B0
  glClearBufferuiv: PFNGLCLEARBUFFERUIVPROC; // @addr $9020B4
  glClearBufferfv: PFNGLCLEARBUFFERFVPROC; // @addr $9020B8
  glClearBufferfi: PFNGLCLEARBUFFERFIPROC; // @addr $9020BC
  glGetStringi: PFNGLGETSTRINGIPROC; // @addr $9020C0
  glDrawArraysInstanced: PFNGLDRAWARRAYSINSTANCEDPROC; // @addr $9020C4
  glDrawElementsInstanced: PFNGLDRAWELEMENTSINSTANCEDPROC; // @addr $9020C8
  glTexBuffer: PFNGLTEXBUFFERPROC; // @addr $9020CC
  glPrimitiveRestartIndex: PFNGLPRIMITIVERESTARTINDEXPROC; // @addr $9020D0
  glGetInteger64i_v: PFNGLGETINTEGER64I_VPROC; // @addr $9020D4
  glGetBufferParameteri64v: PFNGLGETBUFFERPARAMETERI64VPROC; // @addr $9020D8
  glFramebufferTexture: PFNGLFRAMEBUFFERTEXTUREPROC; // @addr $9020DC
  glVertexAttribDivisor: PFNGLVERTEXATTRIBDIVISORPROC; // @addr $9020E0
  glMinSampleShading: PFNGLMINSAMPLESHADINGPROC; // @addr $9020E4
  glBlendEquationi: PFNGLBLENDEQUATIONIPROC; // @addr $9020E8
  glBlendEquationSeparatei: PFNGLBLENDEQUATIONSEPARATEIPROC; // @addr $9020EC
  glBlendFunci: PFNGLBLENDFUNCIPROC; // @addr $9020F0
  glBlendFuncSeparatei: PFNGLBLENDFUNCSEPARATEIPROC; // @addr $9020F4
  gluNurbsCallbackDataEXT: PFNGLUNURBSCALLBACKDATAEXTPROC; // @addr $9020F8
  gluNewNurbsTessellatorEXT: PFNGLUNEWNURBSTESSELLATOREXTPROC; // @addr $9020FC
  gluDeleteNurbsTessellatorEXT: PFNGLUDELETENURBSTESSELLATOREXTPROC; // @addr $902100
{$IFNDEF LINUX}
  wglCreateBufferRegionARB: PFNWGLCREATEBUFFERREGIONARBPROC; // @addr $902104
  wglDeleteBufferRegionARB: PFNWGLDELETEBUFFERREGIONARBPROC; // @addr $902108
  wglSaveBufferRegionARB: PFNWGLSAVEBUFFERREGIONARBPROC; // @addr $90210C
  wglRestoreBufferRegionARB: PFNWGLRESTOREBUFFERREGIONARBPROC; // @addr $902110
  wglGetExtensionsStringARB: PFNWGLGETEXTENSIONSSTRINGARBPROC; // @addr $902114
  wglGetPixelFormatAttribivARB: PFNWGLGETPIXELFORMATATTRIBIVARBPROC; // @addr $902118
  wglGetPixelFormatAttribfvARB: PFNWGLGETPIXELFORMATATTRIBFVARBPROC; // @addr $90211C
  wglChoosePixelFormatARB: PFNWGLCHOOSEPIXELFORMATARBPROC; // @addr $902120
  wglMakeContextCurrentARB: PFNWGLMAKECONTEXTCURRENTARBPROC; // @addr $902124
  wglGetCurrentReadDCARB: PFNWGLGETCURRENTREADDCARBPROC; // @addr $902128
  wglCreatePbufferARB: PFNWGLCREATEPBUFFERARBPROC; // @addr $90212C
  wglGetPbufferDCARB: PFNWGLGETPBUFFERDCARBPROC; // @addr $902130
  wglReleasePbufferDCARB: PFNWGLRELEASEPBUFFERDCARBPROC; // @addr $902134
  wglDestroyPbufferARB: PFNWGLDESTROYPBUFFERARBPROC; // @addr $902138
  wglQueryPbufferARB: PFNWGLQUERYPBUFFERARBPROC; // @addr $90213C
  wglBindTexImageARB: PFNWGLBINDTEXIMAGEARBPROC; // @addr $902140
  wglReleaseTexImageARB: PFNWGLRELEASETEXIMAGEARBPROC; // @addr $902144
  wglSetPbufferAttribARB: PFNWGLSETPBUFFERATTRIBARBPROC; // @addr $902148
  wglCreateContextAttribsARB: PFNWGLCREATECONTEXTATTRIBSARBPROC; // @addr $90214C
  wglEnumGpusNV: PFNWGLENUMGPUSNVPROC; // @addr $902150
  wglEnumGpuDevicesNV: PFNWGLENUMGPUDEVICESNVPROC; // @addr $902154
  wglCreateAffinityDCNV: PFNWGLCREATEAFFINITYDCNVPROC; // @addr $902158
  wglEnumGpusFromAffinityDCNV: PFNWGLENUMGPUSFROMAFFINITYDCNVPROC; // @addr $90215C
  wglDeleteDCNV: PFNWGLDELETEDCNVPROC; // @addr $902160
  wglSwapIntervalEXT: PFNWGLSWAPINTERVALEXTPROC; // @addr $902164
  wglGetSwapIntervalEXT: PFNWGLGETSWAPINTERVALEXTPROC; // @addr $902168
{$ELSE}
  glXChooseFBConfig: PFNGLXCHOOSEFBCONFIGPROC;
  glXGetFBConfigAttrib: PFNGLXGETFBCONFIGATTRIBPROC;
  glXGetFBConfigs: PFNGLXGETFBCONFIGSPROC;
  glXGetVisualFromFBConfig: PFNGLXGETVISUALFROMFBCONFIGPROC;
  glXCreateWindow: PFNGLXCREATEWINDOWPROC;
  glXDestroyWindow: PFNGLXDESTROYWINDOWPROC;
  glXCreatePixmap: PFNGLXCREATEPIXMAPPROC;
  glXDestroyPixmap: PFNGLXDESTROYPIXMAPPROC;
  glXCreatePbuffer: PFNGLXCREATEPBUFFERPROC;
  glXDestroyPbuffer: PFNGLXDESTROYPBUFFERPROC;
  glXQueryDrawable: PFNGLXQUERYDRAWABLEPROC;
  glXCreateNewContext: PFNGLXCREATENEWCONTEXTPROC;
  glXMakeContextCurrent: PFNGLXMAKECONTEXTCURRENTPROC;
  glXGetCurrentReadDrawable: PFNGLXGETCURRENTREADDRAWABLEPROC;
  glXQueryContext: PFNGLXQUERYCONTEXTPROC;
  glXSelectEvent: PFNGLXSELECTEVENTPROC;
  glXGetSelectedEvent: PFNGLXGETSELECTEDEVENTPROC;
  glXBindTexImageARB: PFNGLXBINDTEXIMAGEARBPROC;
  glXReleaseTexImageARB: PFNGLXRELEASETEXIMAGEARBPROC;
  glxDrawableAttribARB: PFNGLXDRAWABLEATTRIBARBPROC;
  glXCreateContextAttribsARB: PFNGLXCREATECONTEXTATTRIBSARBPROC;
  glXGetProcAddress: PFNGLXGETPROCADDRESSPROC;
  glXGetProcAddressARB: PFNGLXGETPROCADDRESSARBPROC;
  glXSwapIntervalSGI: PFNGLXSWAPINTERVALSGIPROC;
  glXGetVideoSyncSGI: PFNGLXGETVIDEOSYNCSGIPROC;
  glXWaitVideoSyncSGI: PFNGLXWAITVIDEOSYNCSGIPROC;
  glXFreeContextEXT: PFNGLXFREECONTEXTEXTPROC;
  glXGetContextIDEXT: PFNGLXGETCONTEXTIDEXTPROC;
  glXGetCurrentDisplayEXT: PFNGLXGETCURRENTDISPLAYEXTPROC;
  glXImportContextEXT: PFNGLXIMPORTCONTEXTEXTPROC;
  glXQueryContextInfoEXT: PFNGLXQUERYCONTEXTINFOEXTPROC;
  glXCopySubBufferMESA: PFNGLXCOPYSUBBUFFERMESAPROC;
  glXCreateGLXPixmapMESA: PFNGLXCREATEGLXPIXMAPMESAPROC;
  glXReleaseBuffersMESA: PFNGLXRELEASEBUFFERSMESAPROC;
  glXSet3DfxModeMESA: PFNGLXSET3DFXMODEMESAPROC;
  glXBindTexImageEXT: PFNGLXBINDTEXIMAGEEXTPROC;
  glXReleaseTexImageEXT: PFNGLXRELEASETEXIMAGEEXTPROC;
  glXMakeCurrentReadSGI: PFNGLXMAKECURRENTREADSGIPROC;
  glXGetCurrentReadDrawableSGI: PFNGLXGETCURRENTREADDRAWABLESGIPROC;
  glXGetFBConfigAttribSGIX: PFNGLXGETFBCONFIGATTRIBSGIXPROC;
  glXChooseFBConfigSGIX: PFNGLXCHOOSEFBCONFIGSGIXPROC;
  glXCreateGLXPixmapWithConfigSGIX: PFNGLXCREATEGLXPIXMAPWITHCONFIGSGIXPROC;
  glXCreateContextWithConfigSGIX: PFNGLXCREATECONTEXTWITHCONFIGSGIXPROC;
  glXGetVisualFromFBConfigSGIX: PFNGLXGETVISUALFROMFBCONFIGSGIXPROC;
  glXGetFBConfigFromVisualSGIX: PFNGLXGETFBCONFIGFROMVISUALSGIXPROC;
  glXCreateGLXPbufferSGIX: PFNGLXCREATEGLXPBUFFERSGIXPROC;
  glXDestroyGLXPbufferSGIX: PFNGLXDESTROYGLXPBUFFERSGIXPROC;
  glXQueryGLXPbufferSGIX: PFNGLXQUERYGLXPBUFFERSGIXPROC;
  glXSelectEventSGIX: PFNGLXSELECTEVENTSGIXPROC;
  glXGetSelectedEventSGIX: PFNGLXGETSELECTEDEVENTSGIXPROC;
  glXCushionSGI: PFNGLXCUSHIONSGIPROC;
  glXBindChannelToWindowSGIX: PFNGLXBINDCHANNELTOWINDOWSGIXPROC;
  glXChannelRectSGIX: PFNGLXCHANNELRECTSGIXPROC;
  glXQueryChannelRectSGIX: PFNGLXQUERYCHANNELRECTSGIXPROC;
  glXQueryChannelDeltasSGIX: PFNGLXQUERYCHANNELDELTASSGIXPROC;
  glXChannelRectSyncSGIX: PFNGLXCHANNELRECTSYNCSGIXPROC;
  glXJoinSwapGroupSGIX: PFNGLXJOINSWAPGROUPSGIXPROC;
  glXBindSwapBarrierSGIX: PFNGLXBINDSWAPBARRIERSGIXPROC;
  glXQueryMaxSwapBarriersSGIX: PFNGLXQUERYMAXSWAPBARRIERSSGIXPROC;
  glXQueryHyperpipeNetworkSGIX: PFNGLXQUERYHYPERPIPENETWORKSGIXPROC;
  glXHyperpipeConfigSGIX: PFNGLXHYPERPIPECONFIGSGIXPROC;
  glXQueryHyperpipeConfigSGIX: PFNGLXQUERYHYPERPIPECONFIGSGIXPROC;
  glXDestroyHyperpipeConfigSGIX: PFNGLXDESTROYHYPERPIPECONFIGSGIXPROC;
  glXBindHyperpipeSGIX: PFNGLXBINDHYPERPIPESGIXPROC;
  glXQueryHyperpipeBestAttribSGIX: PFNGLXQUERYHYPERPIPEBESTATTRIBSGIXPROC;
  glXHyperpipeAttribSGIX: PFNGLXHYPERPIPEATTRIBSGIXPROC;
  glXQueryHyperpipeAttribSGIX: PFNGLXQUERYHYPERPIPEATTRIBSGIXPROC;
  glXGetAGPOffsetMESA: PFNGLXGETAGPOFFSETMESAPROC;
  glXEnumerateVideoDevicesNV: PFNGLXENUMERATEVIDEODEVICESNVPROC;
  glXBindVideoDeviceNV: PFNGLXBINDVIDEODEVICENVPROC;
  glxGetVideoDeviceNV: PFNGLXGETVIDEODEVICENVPROC;
  glXAllocateMemoryNV: PFNGLXALLOCATEMEMORYNVPROC;
  glXFreeMemoryNV: PFNGLXFREEMEMORYNVPROC;
  glXReleaseVideoDeviceNV: PFNGLXRELEASEVIDEODEVICENVPROC;
  glXBindVideoImageNV: PFNGLXBINDVIDEOIMAGENVPROC;
  glXReleaseVideoImageNV: PFNGLXRELEASEVIDEOIMAGENVPROC;
  glXSendPbufferToVideoNV: PFNGLXSENDPBUFFERTOVIDEONVPROC;
  glXGetVideoInfoNV: PFNGLXGETVIDEOINFONVPROC;
  glXJoinSwapGroupNV: PFNGLXJOINSWAPGROUPNVPROC;
  glXBindSwapBarrierNV: PFNGLXBINDSWAPBARRIERNVPROC;
  glXQuerySwapGroupNV: PFNGLXQUERYSWAPGROUPNVPROC;
  glXQueryMaxSwapGroupsNV: PFNGLXQUERYMAXSWAPGROUPSNVPROC;
  glXQueryFrameCountNV: PFNGLXQUERYFRAMECOUNTNVPROC;
  glXResetFrameCountNV: PFNGLXRESETFRAMECOUNTNVPROC;
  glXBindVideoCaptureDeviceNV: PFNGLXBINDVIDEOCAPTUREDEVICENVPROC;
  glXEnumerateVideoCaptureDevicesNV: PFNGLXENUMERATEVIDEOCAPTUREDEVICESNVPROC;
  glxLockVideoCaptureDeviceNV: PFNGLXLOCKVIDEOCAPTUREDEVICENVPROC;
  glXQueryVideoCaptureDeviceNV: PFNGLXQUERYVIDEOCAPTUREDEVICENVPROC;
  glXReleaseVideoCaptureDeviceNV: PFNGLXRELEASEVIDEOCAPTUREDEVICENVPROC;
  glXSwapIntervalEXT: PFNGLXSWAPINTERVALEXTPROC;
  glXCopyImageSubDataNV: PFNGLXCOPYIMAGESUBDATANVPROC;
{$ENDIF}
  glSamplePassARB: PFNGLSAMPLEPASSARBPROC; // @addr $90216C
  glActiveTextureARB: PFNGLACTIVETEXTUREARBPROC; // @addr $902170 @indirect $8FC87C
  glClientActiveTextureARB: PFNGLCLIENTACTIVETEXTUREARBPROC; // @addr $902174
  glMultiTexCoord1dARB: PFNGLMULTITEXCOORD1DARBPROC; // @addr $902178
  glMultiTexCoord1dVARB: PFNGLMULTITEXCOORD1DVARBPROC; // @addr $90217C
  glMultiTexCoord1fARB: PFNGLMULTITEXCOORD1FARBPROC; // @addr $902180
  glMultiTexCoord1fVARB: PFNGLMULTITEXCOORD1FVARBPROC; // @addr $902184
  glMultiTexCoord1iARB: PFNGLMULTITEXCOORD1IARBPROC; // @addr $902188
  glMultiTexCoord1iVARB: PFNGLMULTITEXCOORD1IVARBPROC; // @addr $90218C
  glMultiTexCoord1sARB: PFNGLMULTITEXCOORD1SARBPROC; // @addr $902190
  glMultiTexCoord1sVARB: PFNGLMULTITEXCOORD1SVARBPROC; // @addr $902194
  glMultiTexCoord2dARB: PFNGLMULTITEXCOORD2DARBPROC; // @addr $902198
  glMultiTexCoord2dvARB: PFNGLMULTITEXCOORD2DVARBPROC; // @addr $90219C
  glMultiTexCoord2fARB: PFNGLMULTITEXCOORD2FARBPROC; // @addr $9021A0
  glMultiTexCoord2fvARB: PFNGLMULTITEXCOORD2FVARBPROC; // @addr $9021A4
  glMultiTexCoord2iARB: PFNGLMULTITEXCOORD2IARBPROC; // @addr $9021A8
  glMultiTexCoord2ivARB: PFNGLMULTITEXCOORD2IVARBPROC; // @addr $9021AC
  glMultiTexCoord2sARB: PFNGLMULTITEXCOORD2SARBPROC; // @addr $9021B0
  glMultiTexCoord2svARB: PFNGLMULTITEXCOORD2SVARBPROC; // @addr $9021B4
  glMultiTexCoord3dARB: PFNGLMULTITEXCOORD3DARBPROC; // @addr $9021B8
  glMultiTexCoord3dvARB: PFNGLMULTITEXCOORD3DVARBPROC; // @addr $9021BC
  glMultiTexCoord3fARB: PFNGLMULTITEXCOORD3FARBPROC; // @addr $9021C0
  glMultiTexCoord3fvARB: PFNGLMULTITEXCOORD3FVARBPROC; // @addr $9021C4
  glMultiTexCoord3iARB: PFNGLMULTITEXCOORD3IARBPROC; // @addr $9021C8
  glMultiTexCoord3ivARB: PFNGLMULTITEXCOORD3IVARBPROC; // @addr $9021CC
  glMultiTexCoord3sARB: PFNGLMULTITEXCOORD3SARBPROC; // @addr $9021D0
  glMultiTexCoord3svARB: PFNGLMULTITEXCOORD3SVARBPROC; // @addr $9021D4
  glMultiTexCoord4dARB: PFNGLMULTITEXCOORD4DARBPROC; // @addr $9021D8
  glMultiTexCoord4dvARB: PFNGLMULTITEXCOORD4DVARBPROC; // @addr $9021DC
  glMultiTexCoord4fARB: PFNGLMULTITEXCOORD4FARBPROC; // @addr $9021E0
  glMultiTexCoord4fvARB: PFNGLMULTITEXCOORD4FVARBPROC; // @addr $9021E4
  glMultiTexCoord4iARB: PFNGLMULTITEXCOORD4IARBPROC; // @addr $9021E8
  glMultiTexCoord4ivARB: PFNGLMULTITEXCOORD4IVARBPROC; // @addr $9021EC
  glMultiTexCoord4sARB: PFNGLMULTITEXCOORD4SARBPROC; // @addr $9021F0
  glMultiTexCoord4svARB: PFNGLMULTITEXCOORD4SVARBPROC; // @addr $9021F4
  glLoadTransposeMatrixfARB: PFNGLLOADTRANSPOSEMATRIXFARBPROC; // @addr $9021F8
  glLoadTransposeMatrixdARB: PFNGLLOADTRANSPOSEMATRIXDARBPROC; // @addr $9021FC
  glMultTransposeMatrixfARB: PFNGLMULTTRANSPOSEMATRIXFARBPROC; // @addr $902200
  glMultTransposeMatrixdARB: PFNGLMULTTRANSPOSEMATRIXDARBPROC; // @addr $902204
  glSampleCoverageARB: PFNGLSAMPLECOVERAGEARBPROC; // @addr $902208
  glCompressedTexImage3DARB: PFNGLCOMPRESSEDTEXIMAGE3DARBPROC; // @addr $90220C
  glCompressedTexImage2DARB: PFNGLCOMPRESSEDTEXIMAGE2DARBPROC; // @addr $902210
  glCompressedTexImage1DARB: PFNGLCOMPRESSEDTEXIMAGE1DARBPROC; // @addr $902214
  glCompressedTexSubImage3DARB: PFNGLCOMPRESSEDTEXSUBIMAGE3DARBPROC; // @addr $902218
  glCompressedTexSubImage2DARB: PFNGLCOMPRESSEDTEXSUBIMAGE2DARBPROC; // @addr $90221C
  glCompressedTexSubImage1DARB: PFNGLCOMPRESSEDTEXSUBIMAGE1DARBPROC; // @addr $902220
  glGetCompressedTexImageARB: PFNGLGETCOMPRESSEDTEXIMAGEARBPROC; // @addr $902224
  glPointParameterfARB: PFNGLPOINTPARAMETERFARBPROC; // @addr $902228
  glPointParameterfvARB: PFNGLPOINTPARAMETERFVARBPROC; // @addr $90222C
  glWeightbvARB: PFNGLWEIGHTBVARBPROC; // @addr $902230
  glWeightsvARB: PFNGLWEIGHTSVARBPROC; // @addr $902234
  glWeightivARB: PFNGLWEIGHTIVARBPROC; // @addr $902238
  glWeightfvARB: PFNGLWEIGHTFVARBPROC; // @addr $90223C
  glWeightdvARB: PFNGLWEIGHTDVARBPROC; // @addr $902240
  glWeightubvARB: PFNGLWEIGHTUBVARBPROC; // @addr $902244
  glWeightusvARB: PFNGLWEIGHTUSVARBPROC; // @addr $902248
  glWeightuivARB: PFNGLWEIGHTUIVARBPROC; // @addr $90224C
  glWeightPointerARB: PFNGLWEIGHTPOINTERARBPROC; // @addr $902250
  glVertexBlendARB: PFNGLVERTEXBLENDARBPROC; // @addr $902254
  glCurrentPaletteMatrixARB: PFNGLCURRENTPALETTEMATRIXARBPROC; // @addr $902258
  glMatrixIndexubvARB: PFNGLMATRIXINDEXUBVARBPROC; // @addr $90225C
  glMatrixIndexusvARB: PFNGLMATRIXINDEXUSVARBPROC; // @addr $902260
  glMatrixIndexuivARB: PFNGLMATRIXINDEXUIVARBPROC; // @addr $902264
  glMatrixIndexPointerARB: PFNGLMATRIXINDEXPOINTERARBPROC; // @addr $902268
  glWindowPos2dARB: PFNGLWINDOWPOS2DARBPROC; // @addr $90226C
  glWindowPos2dvARB: PFNGLWINDOWPOS2DVARBPROC; // @addr $902270
  glWindowPos2fARB: PFNGLWINDOWPOS2FARBPROC; // @addr $902274
  glWindowPos2fvARB: PFNGLWINDOWPOS2FVARBPROC; // @addr $902278
  glWindowPos2iARB: PFNGLWINDOWPOS2IARBPROC; // @addr $90227C
  glWindowPos2ivARB: PFNGLWINDOWPOS2IVARBPROC; // @addr $902280
  glWindowPos2sARB: PFNGLWINDOWPOS2SARBPROC; // @addr $902284
  glWindowPos2svARB: PFNGLWINDOWPOS2SVARBPROC; // @addr $902288
  glWindowPos3dARB: PFNGLWINDOWPOS3DARBPROC; // @addr $90228C
  glWindowPos3dvARB: PFNGLWINDOWPOS3DVARBPROC; // @addr $902290
  glWindowPos3fARB: PFNGLWINDOWPOS3FARBPROC; // @addr $902294
  glWindowPos3fvARB: PFNGLWINDOWPOS3FVARBPROC; // @addr $902298
  glWindowPos3iARB: PFNGLWINDOWPOS3IARBPROC; // @addr $90229C
  glWindowPos3ivARB: PFNGLWINDOWPOS3IVARBPROC; // @addr $9022A0
  glWindowPos3sARB: PFNGLWINDOWPOS3SARBPROC; // @addr $9022A4
  glWindowPos3svARB: PFNGLWINDOWPOS3SVARBPROC; // @addr $9022A8
  glVertexAttrib1dARB: PFNGLVERTEXATTRIB1DARBPROC; // @addr $9022AC
  glVertexAttrib1dvARB: PFNGLVERTEXATTRIB1DVARBPROC; // @addr $9022B0
  glVertexAttrib1fARB: PFNGLVERTEXATTRIB1FARBPROC; // @addr $9022B4
  glVertexAttrib1fvARB: PFNGLVERTEXATTRIB1FVARBPROC; // @addr $9022B8
  glVertexAttrib1sARB: PFNGLVERTEXATTRIB1SARBPROC; // @addr $9022BC
  glVertexAttrib1svARB: PFNGLVERTEXATTRIB1SVARBPROC; // @addr $9022C0
  glVertexAttrib2dARB: PFNGLVERTEXATTRIB2DARBPROC; // @addr $9022C4
  glVertexAttrib2dvARB: PFNGLVERTEXATTRIB2DVARBPROC; // @addr $9022C8
  glVertexAttrib2fARB: PFNGLVERTEXATTRIB2FARBPROC; // @addr $9022CC
  glVertexAttrib2fvARB: PFNGLVERTEXATTRIB2FVARBPROC; // @addr $9022D0
  glVertexAttrib2sARB: PFNGLVERTEXATTRIB2SARBPROC; // @addr $9022D4
  glVertexAttrib2svARB: PFNGLVERTEXATTRIB2SVARBPROC; // @addr $9022D8
  glVertexAttrib3dARB: PFNGLVERTEXATTRIB3DARBPROC; // @addr $9022DC
  glVertexAttrib3dvARB: PFNGLVERTEXATTRIB3DVARBPROC; // @addr $9022E0
  glVertexAttrib3fARB: PFNGLVERTEXATTRIB3FARBPROC; // @addr $9022E4
  glVertexAttrib3fvARB: PFNGLVERTEXATTRIB3FVARBPROC; // @addr $9022E8
  glVertexAttrib3sARB: PFNGLVERTEXATTRIB3SARBPROC; // @addr $9022EC
  glVertexAttrib3svARB: PFNGLVERTEXATTRIB3SVARBPROC; // @addr $9022F0
  glVertexAttrib4NbvARB: PFNGLVERTEXATTRIB4NBVARBPROC; // @addr $9022F4
  glVertexAttrib4NivARB: PFNGLVERTEXATTRIB4NIVARBPROC; // @addr $9022F8
  glVertexAttrib4NsvARB: PFNGLVERTEXATTRIB4NSVARBPROC; // @addr $9022FC
  glVertexAttrib4NubARB: PFNGLVERTEXATTRIB4NUBARBPROC; // @addr $902300
  glVertexAttrib4NubvARB: PFNGLVERTEXATTRIB4NUBVARBPROC; // @addr $902304
  glVertexAttrib4NuivARB: PFNGLVERTEXATTRIB4NUIVARBPROC; // @addr $902308
  glVertexAttrib4NusvARB: PFNGLVERTEXATTRIB4NUSVARBPROC; // @addr $90230C
  glVertexAttrib4bvARB: PFNGLVERTEXATTRIB4BVARBPROC; // @addr $902310
  glVertexAttrib4dARB: PFNGLVERTEXATTRIB4DARBPROC; // @addr $902314
  glVertexAttrib4dvARB: PFNGLVERTEXATTRIB4DVARBPROC; // @addr $902318
  glVertexAttrib4fARB: PFNGLVERTEXATTRIB4FARBPROC; // @addr $90231C
  glVertexAttrib4fvARB: PFNGLVERTEXATTRIB4FVARBPROC; // @addr $902320
  glVertexAttrib4ivARB: PFNGLVERTEXATTRIB4IVARBPROC; // @addr $902324
  glVertexAttrib4sARB: PFNGLVERTEXATTRIB4SARBPROC; // @addr $902328
  glVertexAttrib4svARB: PFNGLVERTEXATTRIB4SVARBPROC; // @addr $90232C
  glVertexAttrib4ubvARB: PFNGLVERTEXATTRIB4UBVARBPROC; // @addr $902330
  glVertexAttrib4uivARB: PFNGLVERTEXATTRIB4UIVARBPROC; // @addr $902334
  glVertexAttrib4usvARB: PFNGLVERTEXATTRIB4USVARBPROC; // @addr $902338
  glVertexAttribPointerARB: PFNGLVERTEXATTRIBPOINTERARBPROC; // @addr $90233C
  glEnableVertexAttribArrayARB: PFNGLENABLEVERTEXATTRIBARRAYARBPROC; // @addr $902340
  glDisableVertexAttribArrayARB: PFNGLDISABLEVERTEXATTRIBARRAYARBPROC; // @addr $902344
  glProgramStringARB: PFNGLPROGRAMSTRINGARBPROC; // @addr $902348
  glBindProgramARB: PFNGLBINDPROGRAMARBPROC; // @addr $90234C
  glDeleteProgramsARB: PFNGLDELETEPROGRAMSARBPROC; // @addr $902350
  glGenProgramsARB: PFNGLGENPROGRAMSARBPROC; // @addr $902354
  glProgramEnvParameter4dARB: PFNGLPROGRAMENVPARAMETER4DARBPROC; // @addr $902358
  glProgramEnvParameter4dvARB: PFNGLPROGRAMENVPARAMETER4DVARBPROC; // @addr $90235C
  glProgramEnvParameter4fARB: PFNGLPROGRAMENVPARAMETER4FARBPROC; // @addr $902360
  glProgramEnvParameter4fvARB: PFNGLPROGRAMENVPARAMETER4FVARBPROC; // @addr $902364
  glProgramLocalParameter4dARB: PFNGLPROGRAMLOCALPARAMETER4DARBPROC; // @addr $902368
  glProgramLocalParameter4dvARB: PFNGLPROGRAMLOCALPARAMETER4DVARBPROC; // @addr $90236C
  glProgramLocalParameter4fARB: PFNGLPROGRAMLOCALPARAMETER4FARBPROC; // @addr $902370
  glProgramLocalParameter4fvARB: PFNGLPROGRAMLOCALPARAMETER4FVARBPROC; // @addr $902374
  glGetProgramEnvParameterdvARB: PFNGLGETPROGRAMENVPARAMETERDVARBPROC; // @addr $902378
  glGetProgramEnvParameterfvARB: PFNGLGETPROGRAMENVPARAMETERFVARBPROC; // @addr $90237C
  glGetProgramLocalParameterdvARB: PFNGLGETPROGRAMLOCALPARAMETERDVARBPROC; // @addr $902380
  glGetProgramLocalParameterfvARB: PFNGLGETPROGRAMLOCALPARAMETERFVARBPROC; // @addr $902384
  glGetProgramivARB: PFNGLGETPROGRAMIVARBPROC; // @addr $902388
  glGetProgramStringARB: PFNGLGETPROGRAMSTRINGARBPROC; // @addr $90238C
  glGetVertexAttribdvARB: PFNGLGETVERTEXATTRIBDVARBPROC; // @addr $902390
  glGetVertexAttribfvARB: PFNGLGETVERTEXATTRIBFVARBPROC; // @addr $902394
  glGetVertexAttribivARB: PFNGLGETVERTEXATTRIBIVARBPROC; // @addr $902398
  glGetVertexAttribPointervARB: PFNGLGETVERTEXATTRIBPOINTERVARBPROC; // @addr $90239C
  glIsProgramARB: PFNGLISPROGRAMARBPROC; // @addr $9023A0
  glBindBufferARB: PFNGLBINDBUFFERARBPROC; // @addr $9023A4
  glDeleteBuffersARB: PFNGLDELETEBUFFERSARBPROC; // @addr $9023A8
  glGenBuffersARB: PFNGLGENBUFFERSARBPROC; // @addr $9023AC
  glIsBufferARB: PFNGLISBUFFERARBPROC; // @addr $9023B0
  glBufferDataARB: PFNGLBUFFERDATAARBPROC; // @addr $9023B4
  glBufferSubDataARB: PFNGLBUFFERSUBDATAARBPROC; // @addr $9023B8
  glGetBufferSubDataARB: PFNGLGETBUFFERSUBDATAARBPROC; // @addr $9023BC
  glMapBufferARB: PFNGLMAPBUFFERARBPROC; // @addr $9023C0
  glUnmapBufferARB: PFNGLUNMAPBUFFERARBPROC; // @addr $9023C4
  glGetBufferParameterivARB: PFNGLGETBUFFERPARAMETERIVARBPROC; // @addr $9023C8
  glGetBufferPointervARB: PFNGLGETBUFFERPOINTERVARBPROC; // @addr $9023CC
  glGenQueriesARB: PFNGLGENQUERIESARBPROC; // @addr $9023D0 @indirect $8FBED8
  glDeleteQueriesARB: PFNGLDELETEQUERIESARBPROC; // @addr $9023D4 @indirect $8FC21C
  glIsQueryARB: PFNGLISQUERYARBPROC; // @addr $9023D8
  glBeginQueryARB: PFNGLBEGINQUERYARBPROC; // @addr $9023DC @indirect $8FBE98
  glEndQueryARB: PFNGLENDQUERYARBPROC; // @addr $9023E0 @indirect $8FBBF8
  glGetQueryivARB: PFNGLGETQUERYIVARBPROC; // @addr $9023E4
  glGetQueryObjectivARB: PFNGLGETQUERYOBJECTIVARBPROC; // @addr $9023E8
  glGetQueryObjectuivARB: PFNGLGETQUERYOBJECTUIVARBPROC; // @addr $9023EC @indirect $8FC95C
  glDeleteObjectARB: PFNGLDELETEOBJECTARBPROC; // @addr $9023F0
  glGetHandleARB: PFNGLGETHANDLEARBPROC; // @addr $9023F4
  glDetachObjectARB: PFNGLDETACHOBJECTARBPROC; // @addr $9023F8
  glCreateShaderObjectARB: PFNGLCREATESHADEROBJECTARBPROC; // @addr $9023FC
  glShaderSourceARB: PFNGLSHADERSOURCEARBPROC; // @addr $902400
  glCompileShaderARB: PFNGLCOMPILESHADERARBPROC; // @addr $902404
  glCreateProgramObjectARB: PFNGLCREATEPROGRAMOBJECTARBPROC; // @addr $902408
  glAttachObjectARB: PFNGLATTACHOBJECTARBPROC; // @addr $90240C
  glLinkProgramARB: PFNGLLINKPROGRAMARBPROC; // @addr $902410
  glUseProgramObjectARB: PFNGLUSEPROGRAMOBJECTARBPROC; // @addr $902414
  glValidateProgramARB: PFNGLVALIDATEPROGRAMARBPROC; // @addr $902418
  glUniform1fARB: PFNGLUNIFORM1FARBPROC; // @addr $90241C
  glUniform2fARB: PFNGLUNIFORM2FARBPROC; // @addr $902420
  glUniform3fARB: PFNGLUNIFORM3FARBPROC; // @addr $902424
  glUniform4fARB: PFNGLUNIFORM4FARBPROC; // @addr $902428
  glUniform1iARB: PFNGLUNIFORM1IARBPROC; // @addr $90242C
  glUniform2iARB: PFNGLUNIFORM2IARBPROC; // @addr $902430
  glUniform3iARB: PFNGLUNIFORM3IARBPROC; // @addr $902434
  glUniform4iARB: PFNGLUNIFORM4IARBPROC; // @addr $902438
  glUniform1fvARB: PFNGLUNIFORM1FVARBPROC; // @addr $90243C
  glUniform2fvARB: PFNGLUNIFORM2FVARBPROC; // @addr $902440
  glUniform3fvARB: PFNGLUNIFORM3FVARBPROC; // @addr $902444
  glUniform4fvARB: PFNGLUNIFORM4FVARBPROC; // @addr $902448
  glUniform1ivARB: PFNGLUNIFORM1IVARBPROC; // @addr $90244C
  glUniform2ivARB: PFNGLUNIFORM2IVARBPROC; // @addr $902450
  glUniform3ivARB: PFNGLUNIFORM3IVARBPROC; // @addr $902454
  glUniform4ivARB: PFNGLUNIFORM4IVARBPROC; // @addr $902458
  glUniformMatrix2fvARB: PFNGLUNIFORMMATRIX2FVARBPROC; // @addr $90245C
  glUniformMatrix3fvARB: PFNGLUNIFORMMATRIX3FVARBPROC; // @addr $902460
  glUniformMatrix4fvARB: PFNGLUNIFORMMATRIX4FVARBPROC; // @addr $902464
  glGetObjectParameterfvARB: PFNGLGETOBJECTPARAMETERFVARBPROC; // @addr $902468
  glGetObjectParameterivARB: PFNGLGETOBJECTPARAMETERIVARBPROC; // @addr $90246C
  glGetInfoLogARB: PFNGLGETINFOLOGARBPROC; // @addr $902470
  glGetAttachedObjectsARB: PFNGLGETATTACHEDOBJECTSARBPROC; // @addr $902474
  glGetUniformLocationARB: PFNGLGETUNIFORMLOCATIONARBPROC; // @addr $902478
  glGetActiveUniformARB: PFNGLGETACTIVEUNIFORMARBPROC; // @addr $90247C
  glGetUniformfvARB: PFNGLGETUNIFORMFVARBPROC; // @addr $902480
  glGetUniformivARB: PFNGLGETUNIFORMIVARBPROC; // @addr $902484
  glGetShaderSourceARB: PFNGLGETSHADERSOURCEARBPROC; // @addr $902488
  glBindAttribLocationARB: PFNGLBINDATTRIBLOCATIONARBPROC; // @addr $90248C
  glGetActiveAttribARB: PFNGLGETACTIVEATTRIBARBPROC; // @addr $902490
  glGetAttribLocationARB: PFNGLGETATTRIBLOCATIONARBPROC; // @addr $902494
  glDrawBuffersARB: PFNGLDRAWBUFFERSARBPROC; // @addr $902498
  glClampColorARB: PFNGLCLAMPCOLORARBPROC; // @addr $90249C
  glDrawArraysInstancedARB: PFNGLDRAWARRAYSINSTANCEDARBPROC; // @addr $9024A0
  glDrawElementsInstancedARB: PFNGLDRAWELEMENTSINSTANCEDARBPROC; // @addr $9024A4
  glIsRenderbuffer: PFNGLISRENDERBUFFERPROC; // @addr $9024A8
  glBindRenderbuffer: PFNGLBINDRENDERBUFFERPROC; // @addr $9024AC
  glDeleteRenderbuffers: PFNGLDELETERENDERBUFFERSPROC; // @addr $9024B0
  glGenRenderbuffers: PFNGLGENRENDERBUFFERSPROC; // @addr $9024B4
  glRenderbufferStorage: PFNGLRENDERBUFFERSTORAGEPROC; // @addr $9024B8
  glRenderbufferStorageMultisample: PFNGLRENDERBUFFERSTORAGEMULTISAMPLEPROC; // @addr $9024BC
  glGetRenderbufferParameteriv: PFNGLGETRENDERBUFFERPARAMETERIVPROC; // @addr $9024C0
  glIsFramebuffer: PFNGLISFRAMEBUFFERPROC; // @addr $9024C4
  glBindFramebuffer: PFNGLBINDFRAMEBUFFERPROC; // @addr $9024C8
  glDeleteFramebuffers: PFNGLDELETEFRAMEBUFFERSPROC; // @addr $9024CC
  glGenFramebuffers: PFNGLGENFRAMEBUFFERSPROC; // @addr $9024D0
  glCheckFramebufferStatus: PFNGLCHECKFRAMEBUFFERSTATUSPROC; // @addr $9024D4
  glFramebufferTexture1D: PFNGLFRAMEBUFFERTEXTURE1DPROC; // @addr $9024D8
  glFramebufferTexture2D: PFNGLFRAMEBUFFERTEXTURE2DPROC; // @addr $9024DC
  glFramebufferTexture3D: PFNGLFRAMEBUFFERTEXTURE3DPROC; // @addr $9024E0
  glFramebufferTextureLayer: PFNGLFRAMEBUFFERTEXTURELAYERPROC; // @addr $9024E4
  glFramebufferRenderbuffer: PFNGLFRAMEBUFFERRENDERBUFFERPROC; // @addr $9024E8
  glGetFramebufferAttachmentParameteriv: PFNGLGETFRAMEBUFFERATTACHMENTPARAMETERIVPROC; // @addr $9024EC
  glBlitFramebuffer: PFNGLBLITFRAMEBUFFERPROC; // @addr $9024F0
  glGenerateMipmap: PFNGLGENERATEMIPMAPPROC; // @addr $9024F4
  glProgramParameteriARB: PFNGLPROGRAMPARAMETERIARBPROC; // @addr $9024F8
  glFramebufferTextureARB: PFNGLFRAMEBUFFERTEXTUREARBPROC; // @addr $9024FC
  glFramebufferTextureLayerARB: PFNGLFRAMEBUFFERTEXTURELAYERARBPROC; // @addr $902500
  glFramebufferTextureFaceARB: PFNGLFRAMEBUFFERTEXTUREFACEARBPROC; // @addr $902504
  glVertexAttribDivisorARB: PFNGLVERTEXATTRIBDIVISORARBPROC; // @addr $902508
  glMapBufferRange: PFNGLMAPBUFFERRANGEPROC; // @addr $90250C
  glFlushMappedBufferRange: PFNGLFLUSHMAPPEDBUFFERRANGEPROC; // @addr $902510
  glTexBufferARB: PFNGLTEXBUFFERARBPROC; // @addr $902514
  glBindVertexArray: PFNGLBINDVERTEXARRAYPROC; // @addr $902518
  glDeleteVertexArrays: PFNGLDELETEVERTEXARRAYSPROC; // @addr $90251C
  glGenVertexArrays: PFNGLGENVERTEXARRAYSPROC; // @addr $902520
  glIsVertexArray: PFNGLISVERTEXARRAYPROC; // @addr $902524
  glGetUniformIndices: PFNGLGETUNIFORMINDICESPROC; // @addr $902528
  glGetActiveUniformsiv: PFNGLGETACTIVEUNIFORMSIVPROC; // @addr $90252C
  glGetActiveUniformName: PFNGLGETACTIVEUNIFORMNAMEPROC; // @addr $902530
  glGetUniformBlockIndex: PFNGLGETUNIFORMBLOCKINDEXPROC; // @addr $902534
  glGetActiveUniformBlockiv: PFNGLGETACTIVEUNIFORMBLOCKIVPROC; // @addr $902538
  glGetActiveUniformBlockName: PFNGLGETACTIVEUNIFORMBLOCKNAMEPROC; // @addr $90253C
  glUniformBlockBinding: PFNGLUNIFORMBLOCKBINDINGPROC; // @addr $902540
  glCopyBufferSubData: PFNGLCOPYBUFFERSUBDATAPROC; // @addr $902544
  glDrawElementsBaseVertex: PFNGLDRAWELEMENTSBASEVERTEXPROC; // @addr $902548
  glDrawRangeElementsBaseVertex: PFNGLDRAWRANGEELEMENTSBASEVERTEXPROC; // @addr $90254C
  glDrawElementsInstancedBaseVertex: PFNGLDRAWELEMENTSINSTANCEDBASEVERTEXPROC; // @addr $902550
  glMultiDrawElementsBaseVertex: PFNGLMULTIDRAWELEMENTSBASEVERTEXPROC; // @addr $902554
  glProvokingVertex: PFNGLPROVOKINGVERTEXPROC; // @addr $902558
  glFenceSync: PFNGLFENCESYNCPROC; // @addr $90255C
  glIsSync: PFNGLISSYNCPROC; // @addr $902560
  glDeleteSync: PFNGLDELETESYNCPROC; // @addr $902564
  glClientWaitSync: PFNGLCLIENTWAITSYNCPROC; // @addr $902568
  glWaitSync: PFNGLWAITSYNCPROC; // @addr $90256C
  glGetInteger64v: PFNGLGETINTEGER64VPROC; // @addr $902570
  glGetSynciv: PFNGLGETSYNCIVPROC; // @addr $902574
  glTexImage2DMultisample: PFNGLTEXIMAGE2DMULTISAMPLEPROC; // @addr $902578
  glTexImage3DMultisample: PFNGLTEXIMAGE3DMULTISAMPLEPROC; // @addr $90257C
  glGetMultisamplefv: PFNGLGETMULTISAMPLEFVPROC; // @addr $902580
  glSampleMaski: PFNGLSAMPLEMASKIPROC; // @addr $902584
  glBlendEquationiARB: PFNGLBLENDEQUATIONIARBPROC; // @addr $902588
  glBlendEquationSeparateiARB: PFNGLBLENDEQUATIONSEPARATEIARBPROC; // @addr $90258C
  glBlendFunciARB: PFNGLBLENDFUNCIARBPROC; // @addr $902590
  glBlendFuncSeparateiARB: PFNGLBLENDFUNCSEPARATEIARBPROC; // @addr $902594
  glMinSampleShadingARB: PFNGLMINSAMPLESHADINGARBPROC; // @addr $902598
  glBindFragDataLocationIndexed: PFNGLBINDFRAGDATALOCATIONINDEXEDPROC; // @addr $90259C
  glGetFragDataIndex: PFNGLGETFRAGDATAINDEXPROC; // @addr $9025A0
  glGenSamplers: PFNGLGENSAMPLERSPROC; // @addr $9025A4
  glDeleteSamplers: PFNGLDELETESAMPLERSPROC; // @addr $9025A8
  glIsSampler: PFNGLISSAMPLERPROC; // @addr $9025AC
  glBindSampler: PFNGLBINDSAMPLERPROC; // @addr $9025B0
  glSamplerParameteri: PFNGLSAMPLERPARAMETERIPROC; // @addr $9025B4
  glSamplerParameteriv: PFNGLSAMPLERPARAMETERIVPROC; // @addr $9025B8
  glSamplerParameterf: PFNGLSAMPLERPARAMETERFPROC; // @addr $9025BC
  glSamplerParameterfv: PFNGLSAMPLERPARAMETERFVPROC; // @addr $9025C0
  glSamplerParameterIiv: PFNGLSAMPLERPARAMETERIIVPROC; // @addr $9025C4
  glSamplerParameterIuiv: PFNGLSAMPLERPARAMETERIUIVPROC; // @addr $9025C8
  glGetSamplerParameteriv: PFNGLGETSAMPLERPARAMETERIVPROC; // @addr $9025CC
  glGetSamplerParameterIiv: PFNGLGETSAMPLERPARAMETERIIVPROC; // @addr $9025D0
  glGetSamplerParameterfv: PFNGLGETSAMPLERPARAMETERFVPROC; // @addr $9025D4
  glGetSamplerParameterIfv: PFNGLGETSAMPLERPARAMETERIFVPROC; // @addr $9025D8
  glQueryCounter: PFNGLQUERYCOUNTERPROC; // @addr $9025DC
  glGetQueryObjecti64v: PFNGLGETQUERYOBJECTI64VPROC; // @addr $9025E0
  glGetQueryObjectui64v: PFNGLGETQUERYOBJECTUI64VPROC; // @addr $9025E4
  glVertexP2ui: PFNGLVERTEXP2UIPROC; // @addr $9025E8
  glVertexP2uiv: PFNGLVERTEXP2UIVPROC; // @addr $9025EC
  glVertexP3ui: PFNGLVERTEXP3UIPROC; // @addr $9025F0
  glVertexP3uiv: PFNGLVERTEXP3UIVPROC; // @addr $9025F4
  glVertexP4ui: PFNGLVERTEXP4UIPROC; // @addr $9025F8
  glVertexP4uiv: PFNGLVERTEXP4UIVPROC; // @addr $9025FC
  glTexCoordP1ui: PFNGLTEXCOORDP1UIPROC; // @addr $902600
  glTexCoordP1uiv: PFNGLTEXCOORDP1UIVPROC; // @addr $902604
  glTexCoordP2ui: PFNGLTEXCOORDP2UIPROC; // @addr $902608
  glTexCoordP2uiv: PFNGLTEXCOORDP2UIVPROC; // @addr $90260C
  glTexCoordP3ui: PFNGLTEXCOORDP3UIPROC; // @addr $902610
  glTexCoordP3uiv: PFNGLTEXCOORDP3UIVPROC; // @addr $902614
  glTexCoordP4ui: PFNGLTEXCOORDP4UIPROC; // @addr $902618
  glTexCoordP4uiv: PFNGLTEXCOORDP4UIVPROC; // @addr $90261C
  glMultiTexCoordP1ui: PFNGLMULTITEXCOORDP1UIPROC; // @addr $902620
  glMultiTexCoordP1uiv: PFNGLMULTITEXCOORDP1UIVPROC; // @addr $902624
  glMultiTexCoordP2ui: PFNGLMULTITEXCOORDP2UIPROC; // @addr $902628
  glMultiTexCoordP2uiv: PFNGLMULTITEXCOORDP2UIVPROC; // @addr $90262C
  glMultiTexCoordP3ui: PFNGLMULTITEXCOORDP3UIPROC; // @addr $902630
  glMultiTexCoordP3uiv: PFNGLMULTITEXCOORDP3UIVPROC; // @addr $902634
  glMultiTexCoordP4ui: PFNGLMULTITEXCOORDP4UIPROC; // @addr $902638
  glMultiTexCoordP4uiv: PFNGLMULTITEXCOORDP4UIVPROC; // @addr $90263C
  glNormalP3ui: PFNGLNORMALP3UIPROC; // @addr $902640
  glNormalP3uiv: PFNGLNORMALP3UIVPROC; // @addr $902644
  glColorP3ui: PFNGLCOLORP3UIPROC; // @addr $902648
  glColorP3uiv: PFNGLCOLORP3UIVPROC; // @addr $90264C
  glColorP4ui: PFNGLCOLORP4UIPROC; // @addr $902650
  glColorP4uiv: PFNGLCOLORP4UIVPROC; // @addr $902654
  glSecondaryColorP3ui: PFNGLSECONDARYCOLORP3UIPROC; // @addr $902658
  glSecondaryColorP3uiv: PFNGLSECONDARYCOLORP3UIVPROC; // @addr $90265C
  glVertexAttribP1ui: PFNGLVERTEXATTRIBP1UIPROC; // @addr $902660
  glVertexAttribP1uiv: PFNGLVERTEXATTRIBP1UIVPROC; // @addr $902664
  glVertexAttribP2ui: PFNGLVERTEXATTRIBP2UIPROC; // @addr $902668
  glVertexAttribP2uiv: PFNGLVERTEXATTRIBP2UIVPROC; // @addr $90266C
  glVertexAttribP3ui: PFNGLVERTEXATTRIBP3UIPROC; // @addr $902670
  glVertexAttribP3uiv: PFNGLVERTEXATTRIBP3UIVPROC; // @addr $902674
  glVertexAttribP4ui: PFNGLVERTEXATTRIBP4UIPROC; // @addr $902678
  glVertexAttribP4uiv: PFNGLVERTEXATTRIBP4UIVPROC; // @addr $90267C
  glDrawArraysIndirect: PFNGLDRAWARRAYSINDIRECTPROC; // @addr $902680
  glDrawElementsIndirect: PFNGLDRAWELEMENTSINDIRECTPROC; // @addr $902684
  glUniform1d: PFNGLUNIFORM1DPROC; // @addr $902688
  glUniform2d: PFNGLUNIFORM2DPROC; // @addr $90268C
  glUniform3d: PFNGLUNIFORM3DPROC; // @addr $902690
  glUniform4d: PFNGLUNIFORM4DPROC; // @addr $902694
  glUniform1dv: PFNGLUNIFORM1DVPROC; // @addr $902698
  glUniform2dv: PFNGLUNIFORM2DVPROC; // @addr $90269C
  glUniform3dv: PFNGLUNIFORM3DVPROC; // @addr $9026A0
  glUniform4dv: PFNGLUNIFORM4DVPROC; // @addr $9026A4
  glUniformMatrix2dv: PFNGLUNIFORMMATRIX2DVPROC; // @addr $9026A8
  glUniformMatrix3dv: PFNGLUNIFORMMATRIX3DVPROC; // @addr $9026AC
  glUniformMatrix4dv: PFNGLUNIFORMMATRIX4DVPROC; // @addr $9026B0
  glUniformMatrix2x3dv: PFNGLUNIFORMMATRIX2X3DVPROC; // @addr $9026B4
  glUniformMatrix2x4dv: PFNGLUNIFORMMATRIX2X4DVPROC; // @addr $9026B8
  glUniformMatrix3x2dv: PFNGLUNIFORMMATRIX3X2DVPROC; // @addr $9026BC
  glUniformMatrix3x4dv: PFNGLUNIFORMMATRIX3X4DVPROC; // @addr $9026C0
  glUniformMatrix4x2dv: PFNGLUNIFORMMATRIX4X2DVPROC; // @addr $9026C4
  glUniformMatrix4x3dv: PFNGLUNIFORMMATRIX4X3DVPROC; // @addr $9026C8
  glGetUniformdv: PFNGLGETUNIFORMDVPROC; // @addr $9026CC
  glProgramUniform1dEXT: PFNGLPROGRAMUNIFORM1DEXTPROC; // @addr $9026D0
  glProgramUniform2dEXT: PFNGLPROGRAMUNIFORM2DEXTPROC; // @addr $9026D4
  glProgramUniform3dEXT: PFNGLPROGRAMUNIFORM3DEXTPROC; // @addr $9026D8
  glProgramUniform4dEXT: PFNGLPROGRAMUNIFORM4DEXTPROC; // @addr $9026DC
  glProgramUniform1dvEXT: PFNGLPROGRAMUNIFORM1DVEXTPROC; // @addr $9026E0
  glProgramUniform2dvEXT: PFNGLPROGRAMUNIFORM2DVEXTPROC; // @addr $9026E4
  glProgramUniform3dvEXT: PFNGLPROGRAMUNIFORM3DVEXTPROC; // @addr $9026E8
  glProgramUniform4dvEXT: PFNGLPROGRAMUNIFORM4DVEXTPROC; // @addr $9026EC
  glProgramUniformMatrix2dvEXT: PFNGLPROGRAMUNIFORMMATRIX2DVEXTPROC; // @addr $9026F0
  glProgramUniformMatrix3dvEXT: PFNGLPROGRAMUNIFORMMATRIX3DVEXTPROC; // @addr $9026F4
  glProgramUniformMatrix4dvEXT: PFNGLPROGRAMUNIFORMMATRIX4DVEXTPROC; // @addr $9026F8
  glProgramUniformMatrix2x3dvEXT: PFNGLPROGRAMUNIFORMMATRIX2X3DVEXTPROC; // @addr $9026FC
  glProgramUniformMatrix2x4dvEXT: PFNGLPROGRAMUNIFORMMATRIX2X4DVEXTPROC; // @addr $902700
  glProgramUniformMatrix3x2dvEXT: PFNGLPROGRAMUNIFORMMATRIX3X2DVEXTPROC; // @addr $902704
  glProgramUniformMatrix3x4dvEXT: PFNGLPROGRAMUNIFORMMATRIX3X4DVEXTPROC; // @addr $902708
  glProgramUniformMatrix4x2dvEXT: PFNGLPROGRAMUNIFORMMATRIX4X2DVEXTPROC; // @addr $90270C
  glProgramUniformMatrix4x3dvEXT: PFNGLPROGRAMUNIFORMMATRIX4X3DVEXTPROC; // @addr $902710
  glGetSubroutineUniformLocation: PFNGLGETSUBROUTINEUNIFORMLOCATIONPROC; // @addr $902714
  glGetSubroutineIndex: PFNGLGETSUBROUTINEINDEXPROC; // @addr $902718
  glGetActiveSubroutineUniformiv: PFNGLGETACTIVESUBROUTINEUNIFORMIVPROC; // @addr $90271C
  glGetActiveSubroutineUniformName: PFNGLGETACTIVESUBROUTINEUNIFORMNAMEPROC; // @addr $902720
  glGetActiveSubroutineName: PFNGLGETACTIVESUBROUTINENAMEPROC; // @addr $902724
  glUniformSubroutinesuiv: PFNGLUNIFORMSUBROUTINESUIVPROC; // @addr $902728
  glGetUniformSubroutineuiv: PFNGLGETUNIFORMSUBROUTINEUIVPROC; // @addr $90272C
  glGetProgramStageiv: PFNGLGETPROGRAMSTAGEIVPROC; // @addr $902730
  glPatchParameteri: PFNGLPATCHPARAMETERIPROC; // @addr $902734
  glPatchParameterfv: PFNGLPATCHPARAMETERFVPROC; // @addr $902738
  glBindTransformFeedback: PFNGLBINDTRANSFORMFEEDBACKPROC; // @addr $90273C
  glDeleteTransformFeedbacks: PFNGLDELETETRANSFORMFEEDBACKSPROC; // @addr $902740
  glGenTransformFeedbacks: PFNGLGENTRANSFORMFEEDBACKSPROC; // @addr $902744
  glIsTransformFeedback: PFNGLISTRANSFORMFEEDBACKPROC; // @addr $902748
  glPauseTransformFeedback: PFNGLPAUSETRANSFORMFEEDBACKPROC; // @addr $90274C
  glResumeTransformFeedback: PFNGLRESUMETRANSFORMFEEDBACKPROC; // @addr $902750
  glDrawTransformFeedback: PFNGLDRAWTRANSFORMFEEDBACKPROC; // @addr $902754
  glDrawTransformFeedbackStream: PFNGLDRAWTRANSFORMFEEDBACKSTREAMPROC; // @addr $902758
  glBeginQueryIndexed: PFNGLBEGINQUERYINDEXEDPROC; // @addr $90275C
  glEndQueryIndexed: PFNGLENDQUERYINDEXEDPROC; // @addr $902760
  glGetQueryIndexediv: PFNGLGETQUERYINDEXEDIVPROC; // @addr $902764
  glReleaseShaderCompiler: PFNGLRELEASESHADERCOMPILERPROC; // @addr $902768
  glShaderBinary: PFNGLSHADERBINARYPROC; // @addr $90276C
  glGetShaderPrecisionFormat: PFNGLGETSHADERPRECISIONFORMATPROC; // @addr $902770
  glDepthRangef: PFNGLDEPTHRANGEFPROC; // @addr $902774
  glClearDepthf: PFNGLCLEARDEPTHFPROC; // @addr $902778
  glGetProgramBinary: PFNGLGetProgramBinaryPROC; // @addr $90277C
  glProgramBinary: PFNGLProgramBinaryPROC; // @addr $902780
  glProgramParameteri: PFNGLProgramParameteriPROC; // @addr $902784
  glUseProgramStages: PFNGLUSEPROGRAMSTAGESPROC; // @addr $902788
  glActiveShaderProgram: PFNGLACTIVESHADERPROGRAMPROC; // @addr $90278C
  glCreateShaderProgramv: PFNGLCREATESHADERPROGRAMVPROC; // @addr $902790
  glBindProgramPipeline: PFNGLBINDPROGRAMPIPELINEPROC; // @addr $902794
  glDeleteProgramPipelines: PFNGLDELETEPROGRAMPIPELINESPROC; // @addr $902798
  glGenProgramPipelines: PFNGLGENPROGRAMPIPELINESPROC; // @addr $90279C
  glIsProgramPipeline: PFNGLISPROGRAMPIPELINEPROC; // @addr $9027A0
  glGetProgramPipelineiv: PFNGLGETPROGRAMPIPELINEIVPROC; // @addr $9027A4
  glProgramUniform1i: PFNGLPROGRAMUNIFORM1IPROC; // @addr $9027A8
  glProgramUniform1iv: PFNGLPROGRAMUNIFORM1IVPROC; // @addr $9027AC
  glProgramUniform1f: PFNGLPROGRAMUNIFORM1FPROC; // @addr $9027B0
  glProgramUniform1fv: PFNGLPROGRAMUNIFORM1FVPROC; // @addr $9027B4
  glProgramUniform1d: PFNGLPROGRAMUNIFORM1DPROC; // @addr $9027B8
  glProgramUniform1dv: PFNGLPROGRAMUNIFORM1DVPROC; // @addr $9027BC
  glProgramUniform1ui: PFNGLPROGRAMUNIFORM1UIPROC; // @addr $9027C0
  glProgramUniform1uiv: PFNGLPROGRAMUNIFORM1UIVPROC; // @addr $9027C4
  glProgramUniform2i: PFNGLPROGRAMUNIFORM2IPROC; // @addr $9027C8
  glProgramUniform2iv: PFNGLPROGRAMUNIFORM2IVPROC; // @addr $9027CC
  glProgramUniform2f: PFNGLPROGRAMUNIFORM2FPROC; // @addr $9027D0
  glProgramUniform2fv: PFNGLPROGRAMUNIFORM2FVPROC; // @addr $9027D4
  glProgramUniform2d: PFNGLPROGRAMUNIFORM2DPROC; // @addr $9027D8
  glProgramUniform2dv: PFNGLPROGRAMUNIFORM2DVPROC; // @addr $9027DC
  glProgramUniform2ui: PFNGLPROGRAMUNIFORM2UIPROC; // @addr $9027E0
  glProgramUniform2uiv: PFNGLPROGRAMUNIFORM2UIVPROC; // @addr $9027E4
  glProgramUniform3i: PFNGLPROGRAMUNIFORM3IPROC; // @addr $9027E8
  glProgramUniform3iv: PFNGLPROGRAMUNIFORM3IVPROC; // @addr $9027EC
  glProgramUniform3f: PFNGLPROGRAMUNIFORM3FPROC; // @addr $9027F0
  glProgramUniform3fv: PFNGLPROGRAMUNIFORM3FVPROC; // @addr $9027F4
  glProgramUniform3d: PFNGLPROGRAMUNIFORM3DPROC; // @addr $9027F8
  glProgramUniform3dv: PFNGLPROGRAMUNIFORM3DVPROC; // @addr $9027FC
  glProgramUniform3ui: PFNGLPROGRAMUNIFORM3UIPROC; // @addr $902800
  glProgramUniform3uiv: PFNGLPROGRAMUNIFORM3UIVPROC; // @addr $902804
  glProgramUniform4i: PFNGLPROGRAMUNIFORM4IPROC; // @addr $902808
  glProgramUniform4iv: PFNGLPROGRAMUNIFORM4IVPROC; // @addr $90280C
  glProgramUniform4f: PFNGLPROGRAMUNIFORM4FPROC; // @addr $902810
  glProgramUniform4fv: PFNGLPROGRAMUNIFORM4FVPROC; // @addr $902814
  glProgramUniform4d: PFNGLPROGRAMUNIFORM4DPROC; // @addr $902818
  glProgramUniform4dv: PFNGLPROGRAMUNIFORM4DVPROC; // @addr $90281C
  glProgramUniform4ui: PFNGLPROGRAMUNIFORM4UIPROC; // @addr $902820
  glProgramUniform4uiv: PFNGLPROGRAMUNIFORM4UIVPROC; // @addr $902824
  glProgramUniformMatrix2fv: PFNGLPROGRAMUNIFORMMATRIX2FVPROC; // @addr $902828
  glProgramUniformMatrix3fv: PFNGLPROGRAMUNIFORMMATRIX3FVPROC; // @addr $90282C
  glProgramUniformMatrix4fv: PFNGLPROGRAMUNIFORMMATRIX4FVPROC; // @addr $902830
  glProgramUniformMatrix2dv: PFNGLPROGRAMUNIFORMMATRIX2DVPROC; // @addr $902834
  glProgramUniformMatrix3dv: PFNGLPROGRAMUNIFORMMATRIX3DVPROC; // @addr $902838
  glProgramUniformMatrix4dv: PFNGLPROGRAMUNIFORMMATRIX4DVPROC; // @addr $90283C
  glProgramUniformMatrix2x3fv: PFNGLPROGRAMUNIFORMMATRIX2X3FVPROC; // @addr $902840
  glProgramUniformMatrix3x2fv: PFNGLPROGRAMUNIFORMMATRIX3X2FVPROC; // @addr $902844
  glProgramUniformMatrix2x4fv: PFNGLPROGRAMUNIFORMMATRIX2X4FVPROC; // @addr $902848
  glProgramUniformMatrix4x2fv: PFNGLPROGRAMUNIFORMMATRIX4X2FVPROC; // @addr $90284C
  glProgramUniformMatrix3x4fv: PFNGLPROGRAMUNIFORMMATRIX3X4FVPROC; // @addr $902850
  glProgramUniformMatrix4x3fv: PFNGLPROGRAMUNIFORMMATRIX4X3FVPROC; // @addr $902854
  glProgramUniformMatrix2x3dv: PFNGLPROGRAMUNIFORMMATRIX2X3DVPROC; // @addr $902858
  glProgramUniformMatrix3x2dv: PFNGLPROGRAMUNIFORMMATRIX3X2DVPROC; // @addr $90285C
  glProgramUniformMatrix2x4dv: PFNGLPROGRAMUNIFORMMATRIX2X4DVPROC; // @addr $902860
  glProgramUniformMatrix4x2dv: PFNGLPROGRAMUNIFORMMATRIX4X2DVPROC; // @addr $902864
  glProgramUniformMatrix3x4dv: PFNGLPROGRAMUNIFORMMATRIX3X4DVPROC; // @addr $902868
  glProgramUniformMatrix4x3dv: PFNGLPROGRAMUNIFORMMATRIX4X3DVPROC; // @addr $90286C
  glValidateProgramPipeline: PFNGLVALIDATEPROGRAMPIPELINEPROC; // @addr $902870
  glGetProgramPipelineInfoLog: PFNGLGETPROGRAMPIPELINEINFOLOGPROC; // @addr $902874
  glVertexAttribL1d: PFNGLVERTEXATTRIBL1DPROC; // @addr $902878
  glVertexAttribL2d: PFNGLVERTEXATTRIBL2DPROC; // @addr $90287C
  glVertexAttribL3d: PFNGLVERTEXATTRIBL3DPROC; // @addr $902880
  glVertexAttribL4d: PFNGLVERTEXATTRIBL4DPROC; // @addr $902884
  glVertexAttribL1dv: PFNGLVERTEXATTRIBL1DVPROC; // @addr $902888
  glVertexAttribL2dv: PFNGLVERTEXATTRIBL2DVPROC; // @addr $90288C
  glVertexAttribL3dv: PFNGLVERTEXATTRIBL3DVPROC; // @addr $902890
  glVertexAttribL4dv: PFNGLVERTEXATTRIBL4DVPROC; // @addr $902894
  glVertexAttribLPointer: PFNGLVERTEXATTRIBLPOINTERPROC; // @addr $902898
  glGetVertexAttribLdv: PFNGLGETVERTEXATTRIBLDVPROC; // @addr $90289C
  glVertexArrayVertexAttribLOffsetEXT: PFNGLVERTEXARRAYVERTEXATTRIBLOFFSETEXTPROC; // @addr $9028A0
  glViewportArrayv: PFNGLVIEWPORTARRAYVPROC; // @addr $9028A4
  glViewportIndexedf: PFNGLVIEWPORTINDEXEDFPROC; // @addr $9028A8
  glViewportIndexedfv: PFNGLVIEWPORTINDEXEDFVPROC; // @addr $9028AC
  glScissorArrayv: PFNGLSCISSORARRAYVPROC; // @addr $9028B0
  glScissorIndexed: PFNGLSCISSORINDEXEDPROC; // @addr $9028B4
  glScissorIndexedv: PFNGLSCISSORINDEXEDVPROC; // @addr $9028B8
  glDepthRangeArrayv: PFNGLDEPTHRANGEARRAYVPROC; // @addr $9028BC
  glDepthRangeIndexed: PFNGLDEPTHRANGEINDEXEDPROC; // @addr $9028C0
  glGetFloati_v: PFNGLGETFLOATI_VPROC; // @addr $9028C4
  glGetDoublei_v: PFNGLGETDOUBLEI_VPROC; // @addr $9028C8
  glDebugMessageControlARB: PFNGLDEBUGMESSAGECONTROLARBPROC; // @addr $9028CC
  glDebugMessageInsertARB: PFNGLDEBUGMESSAGEINSERTARBPROC; // @addr $9028D0
  glDebugMessageCallbackARB: PFNGLDEBUGMESSAGECALLBACKARBPROC; // @addr $9028D4
  glGetDebugMessageLogARB: PFNGLGETDEBUGMESSAGELOGARBPROC; // @addr $9028D8
  glGetGraphicsResetStatusARB: PFNGLGETGRAPHICSRESETSTATUSARBPROC; // @addr $9028DC
  glGetnMapdvARB: PFNGLGETNMAPDVARBPROC; // @addr $9028E0
  glGetnMapfvARB: PFNGLGETNMAPFVARBPROC; // @addr $9028E4
  glGetnMapivARB: PFNGLGETNMAPIVARBPROC; // @addr $9028E8
  glGetnPixelMapfvARB: PFNGLGETNPIXELMAPFVARBPROC; // @addr $9028EC
  glGetnPixelMapuivARB: PFNGLGETNPIXELMAPUIVARBPROC; // @addr $9028F0
  glGetnPixelMapusvARB: PFNGLGETNPIXELMAPUSVARBPROC; // @addr $9028F4
  glGetnPolygonStippleARB: PFNGLGETNPOLYGONSTIPPLEARBPROC; // @addr $9028F8
  glGetnColorTableARB: PFNGLGETNCOLORTABLEARBPROC; // @addr $9028FC
  glGetnConvolutionFilterARB: PFNGLGETNCONVOLUTIONFILTERARBPROC; // @addr $902900
  glGetnSeparableFilterARB: PFNGLGETNSEPARABLEFILTERARBPROC; // @addr $902904
  glGetnHistogramARB: PFNGLGETNHISTOGRAMARBPROC; // @addr $902908
  glGetnMinmaxARB: PFNGLGETNMINMAXARBPROC; // @addr $90290C
  glGetnTexImageARB: PFNGLGETNTEXIMAGEARBPROC; // @addr $902910
  glReadnPixelsARB: PFNGLREADNPIXELSARBPROC; // @addr $902914
  glGetnCompressedTexImageARB: PFNGLGETNCOMPRESSEDTEXIMAGEARBPROC; // @addr $902918
  glGetnUniformfvARB: PFNGLGETNUNIFORMFVARBPROC; // @addr $90291C
  glGetnUniformivARB: PFNGLGETNUNIFORMIVARBPROC; // @addr $902920
  glGetnUniformuivARB: PFNGLGETNUNIFORMUIVARBPROC; // @addr $902924
  glGetnUniformdvARB: PFNGLGETNUNIFORMDVARBPROC; // @addr $902928
  glArrayElementArrayEXT: PFNGLARRAYELEMENTARRAYEXTPROC; // @addr $90292C
  glAddSwapHintRectWIN: PFNGLADDSWAPHINTRECTWINPROC; // @addr $902930
  glBlendColorEXT: PFNGLBLENDCOLOREXTPROC; // @addr $902934
  glPolygonOffsetEXT: PFNGLPOLYGONOFFSETEXTPROC; // @addr $902938
  glTexImage3DEXT: PFNGLTEXIMAGE3DEXTPROC; // @addr $90293C
  glTexSubImage1dEXT: PFNGLTEXSUBIMAGE1DEXTPROC; // @addr $902940
  glTexSubImage2dEXT: PFNGLTEXSUBIMAGE2DEXTPROC; // @addr $902944
  glTexSubImage3dEXT: PFNGLTEXSUBIMAGE3DEXTPROC; // @addr $902948
  glCopyTexImage1DEXT: PFNGLCOPYTEXIMAGE1DEXTPROC; // @addr $90294C
  glCopyTexImage2DEXT: PFNGLCOPYTEXIMAGE2DEXTPROC; // @addr $902950
  glCopyTexSubImage1DEXT: PFNGLCOPYTEXSUBIMAGE1DEXTPROC; // @addr $902954
  glCopyTexSubImage2DEXT: PFNGLCOPYTEXSUBIMAGE2DEXTPROC; // @addr $902958
  glCopyTexSubImage3DEXT: PFNGLCOPYTEXSUBIMAGE3DEXTPROC; // @addr $90295C
  glGenTexturesEXT: PFNGLGENTEXTURESEXTPROC; // @addr $902960
  glDeleteTexturesEXT: PFNGLDELETETEXTURESEXTPROC; // @addr $902964
  glBindTextureEXT: PFNGLBINDTEXTUREEXTPROC; // @addr $902968
  glPrioritizeTexturesEXT: PFNGLPRIORITIZETEXTURESEXTPROC; // @addr $90296C
  glAreTexturesResidentEXT: PFNGLARETEXTURESRESIDENTEXTPROC; // @addr $902970
  glIsTextureEXT: PFNGLISTEXTUREEXTPROC; // @addr $902974
  glSampleMaskSGIS: PFNGLSAMPLEMASKSGISPROC; // @addr $902978
  glSamplePatternSGIS: PFNGLSAMPLEPATTERNSGISPROC; // @addr $90297C
  glBlendEquationEXT: PFNGLBLENDEQUATIONEXTPROC; // @addr $902980
  glColorTableEXT: PFNGLCOLORTABLEEXTPROC; // @addr $902984
  glColorSubTableEXT: PFNGLCOLORSUBTABLEEXTPROC; // @addr $902988
  glGetColorTableEXT: PFNGLGETCOLORTABLEEXTPROC; // @addr $90298C
  glGetColorTableParameterfvEXT: PFNGLGETCOLORTABLEPARAMETERFVEXTPROC; // @addr $902990
  glGetColorTableParameterivEXT: PFNGLGETCOLORTABLEPARAMETERIVEXTPROC; // @addr $902994
  glIndexMaterialEXT: PFNGLINDEXMATERIALEXTPROC; // @addr $902998
  glIndexFuncEXT: PFNGLINDEXFUNCEXTPROC; // @addr $90299C
  glLockArraysEXT: PFNGLLOCKARRAYSEXTPROC; // @addr $9029A0 @indirect $8FC854
  glUnlockArraysEXT: PFNGLUNLOCKARRAYSEXTPROC; // @addr $9029A4 @indirect $8FC240
  glDrawRangeElementsEXT: PFNGLDRAWRANGEELEMENTSEXTPROC; // @addr $9029A8
  glBeginSceneEXT: PFNGLBEGINSCENEEXTPROC; // @unbound
  glEndSceneEXT: PFNGLENDSCENEEXTPROC; // @unbound
  glSecondaryColor3bEXT: PFNGLSECONDARYCOLOR3BEXTPROC; // @addr $9029AC
  glSecondaryColor3bvEXT: PFNGLSECONDARYCOLOR3BVEXTPROC; // @addr $9029B0
  glSecondaryColor3dEXT: PFNGLSECONDARYCOLOR3DEXTPROC; // @addr $9029B4
  glSecondaryColor3dvEXT: PFNGLSECONDARYCOLOR3DVEXTPROC; // @addr $9029B8
  glSecondaryColor3fEXT: PFNGLSECONDARYCOLOR3FEXTPROC; // @addr $9029BC
  glSecondaryColor3fvEXT: PFNGLSECONDARYCOLOR3FVEXTPROC; // @addr $9029C0
  glSecondaryColor3iEXT: PFNGLSECONDARYCOLOR3IEXTPROC; // @addr $9029C4
  glSecondaryColor3ivEXT: PFNGLSECONDARYCOLOR3IVEXTPROC; // @addr $9029C8
  glSecondaryColor3sEXT: PFNGLSECONDARYCOLOR3SEXTPROC; // @addr $9029CC
  glSecondaryColor3svEXT: PFNGLSECONDARYCOLOR3SVEXTPROC; // @addr $9029D0
  glSecondaryColor3ubEXT: PFNGLSECONDARYCOLOR3UBEXTPROC; // @addr $9029D4
  glSecondaryColor3ubvEXT: PFNGLSECONDARYCOLOR3UBVEXTPROC; // @addr $9029D8
  glSecondaryColor3uiEXT: PFNGLSECONDARYCOLOR3UIEXTPROC; // @addr $9029DC
  glSecondaryColor3uivEXT: PFNGLSECONDARYCOLOR3UIVEXTPROC; // @addr $9029E0
  glSecondaryColor3usEXT: PFNGLSECONDARYCOLOR3USEXTPROC; // @addr $9029E4
  glSecondaryColor3usvEXT: PFNGLSECONDARYCOLOR3USVEXTPROC; // @addr $9029E8
  glSecondaryColorPointerEXT: PFNGLSECONDARYCOLORPOINTEREXTPROC; // @addr $9029EC
  glMultiDrawArraysEXT: PFNGLMULTIDRAWARRAYSEXTPROC; // @addr $9029F0
  glMultiDrawElementsEXT: PFNGLMULTIDRAWELEMENTSEXTPROC; // @addr $9029F4
  glFogCoordfEXT: PFNGLFOGCOORDFEXTPROC; // @addr $9029F8
  glFogCoordfvEXT: PFNGLFOGCOORDFVEXTPROC; // @addr $9029FC
  glFogCoorddEXT: PFNGLFOGCOORDDEXTPROC; // @addr $902A00
  glFogCoorddvEXT: PFNGLFOGCOORDDVEXTPROC; // @addr $902A04
  glFogCoordPointerEXT: PFNGLFOGCOORDPOINTEREXTPROC; // @addr $902A08
  glBlendFuncSeparateEXT: PFNGLBLENDFUNCSEPARATEEXTPROC; // @addr $902A0C
  glFlushVertexArrayRangeNV: PFNGLFLUSHVERTEXARRAYRANGENVPROC; // @addr $902A10
  glVertexArrayRangeNV: PFNGLVERTEXARRAYRANGENVPROC; // @addr $902A14
  wglAllocateMemoryNV: PFNWGLALLOCATEMEMORYNVPROC; // @addr $902A18
  wglFreeMemoryNV: PFNWGLFREEMEMORYNVPROC; // @addr $902A1C
  glCombinerParameterfvNV: PFNGLCOMBINERPARAMETERFVNVPROC; // @addr $902A20
  glCombinerParameterfNV: PFNGLCOMBINERPARAMETERFNVPROC; // @addr $902A24
  glCombinerParameterivNV: PFNGLCOMBINERPARAMETERIVNVPROC; // @addr $902A28
  glCombinerParameteriNV: PFNGLCOMBINERPARAMETERINVPROC; // @addr $902A2C
  glCombinerInputNV: PFNGLCOMBINERINPUTNVPROC; // @addr $902A30
  glCombinerOutputNV: PFNGLCOMBINEROUTPUTNVPROC; // @addr $902A34
  glFinalCombinerInputNV: PFNGLFINALCOMBINERINPUTNVPROC; // @addr $902A38
  glGetCombinerInputParameterfvNV: PFNGLGETCOMBINERINPUTPARAMETERFVNVPROC; // @addr $902A3C
  glGetCombinerInputParameterivNV: PFNGLGETCOMBINERINPUTPARAMETERIVNVPROC; // @addr $902A40
  glGetCombinerOutputParameterfvNV: PFNGLGETCOMBINEROUTPUTPARAMETERFVNVPROC; // @addr $902A44
  glGetCombinerOutputParameterivNV: PFNGLGETCOMBINEROUTPUTPARAMETERIVNVPROC; // @addr $902A48
  glGetFinalCombinerInputParameterfvNV: PFNGLGETFINALCOMBINERINPUTPARAMETERFVNVPROC; // @addr $902A4C
  glGetFinalCombinerInputParameterivNV: PFNGLGETFINALCOMBINERINPUTPARAMETERIVNVPROC; // @addr $902A50
  glResizeBuffersMESA: PFNGLRESIZEBUFFERSMESAPROC; // @addr $902A54
  glTbufferMask3DFX: PFNGLTBUFFERMASK3DFXPROC; // @addr $902A58
  glSampleMaskEXT: PFNGLSAMPLEMASKEXTPROC; // @addr $902A5C
  glSamplePatternEXT: PFNGLSAMPLEPATTERNEXTPROC; // @addr $902A60
  glTextureColorMaskSGIS: PFNGLTEXTURECOLORMASKSGISPROC; // @addr $902A64
  glGenFencesNV: PFNGLGENFENCESNVPROC; // @addr $902A68
  glDeleteFencesNV: PFNGLDELETEFENCESNVPROC; // @addr $902A6C
  glSetFenceNV: PFNGLSETFENCENVPROC; // @addr $902A70
  glTestFenceNV: PFNGLTESTFENCENVPROC; // @addr $902A74
  glFinishFenceNV: PFNGLFINISHFENCENVPROC; // @addr $902A78
  glIsFenceNV: PFNGLISFENCENVPROC; // @addr $902A7C
  glGetFenceivNV: PFNGLGETFENCEIVNVPROC; // @addr $902A80
  glRenderbufferStorageMultisampleCoverageNV: PFNGLRENDERBUFFERSTORAGEMULTISAMPLECOVERAGENVPROC; // @addr $902A84
  glAreProgramsResidentNV: PFNGLAREPROGRAMSRESIDENTNVPROC; // @addr $902A88
  glBindProgramNV: PFNGLBINDPROGRAMNVPROC; // @addr $902A8C
  glDeleteProgramsNV: PFNGLDELETEPROGRAMSNVPROC; // @addr $902A90
  glExecuteProgramNV: PFNGLEXECUTEPROGRAMNVPROC; // @addr $902A94
  glGenProgramsNV: PFNGLGENPROGRAMSNVPROC; // @addr $902A98
  glGetProgramParameterdvNV: PFNGLGETPROGRAMPARAMETERDVNVPROC; // @addr $902A9C
  glGetProgramParameterfvNV: PFNGLGETPROGRAMPARAMETERFVNVPROC; // @addr $902AA0
  glGetProgramivNV: PFNGLGETPROGRAMIVNVPROC; // @addr $902AA4
  glGetProgramStringNV: PFNGLGETPROGRAMSTRINGNVPROC; // @addr $902AA8
  glGetTrackMatrixivNV: PFNGLGETTRACKMATRIXIVNVPROC; // @addr $902AAC
  glGetVertexAttribdvNV: PFNGLGETVERTEXATTRIBDVNVPROC; // @addr $902AB0
  glGetVertexAttribfvNV: PFNGLGETVERTEXATTRIBFVNVPROC; // @addr $902AB4
  glGetVertexAttribivNV: PFNGLGETVERTEXATTRIBIVNVPROC; // @addr $902AB8
  glGetVertexAttribPointervNV: PFNGLGETVERTEXATTRIBPOINTERVNVPROC; // @addr $902ABC
  glIsProgramNV: PFNGLISPROGRAMNVPROC; // @addr $902AC0
  glLoadProgramNV: PFNGLLOADPROGRAMNVPROC; // @addr $902AC4
  glProgramParameter4dNV: PFNGLPROGRAMPARAMETER4DNVPROC; // @addr $902AC8
  glProgramParameter4dvNV: PFNGLPROGRAMPARAMETER4DVNVPROC; // @addr $902ACC
  glProgramParameter4fNV: PFNGLPROGRAMPARAMETER4FNVPROC; // @addr $902AD0
  glProgramParameter4fvNV: PFNGLPROGRAMPARAMETER4FVNVPROC; // @addr $902AD4
  glProgramParameters4dvNV: PFNGLPROGRAMPARAMETERS4DVNVPROC; // @addr $902AD8
  glProgramParameters4fvNV: PFNGLPROGRAMPARAMETERS4FVNVPROC; // @addr $902ADC
  glRequestResidentProgramsNV: PFNGLREQUESTRESIDENTPROGRAMSNVPROC; // @addr $902AE0
  glTrackMatrixNV: PFNGLTRACKMATRIXNVPROC; // @addr $902AE4
  glVertexAttribPointerNV: PFNGLVERTEXATTRIBPOINTERNVPROC; // @addr $902AE8
  glVertexAttrib1dNV: PFNGLVERTEXATTRIB1DNVPROC; // @addr $902AEC
  glVertexAttrib1dvNV: PFNGLVERTEXATTRIB1DVNVPROC; // @addr $902AF0
  glVertexAttrib1fNV: PFNGLVERTEXATTRIB1FNVPROC; // @addr $902AF4
  glVertexAttrib1fvNV: PFNGLVERTEXATTRIB1FVNVPROC; // @addr $902AF8
  glVertexAttrib1sNV: PFNGLVERTEXATTRIB1SNVPROC; // @addr $902AFC
  glVertexAttrib1svNV: PFNGLVERTEXATTRIB1SVNVPROC; // @addr $902B00
  glVertexAttrib2dNV: PFNGLVERTEXATTRIB2DNVPROC; // @addr $902B04
  glVertexAttrib2dvNV: PFNGLVERTEXATTRIB2DVNVPROC; // @addr $902B08
  glVertexAttrib2fNV: PFNGLVERTEXATTRIB2FNVPROC; // @addr $902B0C
  glVertexAttrib2fvNV: PFNGLVERTEXATTRIB2FVNVPROC; // @addr $902B10
  glVertexAttrib2sNV: PFNGLVERTEXATTRIB2SNVPROC; // @addr $902B14
  glVertexAttrib2svNV: PFNGLVERTEXATTRIB2SVNVPROC; // @addr $902B18
  glVertexAttrib3dNV: PFNGLVERTEXATTRIB3DNVPROC; // @addr $902B1C
  glVertexAttrib3dvNV: PFNGLVERTEXATTRIB3DVNVPROC; // @addr $902B20
  glVertexAttrib3fNV: PFNGLVERTEXATTRIB3FNVPROC; // @addr $902B24
  glVertexAttrib3fvNV: PFNGLVERTEXATTRIB3FVNVPROC; // @addr $902B28
  glVertexAttrib3sNV: PFNGLVERTEXATTRIB3SNVPROC; // @addr $902B2C
  glVertexAttrib3svNV: PFNGLVERTEXATTRIB3SVNVPROC; // @addr $902B30
  glVertexAttrib4dNV: PFNGLVERTEXATTRIB4DNVPROC; // @addr $902B34
  glVertexAttrib4dvNV: PFNGLVERTEXATTRIB4DVNVPROC; // @addr $902B38
  glVertexAttrib4fNV: PFNGLVERTEXATTRIB4FNVPROC; // @addr $902B3C
  glVertexAttrib4fvNV: PFNGLVERTEXATTRIB4FVNVPROC; // @addr $902B40
  glVertexAttrib4sNV: PFNGLVERTEXATTRIB4SNVPROC; // @addr $902B44
  glVertexAttrib4svNV: PFNGLVERTEXATTRIB4SVNVPROC; // @addr $902B48
  glVertexAttrib4ubvNV: PFNGLVERTEXATTRIB4UBVNVPROC; // @addr $902B4C
  glVertexAttribs1dvNV: PFNGLVERTEXATTRIBS1DVNVPROC; // @addr $902B50
  glVertexAttribs1fvNV: PFNGLVERTEXATTRIBS1FVNVPROC; // @addr $902B54
  glVertexAttribs1svNV: PFNGLVERTEXATTRIBS1SVNVPROC; // @addr $902B58
  glVertexAttribs2dvNV: PFNGLVERTEXATTRIBS2DVNVPROC; // @addr $902B5C
  glVertexAttribs2fvNV: PFNGLVERTEXATTRIBS2FVNVPROC; // @addr $902B60
  glVertexAttribs2svNV: PFNGLVERTEXATTRIBS2SVNVPROC; // @addr $902B64
  glVertexAttribs3dvNV: PFNGLVERTEXATTRIBS3DVNVPROC; // @addr $902B68
  glVertexAttribs3fvNV: PFNGLVERTEXATTRIBS3FVNVPROC; // @addr $902B6C
  glVertexAttribs3svNV: PFNGLVERTEXATTRIBS3SVNVPROC; // @addr $902B70
  glVertexAttribs4dvNV: PFNGLVERTEXATTRIBS4DVNVPROC; // @addr $902B74
  glVertexAttribs4fvNV: PFNGLVERTEXATTRIBS4FVNVPROC; // @addr $902B78
  glVertexAttribs4svNV: PFNGLVERTEXATTRIBS4SVNVPROC; // @addr $902B7C
  glVertexAttribs4ubvNV: PFNGLVERTEXATTRIBS4UBVNVPROC; // @addr $902B80
  glGenOcclusionQueriesNV: PFNGLGENOCCLUSIONQUERIESNVPROC; // @addr $902B84
  glDeleteOcclusionQueriesNV: PFNGLDELETEOCCLUSIONQUERIESNVPROC; // @addr $902B88
  glIsOcclusionQueryNV: PFNGLISOCCLUSIONQUERYNVPROC; // @addr $902B8C
  glBeginOcclusionQueryNV: PFNGLBEGINOCCLUSIONQUERYNVPROC; // @addr $902B90
  glEndOcclusionQueryNV: PFNGLENDOCCLUSIONQUERYNVPROC; // @addr $902B94
  glGetOcclusionQueryivNV: PFNGLGETOCCLUSIONQUERYIVNVPROC; // @addr $902B98
  glGetOcclusionQueryuivNV: PFNGLGETOCCLUSIONQUERYUIVNVPROC; // @addr $902B9C
  glPointParameteriNV: PFNGLPOINTPARAMETERINVPROC; // @addr $902BA0
  glPointParameterivNV: PFNGLPOINTPARAMETERIVNVPROC; // @addr $902BA4
  glActiveStencilFaceEXT: PFNGLACTIVESTENCILFACEEXTPROC; // @addr $902BA8
  glDrawBuffersATI: PFNGLDRAWBUFFERSATIPROC; // @addr $902BAC
  glPrimitiveRestartNV: PFNGLPRIMITIVERESTARTNVPROC; // @addr $902BB0
  glPrimitiveRestartIndexNV: PFNGLPRIMITIVERESTARTINDEXNVPROC; // @addr $902BB4
  glDepthBoundsEXT: PFNGLDEPTHBOUNDSEXTPROC; // @addr $902BB8
  glBlendEquationSeparateEXT: PFNGLBLENDEQUATIONSEPARATEEXTPROC; // @addr $902BBC
  glIsRenderbufferEXT: PFNGLISRENDERBUFFEREXTPROC; // @addr $902BC0
  glBindRenderbufferEXT: PFNGLBINDRENDERBUFFEREXTPROC; // @addr $902BC4
  glDeleteRenderbuffersEXT: PFNGLDELETERENDERBUFFERSEXTPROC; // @addr $902BC8
  glGenRenderbuffersEXT: PFNGLGENRENDERBUFFERSEXTPROC; // @addr $902BCC
  glRenderbufferStorageEXT: PFNGLRENDERBUFFERSTORAGEEXTPROC; // @addr $902BD0
  glGetRenderbufferParameterivEXT: PFNGLGETRENDERBUFFERPARAMETERIVEXTPROC; // @addr $902BD4
  glIsFramebufferEXT: PFNGLISFRAMEBUFFEREXTPROC; // @addr $902BD8
  glBindFramebufferEXT: PFNGLBINDFRAMEBUFFEREXTPROC; // @addr $902BDC
  glDeleteFramebuffersEXT: PFNGLDELETEFRAMEBUFFERSEXTPROC; // @addr $902BE0
  glGenFramebuffersEXT: PFNGLGENFRAMEBUFFERSEXTPROC; // @addr $902BE4
  glCheckFramebufferStatusEXT: PFNGLCHECKFRAMEBUFFERSTATUSEXTPROC; // @addr $902BE8 @indirect $8FBC04
  glFramebufferTexture1DEXT: PFNGLFRAMEBUFFERTEXTURE1DEXTPROC; // @addr $902BEC
  glFramebufferTexture2DEXT: PFNGLFRAMEBUFFERTEXTURE2DEXTPROC; // @addr $902BF0
  glFramebufferTexture3DEXT: PFNGLFRAMEBUFFERTEXTURE3DEXTPROC; // @addr $902BF4
  glFramebufferRenderbufferEXT: PFNGLFRAMEBUFFERRENDERBUFFEREXTPROC; // @addr $902BF8
  glGetFramebufferAttachmentParameterivEXT: PFNGLGETFRAMEBUFFERATTACHMENTPARAMETERIVEXTPROC; // @addr $902BFC
  glGenerateMipmapEXT: PFNGLGENERATEMIPMAPEXTPROC; // @addr $902C00 @indirect $8FBB90
  glStringMarkerGREMEDY: PFNGLSTRINGMARKERGREMEDYPROC; // @addr $902C04
  glStencilClearTagEXT: PFNGLSTENCILCLEARTAGEXTPROC; // @addr $902C08
  glBlitFramebufferEXT: PFNGLBLITFRAMEBUFFEREXTPROC; // @addr $902C0C
  glRenderbufferStorageMultisampleEXT: PFNGLRENDERBUFFERSTORAGEMULTISAMPLEEXTPROC; // @addr $902C10
  glGetQueryObjecti64vEXT: PFNGLGETQUERYOBJECTI64VEXTPROC; // @addr $902C14
  glGetQueryObjectui64vEXT: PFNGLGETQUERYOBJECTUI64VEXTPROC; // @addr $902C18
  glProgramEnvParameters4fvEXT: PFNGLPROGRAMENVPARAMETERS4FVEXTPROC; // @addr $902C1C
  glProgramLocalParameters4fvEXT: PFNGLPROGRAMLOCALPARAMETERS4FVEXTPROC; // @addr $902C20
  glProgramVertexLimitNV: PFNGLPROGRAMVERTEXLIMITNVPROC; // @addr $902C24
  glProgramParameteriEXT: PFNGLPROGRAMPARAMETERIEXTPROC; // @addr $902C28
  glFramebufferTextureEXT: PFNGLFRAMEBUFFERTEXTUREEXTPROC; // @addr $902C2C
  glFramebufferTextureLayerEXT: PFNGLFRAMEBUFFERTEXTURELAYEREXTPROC; // @addr $902C30
  glFramebufferTextureFaceEXT: PFNGLFRAMEBUFFERTEXTUREFACEEXTPROC; // @addr $902C34
  glVertexAttribI1iEXT: PFNGLVERTEXATTRIBI1IEXTPROC; // @addr $902C38
  glVertexAttribI2iEXT: PFNGLVERTEXATTRIBI2IEXTPROC; // @addr $902C3C
  glVertexAttribI3iEXT: PFNGLVERTEXATTRIBI3IEXTPROC; // @addr $902C40
  glVertexAttribI4iEXT: PFNGLVERTEXATTRIBI4IEXTPROC; // @addr $902C44
  glVertexAttribI1uiEXT: PFNGLVERTEXATTRIBI1UIEXTPROC; // @addr $902C48
  glVertexAttribI2uiEXT: PFNGLVERTEXATTRIBI2UIEXTPROC; // @addr $902C4C
  glVertexAttribI3uiEXT: PFNGLVERTEXATTRIBI3UIEXTPROC; // @addr $902C50
  glVertexAttribI4uiEXT: PFNGLVERTEXATTRIBI4UIEXTPROC; // @addr $902C54
  glVertexAttribI1ivEXT: PFNGLVERTEXATTRIBI1IVEXTPROC; // @addr $902C58
  glVertexAttribI2ivEXT: PFNGLVERTEXATTRIBI2IVEXTPROC; // @addr $902C5C
  glVertexAttribI3ivEXT: PFNGLVERTEXATTRIBI3IVEXTPROC; // @addr $902C60
  glVertexAttribI4ivEXT: PFNGLVERTEXATTRIBI4IVEXTPROC; // @addr $902C64
  glVertexAttribI1uivEXT: PFNGLVERTEXATTRIBI1UIVEXTPROC; // @addr $902C68
  glVertexAttribI2uivEXT: PFNGLVERTEXATTRIBI2UIVEXTPROC; // @addr $902C6C
  glVertexAttribI3uivEXT: PFNGLVERTEXATTRIBI3UIVEXTPROC; // @addr $902C70
  glVertexAttribI4uivEXT: PFNGLVERTEXATTRIBI4UIVEXTPROC; // @addr $902C74
  glVertexAttribI4bvEXT: PFNGLVERTEXATTRIBI4BVEXTPROC; // @addr $902C78
  glVertexAttribI4svEXT: PFNGLVERTEXATTRIBI4SVEXTPROC; // @addr $902C7C
  glVertexAttribI4ubvEXT: PFNGLVERTEXATTRIBI4UBVEXTPROC; // @addr $902C80
  glVertexAttribI4usvEXT: PFNGLVERTEXATTRIBI4USVEXTPROC; // @addr $902C84
  glVertexAttribIPointerEXT: PFNGLVERTEXATTRIBIPOINTEREXTPROC; // @addr $902C88
  glGetVertexAttribIivEXT: PFNGLGETVERTEXATTRIBIIVEXTPROC; // @addr $902C8C
  glGetVertexAttribIuivEXT: PFNGLGETVERTEXATTRIBIUIVEXTPROC; // @addr $902C90
  glUniform1uiEXT: PFNGLUNIFORM1UIEXTPROC; // @addr $902C94
  glUniform2uiEXT: PFNGLUNIFORM2UIEXTPROC; // @addr $902C98
  glUniform3uiEXT: PFNGLUNIFORM3UIEXTPROC; // @addr $902C9C
  glUniform4uiEXT: PFNGLUNIFORM4UIEXTPROC; // @addr $902CA0
  glUniform1uivEXT: PFNGLUNIFORM1UIVEXTPROC; // @addr $902CA4
  glUniform2uivEXT: PFNGLUNIFORM2UIVEXTPROC; // @addr $902CA8
  glUniform3uivEXT: PFNGLUNIFORM3UIVEXTPROC; // @addr $902CAC
  glUniform4uivEXT: PFNGLUNIFORM4UIVEXTPROC; // @addr $902CB0
  glGetUniformuivEXT: PFNGLGETUNIFORMUIVEXTPROC; // @addr $902CB4
  glBindFragDataLocationEXT: PFNGLBINDFRAGDATALOCATIONEXTPROC; // @addr $902CB8
  glGetFragDataLocationEXT: PFNGLGETFRAGDATALOCATIONEXTPROC; // @addr $902CBC
  glDrawArraysInstancedEXT: PFNGLDRAWARRAYSINSTANCEDEXTPROC; // @addr $902CC0
  glDrawElementsInstancedEXT: PFNGLDRAWELEMENTSINSTANCEDEXTPROC; // @addr $902CC4
  glTexBufferEXT: PFNGLTEXBUFFEREXTPROC; // @addr $902CC8
  glColorMaskIndexedEXT: PFNGLCOLORMASKINDEXEDEXTPROC; // @addr $902CCC
  glGetBooleanIndexedvEXT: PFNGLGETBOOLEANINDEXEDVEXTPROC; // @addr $902CD0
  glGetIntegerIndexedvEXT: PFNGLGETINTEGERINDEXEDVEXTPROC; // @addr $902CD4
  glEnableIndexedEXT: PFNGLENABLEINDEXEDEXTPROC; // @addr $902CD8
  glDisableIndexedEXT: PFNGLDISABLEINDEXEDEXTPROC; // @addr $902CDC
  glIsEnabledIndexedEXT: PFNGLISENABLEDINDEXEDEXTPROC; // @addr $902CE0
  glBindBufferRangeNV: PFNGLBINDBUFFERRANGENVPROC; // @addr $902CE4
  glBindBufferOffsetNV: PFNGLBINDBUFFEROFFSETNVPROC; // @addr $902CE8
  glBindBufferBaseNV: PFNGLBINDBUFFERBASENVPROC; // @addr $902CEC
  glTransformFeedbackAttribsNV: PFNGLTRANSFORMFEEDBACKATTRIBSNVPROC; // @addr $902CF0
  glTransformFeedbackVaryingsNV: PFNGLTRANSFORMFEEDBACKVARYINGSNVPROC; // @addr $902CF4
  glBeginTransformFeedbackNV: PFNGLBEGINTRANSFORMFEEDBACKNVPROC; // @addr $902CF8
  glEndTransformFeedbackNV: PFNGLENDTRANSFORMFEEDBACKNVPROC; // @addr $902CFC
  glGetVaryingLocationNV: PFNGLGETVARYINGLOCATIONNVPROC; // @addr $902D00
  glGetActiveVaryingNV: PFNGLGETACTIVEVARYINGNVPROC; // @addr $902D04
  glActiveVaryingNV: PFNGLACTIVEVARYINGNVPROC; // @addr $902D08
  glGetTransformFeedbackVaryingNV: PFNGLGETTRANSFORMFEEDBACKVARYINGNVPROC; // @addr $902D0C
  glUniformBufferEXT: PFNGLUNIFORMBUFFEREXTPROC; // @addr $902D10
  glGetUniformBufferSizeEXT: PFNGLGETUNIFORMBUFFERSIZEEXTPROC; // @addr $902D14
  glGetUniformOffsetEXT: PFNGLGETUNIFORMOFFSETEXTPROC; // @addr $902D18
  glClearColorIiEXT: PFNGLCLEARCOLORIIEXTPROC; // @addr $902D1C
  glClearColorIuiEXT: PFNGLCLEARCOLORIUIEXTPROC; // @addr $902D20
  glTexParameterIivEXT: PFNGLTEXPARAMETERIIVEXTPROC; // @addr $902D24
  glTexParameterIuivEXT: PFNGLTEXPARAMETERIUIVEXTPROC; // @addr $902D28
  glGetTexParameterIivEXT: PFNGLGETTEXPARAMETERIIVEXTPROC; // @addr $902D2C
  glGetTexParameterIuivEXT: PFNGLGETTEXPARAMETERIUIVEXTPROC; // @addr $902D30
  glFrameTerminatorGREMEDY: PFNGLFRAMETERMINATORGREMEDYPROC; // @addr $902D34
  glBeginConditionalRenderNV: PFNGLBEGINCONDITIONALRENDERNVPROC; // @addr $902D38
  glEndConditionalRenderNV: PFNGLENDCONDITIONALRENDERNVPROC; // @addr $902D3C
  glBindBufferRangeEXT: PFNGLBINDBUFFERRANGEEXTPROC; // @addr $902D40
  glBindBufferOffsetEXT: PFNGLBINDBUFFEROFFSETEXTPROC; // @addr $902D44
  glBindBufferBaseEXT: PFNGLBINDBUFFERBASEEXTPROC; // @addr $902D48
  glBeginTransformFeedbackEXT: PFNGLBEGINTRANSFORMFEEDBACKEXTPROC; // @addr $902D4C
  glEndTransformFeedbackEXT: PFNGLENDTRANSFORMFEEDBACKEXTPROC; // @addr $902D50
  glTransformFeedbackVaryingsEXT: PFNGLTRANSFORMFEEDBACKVARYINGSEXTPROC; // @addr $902D54
  glGetTransformFeedbackVaryingEXT: PFNGLGETTRANSFORMFEEDBACKVARYINGEXTPROC; // @addr $902D58
  glTessellationFactorAMD: PFNGLTESSELLATIONFACTORAMDPROC; // @addr $902D5C
  glTessellationModeAMD: PFNGLTESSELLATIONMODEAMDPROC; // @addr $902D60
  glCopyImageSubDataNV: PFNGLCOPYIMAGESUBDATANVPROC; // @addr $902D64
  glMakeBufferResidentNV: PFNGLMAKEBUFFERRESIDENTNVPROC; // @addr $902D68
  glMakeBufferNonResidentNV: PFNGLMAKEBUFFERNONRESIDENTNVPROC; // @addr $902D6C
  glIsBufferResidentNV: PFNGLISBUFFERRESIDENTNVPROC; // @addr $902D70
  glMakeNamedBufferResidentNV: PFNGLMAKENAMEDBUFFERRESIDENTNVPROC; // @addr $902D74
  glMakeNamedBufferNonResidentNV: PFNGLMAKENAMEDBUFFERNONRESIDENTNVPROC; // @addr $902D78
  glIsNamedBufferResidentNV: PFNGLISNAMEDBUFFERRESIDENTNVPROC; // @addr $902D7C
  glGetBufferParameterui64vNV: PFNGLGETBUFFERPARAMETERUI64VNVPROC; // @addr $902D80
  glGetNamedBufferParameterui64vNV: PFNGLGETNAMEDBUFFERPARAMETERUI64VNVPROC; // @addr $902D84
  glGetIntegerui64vNV: PFNGLGETINTEGERUI64VNVPROC; // @addr $902D88
  glUniformui64NV: PFNGLUNIFORMUI64NVPROC; // @addr $902D8C
  glUniformui64vNV: PFNGLUNIFORMUI64VNVPROC; // @addr $902D90
  glGetUniformui64vNV: PFNGLGETUNIFORMUI64VNVPROC; // @addr $902D94
  glProgramUniformui64NV: PFNGLPROGRAMUNIFORMUI64NVPROC; // @addr $902D98
  glProgramUniformui64vNV: PFNGLPROGRAMUNIFORMUI64VNVPROC; // @addr $902D9C
  glBufferAddressRangeNV: PFNGLBUFFERADDRESSRANGENVPROC; // @addr $902DA0
  glVertexFormatNV: PFNGLVERTEXFORMATNVPROC; // @addr $902DA4
  glNormalFormatNV: PFNGLNORMALFORMATNVPROC; // @addr $902DA8
  glColorFormatNV: PFNGLCOLORFORMATNVPROC; // @addr $902DAC
  glIndexFormatNV: PFNGLINDEXFORMATNVPROC; // @addr $902DB0
  glTexCoordFormatNV: PFNGLTEXCOORDFORMATNVPROC; // @addr $902DB4
  glEdgeFlagFormatNV: PFNGLEDGEFLAGFORMATNVPROC; // @addr $902DB8
  glSecondaryColorFormatNV: PFNGLSECONDARYCOLORFORMATNVPROC; // @addr $902DBC
  glFogCoordFormatNV: PFNGLFOGCOORDFORMATNVPROC; // @addr $902DC0
  glVertexAttribFormatNV: PFNGLVERTEXATTRIBFORMATNVPROC; // @addr $902DC4
  glVertexAttribIFormatNV: PFNGLVERTEXATTRIBIFORMATNVPROC; // @addr $902DC8
  glGetIntegerui64i_vNV: PFNGLGETINTEGERUI64I_VNVPROC; // @addr $902DCC

const
{$IFDEF LINUX}
  OpenGLLibName = 'libGL.so';
  GLULibName = 'libGLU.so';
{$ELSE}
  OpenGLLibName = 'opengl32.dll';
  GLULibName = 'GLU32.dll';
{$ENDIF}

procedure glBindTexture(Target, Texture: Cardinal); stdcall; external OpenGLLibName name 'glBindTexture'; // @addr $4AFB0C @ida "void __stdcall $name(GLenum target, GLuint texture);"
procedure glBlendFunc(Source, Destination: Cardinal); stdcall; external OpenGLLibName name 'glBlendFunc'; // @addr $4AFB14 @ida "void __stdcall $name(GLenum sfactor, GLenum dfactor);"
procedure glClear(Mask: Cardinal); stdcall; external OpenGLLibName name 'glClear'; // @addr $4AFB1C @ida "void __stdcall $name(GLbitfield mask);"
procedure glStencilFunc(Func: Cardinal; Ref: Integer; Mask: Cardinal); stdcall; external OpenGLLibName name 'glStencilFunc'; // @unbound
procedure glStencilOp(Fail, DepthFail, DepthPass: Cardinal); stdcall; external OpenGLLibName name 'glStencilOp'; // @unbound
procedure glClearStencil(Value: Integer); stdcall; external OpenGLLibName name 'glClearStencil'; // @unbound
procedure glClearColor(Red, Green, Blue, Alpha: Single); stdcall; external OpenGLLibName name 'glClearColor'; // @addr $4AFB24 @ida "void __stdcall $name(GLclampf red, GLclampf green, GLclampf blue, GLclampf alpha);"
procedure glClearDepth(Depth: Double); stdcall; external OpenGLLibName name 'glClearDepth'; // @addr $4AFB2C
procedure glColorMask(Red, Green, Blue, Alpha: ByteBool); stdcall; external OpenGLLibName name 'glColorMask'; // @addr $4AFB34 @ida "void __stdcall $name(GLboolean red, GLboolean green, GLboolean blue, GLboolean alpha);"
procedure glCopyTexImage2D(Target: Cardinal; Level: Integer; InternalFormat: Cardinal; X, Y, Width, Height, Border: Integer); stdcall; external OpenGLLibName name 'glCopyTexImage2D'; // @addr $4AFB3C
procedure glCopyTexSubImage2D(Target: Cardinal; Level, XOffset, YOffset, X, Y, Width, Height: Integer); stdcall; external OpenGLLibName name 'glCopyTexSubImage2D'; // @addr $4AFB44 @ida "void __stdcall $name(GLenum target, GLint level, GLint xoffset, GLint yoffset, GLint x, GLint y, GLsizei width, GLsizei height);"
procedure glCullFace(Mode: Cardinal); stdcall; external OpenGLLibName name 'glCullFace'; // @addr $4AFB4C @ida "void __stdcall $name(GLenum mode);"
procedure glDeleteTextures(Count: Integer; Textures: Pointer); stdcall; external OpenGLLibName name 'glDeleteTextures'; // @addr $4AFB54
procedure glDepthFunc(Func: Cardinal); stdcall; external OpenGLLibName name 'glDepthFunc'; // @addr $4AFB5C @ida "void __stdcall $name(GLenum func);"
procedure glDepthMask(Value: ByteBool); stdcall; external OpenGLLibName name 'glDepthMask'; // @addr $4AFB64 @ida "void __stdcall $name(GLboolean flag);"
procedure glDepthRange(ZNear, ZFar: Double); stdcall; external OpenGLLibName name 'glDepthRange'; // @unbound
procedure glDisable(State: Cardinal); stdcall; external OpenGLLibName name 'glDisable'; // @addr $4AFB6C @ida "void __stdcall $name(GLenum cap);"
procedure glDrawArrays(Mode: Cardinal; First, Count: Integer); stdcall; external OpenGLLibName name 'glDrawArrays'; // @addr $4AFB74 @ida "void __stdcall $name(GLenum mode, GLint first, GLsizei count);"
procedure glDrawBuffer(Buffer: Cardinal); stdcall; external OpenGLLibName name 'glDrawBuffer'; // @addr $4AFB7C
procedure glDrawElements(Mode: Cardinal; Count: Integer; IndexType: Cardinal; Indices: Pointer); stdcall; external OpenGLLibName name 'glDrawElements'; // @addr $4AFB84 @ida "void __stdcall $name(GLenum mode, GLsizei count, GLenum type, const void *indices);"
procedure glEnable(State: Cardinal); stdcall; external OpenGLLibName name 'glEnable'; // @addr $4AFB8C @ida "void __stdcall $name(GLenum cap);"
procedure glFinish; stdcall; external OpenGLLibName name 'glFinish'; // @addr $4AFB94
procedure glFrontFace(Mode: Cardinal); stdcall; external OpenGLLibName name 'glFrontFace'; // @addr $4AFB9C @ida "void __stdcall $name(GLenum mode);"
procedure glGenTextures(Count: Integer; Textures: Pointer); stdcall; external OpenGLLibName name 'glGenTextures'; // @addr $4AFBA4
procedure glGetBooleanv(Name: Cardinal; Value: Pointer); stdcall; external OpenGLLibName name 'glGetBooleanv'; // @addr $4AFBAC @ida "void __stdcall $name(GLenum pname, GLboolean *params);"
function glGetError: Cardinal; stdcall; external OpenGLLibName name 'glGetError'; // @addr $4AFBB4 @ida "GLenum __stdcall $name();"
procedure glGetDoublev(Name: Cardinal; Values: Pointer); stdcall; external OpenGLLibName name 'glGetDoublev'; // @unbound
procedure glFlush; stdcall; external OpenGLLibName name 'glFlush'; // @unbound
procedure glSelectBuffer(Size: Integer; Buffer: PGLuint); stdcall; external OpenGLLibName name 'glSelectBuffer'; // @unbound
function glRenderMode(Mode: Cardinal): Integer; stdcall; external OpenGLLibName name 'glRenderMode'; // @unbound
procedure glInitNames; stdcall; external OpenGLLibName name 'glInitNames'; // @unbound
procedure glPushName(Name: Cardinal); stdcall; external OpenGLLibName name 'glPushName'; // @unbound
procedure glMapGrid2f(UN: Integer; U1, U2: Single; VN: Integer; V1, V2: Single); stdcall; external OpenGLLibName name 'glMapGrid2f'; // @unbound
procedure glMap2f(Target: Cardinal; U1, U2: Single; UStride, UOrder: Integer; V1, V2: Single; VStride, VOrder: Integer; Points: PSingle); stdcall; external OpenGLLibName name 'glMap2f'; // @unbound
procedure glEvalMesh2(Mode: Cardinal; I1, I2, J1, J2: Integer); stdcall; external OpenGLLibName name 'glEvalMesh2'; // @unbound
procedure glGetFloatv(Name: Cardinal; Buffer: Pointer); stdcall; external OpenGLLibName name 'glGetFloatv'; // @addr $4AFBBC
procedure glGetIntegerv(Name: Cardinal; Values: Pointer); stdcall; external OpenGLLibName name 'glGetIntegerv'; // @addr $4AFBC4 @ida "void __stdcall $name(GLenum pname, GLint *params);"
function glGetString(Name: Cardinal): PChar; stdcall; external OpenGLLibName name 'glGetString'; // @addr $4AFBCC @ida "const GLubyte *__stdcall $name(GLenum name);"
procedure glGetTexParameteriv(Target, Name: Cardinal; var Value: Integer); stdcall; external OpenGLLibName name 'glGetTexParameteriv'; // @unbound
procedure glGetTexParameterfv(Target, Name: Cardinal; var Value: Single); stdcall; external OpenGLLibName name 'glGetTexParameterfv'; // @unbound
procedure glGetTexImage(Target: Cardinal; Level: Integer; Format, DataType: Cardinal; Pixels: Pointer); stdcall; external OpenGLLibName name 'glGetTexImage'; // @unbound
procedure glDrawPixels(Width, Height: Integer; Format, DataType: Cardinal; Pixels: Pointer); stdcall; external OpenGLLibName name 'glDrawPixels'; // @unbound
procedure glGetTexLevelParameteriv(Target: Cardinal; Level: Integer; Name: Cardinal; var Value: Integer); stdcall; external OpenGLLibName name 'glGetTexLevelParameteriv'; // @addr $4AFBD4
procedure glHint(Target, Mode: Cardinal); stdcall; external OpenGLLibName name 'glHint'; // @addr $4AFBDC @ida "void __stdcall $name(GLenum target, GLenum mode);"
function glIsEnabled(Cap: Cardinal): ByteBool; stdcall; external OpenGLLibName name 'glIsEnabled'; // @addr $4AFBE4 @ida "GLboolean __stdcall $name(GLenum cap);"
procedure glLineWidth(Width: Single); stdcall; external OpenGLLibName name 'glLineWidth'; // @addr $4AFBEC @ida "void __stdcall $name(GLfloat width);"
procedure glLogicOp(Mode: Cardinal); stdcall; external OpenGLLibName name 'glLogicOp'; // @addr $4AFBF4 @ida "void __stdcall $name(GLenum opcode);"
procedure glPixelStorei(Name: Cardinal; Value: Integer); stdcall; external OpenGLLibName name 'glPixelStorei'; // @addr $4AFBFC @ida "void __stdcall $name(GLenum pname, GLint param);"
procedure glPointSize(Size: Single); stdcall; external OpenGLLibName name 'glPointSize'; // @addr $4AFC04 @ida "void __stdcall $name(GLfloat size);"
procedure glPolygonMode(Face, Mode: Cardinal); stdcall; external OpenGLLibName name 'glPolygonMode'; // @addr $4AFC0C @ida "void __stdcall $name(GLenum face, GLenum mode);"
procedure glPolygonOffset(Factor, Units: Single); stdcall; external OpenGLLibName name 'glPolygonOffset'; // @addr $4AFC14 @ida "void __stdcall $name(GLfloat factor, GLfloat units);"
procedure glReadBuffer(Buffer: Cardinal); stdcall; external OpenGLLibName name 'glReadBuffer'; // @addr $4AFC1C
procedure glReadPixels(X, Y, Width, Height: Integer; Format, DataType: Cardinal; Pixels: Pointer); stdcall; external OpenGLLibName name 'glReadPixels'; // @addr $4AFC24 @ida "void __stdcall $name(GLint x, GLint y, GLsizei width, GLsizei height, GLenum format, GLenum type, void *pixels);"
procedure glScissor(X, Y, Width, Height: Integer); stdcall; external OpenGLLibName name 'glScissor'; // @addr $4AFC2C @ida "void __stdcall $name(GLint x, GLint y, GLsizei width, GLsizei height);"
procedure glTexImage2D(Target: Cardinal; Level, InternalFormat, Width, Height, Border: Integer; Format, DataType: Cardinal; Pixels: Pointer); stdcall; external OpenGLLibName name 'glTexImage2D'; // @addr $4AFC34 @ida "void __stdcall $name(unsigned int target, int level, int internalformat, int width, int height, int border, unsigned int format, unsigned int type, const void *pixels);"
procedure glTexParameterf(Target, Name: Cardinal; Value: Single); stdcall; external OpenGLLibName name 'glTexParameterf'; // @addr $4AFC3C @ida "void __stdcall $name(GLenum target, GLenum pname, GLfloat param);"
procedure glTexParameterfv(Target, Name: Cardinal; Values: Pointer); stdcall; external OpenGLLibName name 'glTexParameterfv'; // @addr $4AFC44 @ida "void __stdcall $name(GLenum target, GLenum pname, const GLfloat *params);"
procedure glTexParameteri(Target, Name: Cardinal; Value: Integer); stdcall; external OpenGLLibName name 'glTexParameteri'; // @addr $4AFC4C @ida "void __stdcall $name(GLenum target, GLenum pname, GLint param);"
procedure glTexSubImage2D(Target: Cardinal; Level, X, Y, Width, Height: Integer; Format, DataType: Cardinal; Pixels: Pointer); stdcall; external OpenGLLibName name 'glTexSubImage2D'; // @addr $4AFC54 @ida "void __stdcall $name(GLenum target, GLint level, GLint xoffset, GLint yoffset, GLsizei width, GLsizei height, GLenum format, GLenum type, const void *pixels);"
procedure glViewport(X, Y, Width, Height: Integer); stdcall; external OpenGLLibName name 'glViewport'; // @addr $4AFC5C @ida "void __stdcall $name(GLint x, GLint y, GLsizei width, GLsizei height);"
procedure glAlphaFunc(Func: Cardinal; Reference: Single); stdcall; external OpenGLLibName name 'glAlphaFunc'; // @addr $4AFC64 @ida "void __stdcall $name(GLenum func, GLclampf ref);"
procedure glBegin(Mode: Cardinal); stdcall; external OpenGLLibName name 'glBegin'; // @addr $4AFC6C @ida "void __stdcall $name(unsigned int mode);"
procedure glBitmap(Width, Height: Integer; OriginX, OriginY, MoveX, MoveY: Single; Pixels: Pointer); stdcall; external OpenGLLibName name 'glBitmap'; // @addr $4AFC74 @ida "void __stdcall $name(GLsizei width, GLsizei height, GLfloat xorig, GLfloat yorig, GLfloat xmove, GLfloat ymove, const GLubyte *bitmap);"
procedure glCallList(List: Cardinal); stdcall; external OpenGLLibName name 'glCallList'; // @addr $4AFC7C @ida "void __stdcall $name(unsigned int list);"
procedure glClipPlane(Plane: Cardinal; Equation: Pointer); stdcall; external OpenGLLibName name 'glClipPlane'; // @addr $4AFC84 @ida "void __stdcall $name(GLenum plane, const GLdouble *equation);"
procedure glColor3f(R, G, B: Single); stdcall; external OpenGLLibName name 'glColor3f'; // @addr $4AFC8C
procedure glColor3fv(Color: Pointer); stdcall; external OpenGLLibName name 'glColor3fv'; // @addr $4AFC94 @ida "void __stdcall $name(const GLfloat *v);"
procedure glColor4f(R, G, B, A: Single); stdcall; external OpenGLLibName name 'glColor4f'; // @addr $4AFC9C @ida "void __stdcall $name(GLfloat red, GLfloat green, GLfloat blue, GLfloat alpha);"
procedure glColor4fv(Values: Pointer); stdcall; external OpenGLLibName name 'glColor4fv'; // @addr $4AFCA4 @ida "void __stdcall $name(const GLfloat *v);"
procedure glColorMaterial(Face, Mode: Cardinal); stdcall; external OpenGLLibName name 'glColorMaterial'; // @addr $4AFCAC @ida "void __stdcall $name(GLenum face, GLenum mode);"
procedure glColorPointer(Size: Integer; DataType: Cardinal; Stride: Integer; Data: Pointer); stdcall; external OpenGLLibName name 'glColorPointer'; // @addr $4AFCB4 @ida "void __stdcall $name(GLint size, GLenum type, GLsizei stride, const void *pointer);"
procedure glDeleteLists(List: Cardinal; Count: Integer); stdcall; external OpenGLLibName name 'glDeleteLists'; // @addr $4AFCBC @ida "void __stdcall $name(GLuint list, GLsizei range);"
procedure glDisableClientState(State: Cardinal); stdcall; external OpenGLLibName name 'glDisableClientState'; // @addr $4AFCC4 @ida "void __stdcall $name(GLenum array);"
procedure glEnableClientState(State: Cardinal); stdcall; external OpenGLLibName name 'glEnableClientState'; // @addr $4AFCCC @ida "void __stdcall $name(GLenum array);"
procedure glEnd; stdcall; external OpenGLLibName name 'glEnd'; // @addr $4AFCD4
procedure glEndList; stdcall; external OpenGLLibName name 'glEndList'; // @addr $4AFCDC
procedure glEvalCoord1f(U: Single); stdcall; external OpenGLLibName name 'glEvalCoord1f'; // @addr $4AFCE4
procedure glFogf(Name: Cardinal; Value: Single); stdcall; external OpenGLLibName name 'glFogf'; // @addr $4AFCEC @ida "void __stdcall $name(GLenum pname, GLfloat param);"
procedure glFogfv(Name: Cardinal; Value: Pointer); stdcall; external OpenGLLibName name 'glFogfv'; // @addr $4AFCF4 @ida "void __stdcall $name(GLenum pname, const GLfloat *params);"
procedure glFogi(Name: Cardinal; Value: Integer); stdcall; external OpenGLLibName name 'glFogi'; // @addr $4AFCFC @ida "void __stdcall $name(GLenum pname, GLint param);"
procedure glFrustum(Left, Right, Bottom, Top, NearClip, FarClip: Double); stdcall; external OpenGLLibName name 'glFrustum'; // @addr $4AFD04 @ida "void __stdcall $name(GLdouble left, GLdouble right, GLdouble bottom, GLdouble top, GLdouble zNear, GLdouble zFar);"
function glGenLists(Count: Integer): Cardinal; stdcall; external OpenGLLibName name 'glGenLists'; // @addr $4AFD0C @ida "GLuint __stdcall $name(GLsizei range);"
procedure glGetClipPlane(Plane: Cardinal; Equation: Pointer); stdcall; external OpenGLLibName name 'glGetClipPlane'; // @addr $4AFD14 @ida "void __stdcall $name(GLenum plane, GLdouble *equation);"
procedure glInterleavedArrays(Format: Cardinal; Stride: Integer; Data: Pointer); stdcall; external OpenGLLibName name 'glInterleavedArrays'; // @addr $4AFD1C @ida "void __stdcall $name(GLenum format, GLsizei stride, const void *pointer);"
procedure glLightModelfv(Name: Cardinal; Value: Pointer); stdcall; external OpenGLLibName name 'glLightModelfv'; // @addr $4AFD24 @ida "void __stdcall $name(GLenum pname, const GLfloat *params);"
procedure glLightModeli(Name: Cardinal; Value: Integer); stdcall; external OpenGLLibName name 'glLightModeli'; // @addr $4AFD2C @ida "void __stdcall $name(GLenum pname, GLint param);"
procedure glLightf(Light, Name: Cardinal; Value: Single); stdcall; external OpenGLLibName name 'glLightf'; // @addr $4AFD34 @ida "void __stdcall $name(GLenum light, GLenum pname, GLfloat param);"
procedure glLightfv(Light, Name: Cardinal; Value: Pointer); stdcall; external OpenGLLibName name 'glLightfv'; // @addr $4AFD3C @ida "void __stdcall $name(GLenum light, GLenum pname, const GLfloat *params);"
procedure glLineStipple(Factor: Integer; Pattern: Word); stdcall; external OpenGLLibName name 'glLineStipple'; // @addr $4AFD44 @ida "void __stdcall $name(GLint factor, GLushort pattern);"
procedure glLoadIdentity; stdcall; external OpenGLLibName name 'glLoadIdentity'; // @addr $4AFD4C
procedure glLoadMatrixf(Matrix: Pointer); stdcall; external OpenGLLibName name 'glLoadMatrixf'; // @addr $4AFD54 @ida "void __stdcall $name(const GLfloat *m);"
procedure glMap1f(Target: Cardinal; StartValue, EndValue: Single; Stride, Order: Integer; Points: Pointer); stdcall; external OpenGLLibName name 'glMap1f'; // @addr $4AFD5C
procedure glMaterialfv(Face, Parameter: Cardinal; Value: Pointer); stdcall; external OpenGLLibName name 'glMaterialfv'; // @addr $4AFD64 @ida "void __stdcall $name(GLenum face, GLenum pname, const GLfloat *params);"
procedure glMateriali(Face, Parameter: Cardinal; Value: Integer); stdcall; external OpenGLLibName name 'glMateriali'; // @addr $4AFD6C @ida "void __stdcall $name(GLenum face, GLenum pname, GLint param);"
procedure glMatrixMode(Mode: Cardinal); stdcall; external OpenGLLibName name 'glMatrixMode'; // @addr $4AFD74 @ida "void __stdcall $name(GLenum mode);"
procedure glMultMatrixf(Matrix: Pointer); stdcall; external OpenGLLibName name 'glMultMatrixf'; // @addr $4AFD7C @ida "void __stdcall $name(const float *m);"
procedure glNewList(List, Mode: Cardinal); stdcall; external OpenGLLibName name 'glNewList'; // @addr $4AFD84 @ida "void __stdcall $name(unsigned int list, unsigned int mode);"
procedure glNormal3f(X, Y, Z: Single); stdcall; external OpenGLLibName name 'glNormal3f'; // @addr $4AFD8C @ida "void __stdcall $name(GLfloat nx, GLfloat ny, GLfloat nz);"
procedure glNormal3fv(Normal: Pointer); stdcall; external OpenGLLibName name 'glNormal3fv'; // @addr $4AFD94 @ida "void __stdcall $name(const float *v);"
procedure glNormalPointer(DataType: Cardinal; Stride: Integer; Data: Pointer); stdcall; external OpenGLLibName name 'glNormalPointer'; // @addr $4AFD9C @ida "void __stdcall $name(GLenum type, GLsizei stride, const void *pointer);"
procedure glOrtho(Left, Right, Bottom, Top, NearClip, FarClip: Double); stdcall; external OpenGLLibName name 'glOrtho'; // @addr $4AFDA4 @ida "void __stdcall $name(GLdouble left, GLdouble right, GLdouble bottom, GLdouble top, GLdouble zNear, GLdouble zFar);"
procedure glPixelTransferf(Parameter: Cardinal; Value: Single); stdcall; external OpenGLLibName name 'glPixelTransferf'; // @addr $4AFDAC @ida "void __stdcall $name(GLenum pname, GLfloat param);"
procedure glPopAttrib; stdcall; external OpenGLLibName name 'glPopAttrib'; // @addr $4AFDB4
procedure glPopMatrix; stdcall; external OpenGLLibName name 'glPopMatrix'; // @addr $4AFDBC
procedure glPushAttrib(Mask: Cardinal); stdcall; external OpenGLLibName name 'glPushAttrib'; // @addr $4AFDC4 @ida "void __stdcall $name(GLbitfield mask);"
procedure glPushMatrix; stdcall; external OpenGLLibName name 'glPushMatrix'; // @addr $4AFDCC
procedure glRasterPos2f(X, Y: Single); stdcall; external OpenGLLibName name 'glRasterPos2f'; // @addr $4AFDD4 @ida "void __stdcall $name(GLfloat x, GLfloat y);"
procedure glRotated(Angle, X, Y, Z: Double); stdcall; external OpenGLLibName name 'glRotated'; // @addr $4AFDDC @ida "void __stdcall $name(GLdouble angle, GLdouble x, GLdouble y, GLdouble z);"
procedure glRotatef(Angle, X, Y, Z: Single); stdcall; external OpenGLLibName name 'glRotatef'; // @addr $4AFDE4 @ida "void __stdcall $name(GLfloat angle, GLfloat x, GLfloat y, GLfloat z);"
procedure glScalef(X, Y, Z: Single); stdcall; external OpenGLLibName name 'glScalef'; // @addr $4AFDEC @ida "void __stdcall $name(GLfloat x, GLfloat y, GLfloat z);"
procedure glShadeModel(Mode: Cardinal); stdcall; external OpenGLLibName name 'glShadeModel'; // @addr $4AFDF4 @ida "void __stdcall $name(GLenum mode);"
procedure glTexCoord2f(S, T: Single); stdcall; external OpenGLLibName name 'glTexCoord2f'; // @addr $4AFDFC @ida "void __stdcall $name(float s, float t);"
procedure glTexCoord2fv(Coord: PSingle); stdcall; external OpenGLLibName name 'glTexCoord2fv'; // @addr $4AFE04 @ida "void __stdcall $name(const GLfloat *v);"
procedure glTexCoord3f(S, T, R: Single); stdcall; external OpenGLLibName name 'glTexCoord3f'; // @addr $4AFE0C
procedure glTexCoord3fv(Values: PSingle); stdcall; external OpenGLLibName name 'glTexCoord3fv'; // @addr $4AFE14
procedure glTexCoord4f(S, T, R, Q: Single); stdcall; external OpenGLLibName name 'glTexCoord4f'; // @addr $4AFE1C
procedure glTexCoord4fv(Values: PSingle); stdcall; external OpenGLLibName name 'glTexCoord4fv'; // @addr $4AFE24
procedure glTexCoordPointer(Size: Integer; DataType: Cardinal; Stride: Integer; Data: Pointer); stdcall; external OpenGLLibName name 'glTexCoordPointer'; // @addr $4AFE2C @ida "void __stdcall $name(GLint size, GLenum type, GLsizei stride, const void *pointer);"
procedure glTexEnvf(Target, Name: Cardinal; Value: Single); stdcall; external OpenGLLibName name 'glTexEnvf'; // @addr $4AFE34
procedure glTexEnvfv(Target, Name: Cardinal; Values: Pointer); stdcall; external OpenGLLibName name 'glTexEnvfv'; // @addr $4AFE3C @ida "void __stdcall $name(GLenum target, GLenum pname, const GLfloat *params);"
procedure glTexEnvi(Target, Name: Cardinal; Value: Integer); stdcall; external OpenGLLibName name 'glTexEnvi'; // @addr $4AFE44 @ida "void __stdcall $name(GLenum target, GLenum pname, GLint param);"
procedure glTexGenf(Coord, Name: Cardinal; Value: Single); stdcall; external OpenGLLibName name 'glTexGenf'; // @addr $4AFE4C
procedure glTexGenfv(Coordinate, Name: Cardinal; Values: PSingle); stdcall; external OpenGLLibName name 'glTexGenfv'; // @addr $4AFE54 @ida "void __stdcall $name(GLenum coord, GLenum pname, const GLfloat *params);"
procedure glTexGeni(Coordinate, Name: Cardinal; Value: Integer); stdcall; external OpenGLLibName name 'glTexGeni'; // @addr $4AFE5C @ida "void __stdcall $name(GLenum coord, GLenum pname, GLint param);"
procedure glTexGeniv(Coord, Name: Cardinal; Values: PGLint); stdcall; external OpenGLLibName name 'glTexGeniv'; // @addr $4AFE64
procedure glTranslated(X, Y, Z: Double); stdcall; external OpenGLLibName name 'glTranslated'; // @addr $4AFE6C @ida "void __stdcall $name(GLdouble x, GLdouble y, GLdouble z);"
procedure glTranslatef(X, Y, Z: Single); stdcall; external OpenGLLibName name 'glTranslatef'; // @addr $4AFE74 @ida "void __stdcall $name(GLfloat x, GLfloat y, GLfloat z);"
procedure glVertex2f(X, Y: Single); stdcall; external OpenGLLibName name 'glVertex2f'; // @addr $4AFE7C @ida "void __stdcall $name(GLfloat x, GLfloat y);"
procedure glVertex2fv(Values: Pointer); stdcall; external OpenGLLibName name 'glVertex2fv'; // @addr $4AFE84 @ida "void __stdcall $name(const GLfloat *v);"
procedure glVertex3d(X, Y, Z: Double); stdcall; external OpenGLLibName name 'glVertex3d'; // @addr $4AFE8C @ida "void __stdcall $name(GLdouble x, GLdouble y, GLdouble z);"
procedure glVertex3f(X, Y, Z: Single); stdcall; external OpenGLLibName name 'glVertex3f'; // @addr $4AFE94 @ida "void __stdcall $name(float x, float y, float z);"
procedure glVertex3fv(Vertex: Pointer); stdcall; external OpenGLLibName name 'glVertex3fv'; // @addr $4AFE9C @ida "void __stdcall $name(const GLfloat *v);"
procedure glVertex4f(X, Y, Z, W: Single); stdcall; external OpenGLLibName name 'glVertex4f'; // @addr $4AFEA4 @ida "void __stdcall $name(GLfloat x, GLfloat y, GLfloat z, GLfloat w);"
procedure glVertex4fv(Values: Pointer); stdcall; external OpenGLLibName name 'glVertex4fv'; // @addr $4AFEAC @ida "void __stdcall $name(const GLfloat *v);"
procedure glVertexPointer(Size: Integer; DataType: Cardinal; Stride: Integer; Data: Pointer); stdcall; external OpenGLLibName name 'glVertexPointer'; // @addr $4AFEB4 @ida "void __stdcall $name(GLint size, GLenum type, GLsizei stride, const void *pointer);"
function gluErrorString(ErrorCode: Cardinal): PChar; stdcall; external GLULibName name 'gluErrorString'; // @addr $4AFEBC
function gluGetString(Name: Cardinal): PChar; stdcall; external GLULibName name 'gluGetString'; // @addr $4AFEC4 @ida "const GLubyte *__stdcall $name(GLenum name);"
procedure gluOrtho2D(Left, Right, Bottom, Top: Double); stdcall; external GLULibName name 'gluOrtho2D'; // @addr $4AFECC @ida "void __stdcall $name(GLdouble left, GLdouble right, GLdouble bottom, GLdouble top);"
procedure gluPerspective(FieldOfView, Aspect, NearClip, FarClip: Double); stdcall; external GLULibName name 'gluPerspective'; // @addr $4AFED4
procedure gluPickMatrix(X, Y, Width, Height: Double; Viewport: Pointer); stdcall; external GLULibName name 'gluPickMatrix'; // @addr $4AFEDC @ida "void __stdcall $name(GLdouble x, GLdouble y, GLdouble width, GLdouble height, GLint viewport[4]);"
procedure gluLookAt(EyeX, EyeY, EyeZ, CenterX, CenterY, CenterZ, UpX, UpY, UpZ: Double); stdcall; external GLULibName name 'gluLookAt'; // @addr $4AFEE4 @ida "void __stdcall $name(GLdouble eyex, GLdouble eyey, GLdouble eyez, GLdouble centerx, GLdouble centery, GLdouble centerz, GLdouble upx, GLdouble upy, GLdouble upz);"
function gluProject(X, Y, Z: Double; ModelView, Projection, Viewport, OutX, OutY, OutZ: Pointer): Integer; stdcall; external GLULibName name 'gluProject'; // @addr $4AFEEC @ida "int __stdcall $name(GLdouble objx, GLdouble objy, GLdouble objz, const GLdouble modelMatrix[16], const GLdouble projMatrix[16], const GLint viewport[4], GLdouble *winx, GLdouble *winy, GLdouble *winz);"
function gluUnProject(X, Y, Z: Double; ModelView, Projection, Viewport, OutX, OutY, OutZ: Pointer): Integer; stdcall; external GLULibName name 'gluUnProject'; // @addr $4AFEF4 @ida "int __stdcall $name(GLdouble winx, GLdouble winy, GLdouble winz, const GLdouble modelMatrix[16], const GLdouble projMatrix[16], const GLint viewport[4], GLdouble *objx, GLdouble *objy, GLdouble *objz);"
function gluScaleImage(Format: Cardinal; WidthIn, HeightIn: Integer; DataTypeIn: Cardinal; DataIn: Pointer;
  WidthOut, HeightOut: Integer; DataTypeOut: Cardinal; DataOut: Pointer): Integer; stdcall;
  external GLULibName name 'gluScaleImage'; // @addr $4AFEFC
function gluBuild2DMipmaps(Target: Cardinal; InternalFormat, Width, Height: Integer;
  Format, DataType: Cardinal; Data: Pointer): Integer; stdcall; external GLULibName name 'gluBuild2DMipmaps'; // @addr $4AFF04 @ida "int __stdcall $name(GLenum target, GLint components, GLint width, GLint height, GLenum format, GLenum type, const void *data);"
procedure gluQuadricDrawStyle(Quadric: PGLUQuadric; Style: Cardinal); stdcall; external GLULibName name 'gluQuadricDrawStyle'; // @unbound
procedure gluQuadricNormals(Quadric: PGLUQuadric; Normals: Cardinal); stdcall; external GLULibName name 'gluQuadricNormals'; // @unbound
procedure gluQuadricOrientation(Quadric: PGLUQuadric; Orientation: Cardinal); stdcall; external GLULibName name 'gluQuadricOrientation'; // @unbound
procedure gluQuadricTexture(Quadric: PGLUQuadric; Enabled: ByteBool); stdcall; external GLULibName name 'gluQuadricTexture'; // @unbound
function gluNewTess: Pointer; stdcall; external GLULibName name 'gluNewTess'; // @unbound
procedure gluDeleteTess(Tess: Pointer); stdcall; external GLULibName name 'gluDeleteTess'; // @unbound
procedure gluTessCallback(Tess: Pointer; Event: Cardinal; Callback: Pointer); stdcall; external GLULibName name 'gluTessCallback'; // @unbound
procedure gluTessNormal(Tess: Pointer; X, Y, Z: Double); stdcall; external GLULibName name 'gluTessNormal'; // @unbound
procedure gluTessBeginPolygon(Tess: Pointer; Data: Pointer); stdcall; external GLULibName name 'gluTessBeginPolygon'; // @unbound
procedure gluTessEndPolygon(Tess: Pointer); stdcall; external GLULibName name 'gluTessEndPolygon'; // @unbound
procedure gluTessBeginContour(Tess: Pointer); stdcall; external GLULibName name 'gluTessBeginContour'; // @unbound
procedure gluTessEndContour(Tess: Pointer); stdcall; external GLULibName name 'gluTessEndContour'; // @unbound
procedure gluTessVertex(Tess: Pointer; Coordinates, Data: Pointer); stdcall; external GLULibName name 'gluTessVertex'; // @unbound
function gluNewNurbsRenderer: Pointer; stdcall; external GLULibName name 'gluNewNurbsRenderer'; // @addr $4AFF0C
procedure gluDeleteNurbsRenderer(Renderer: Pointer); stdcall; external GLULibName name 'gluDeleteNurbsRenderer'; // @addr $4AFF14
procedure gluBeginCurve(Renderer: Pointer); stdcall; external GLULibName name 'gluBeginCurve'; // @addr $4AFF1C
procedure gluEndCurve(Renderer: Pointer); stdcall; external GLULibName name 'gluEndCurve'; // @addr $4AFF24
procedure gluNurbsCurve(Renderer: Pointer; KnotCount: Integer; Knots: Pointer; Stride: Integer; Points: Pointer; Order: Integer; Target: Cardinal); stdcall; external GLULibName name 'gluNurbsCurve'; // @addr $4AFF2C
procedure gluNurbsProperty(Renderer: Pointer; Prop: Cardinal; Value: Single); stdcall; external GLULibName name 'gluNurbsProperty'; // @addr $4AFF34
{$IFDEF LINUX}
function glXChooseVisual(dpy: PDisplay; screen: TGLint; attribList: PGLint): PXVisualInfo; cdecl; external OpenGLLibName name 'glXChooseVisual';
function glXCreateContext(dpy: PDisplay; vis: PXVisualInfo; shareList: GLXContext; direct: LongBool): GLXContext; cdecl; external OpenGLLibName name 'glXCreateContext';
procedure glXDestroyContext(dpy: PDisplay; ctx: GLXContext); cdecl; external OpenGLLibName name 'glXDestroyContext';
function glXMakeCurrent(dpy: PDisplay; drawable: GLXDrawable; ctx: GLXContext): TGLboolean; cdecl; external OpenGLLibName name 'glXMakeCurrent';
procedure glXCopyContext(dpy: PDisplay; src: GLXContext; dst: GLXContext; mask: TGLuint); cdecl; external OpenGLLibName name 'glXCopyContext';
procedure glXSwapBuffers(dpy: PDisplay; drawable: GLXDrawable); cdecl; external OpenGLLibName name 'glXSwapBuffers';
function glXCreateGLXPixmap(dpy: PDisplay; visual: PXVisualInfo; pixmap: GLXPixmap): GLXPixmap; cdecl; external OpenGLLibName name 'glXCreateGLXPixmap';
procedure glXDestroyGLXPixmap(dpy: PDisplay; pixmap: GLXPixmap); cdecl; external OpenGLLibName name 'glXDestroyGLXPixmap';
function glXQueryExtension(dpy: PDisplay; errorb: PGLInt; event: PGLInt): LongBool; cdecl; external OpenGLLibName name 'glXQueryExtension';
function glXQueryVersion(dpy: PDisplay; maj: PGLInt; min: PGLINT): LongBool; cdecl; external OpenGLLibName name 'glXQueryVersion';
function glXIsDirect(dpy: PDisplay; ctx: GLXContext): LongBool; cdecl; external OpenGLLibName name 'glXIsDirect';
function glXGetConfig(dpy: PDisplay; visual: PXVisualInfo; attrib: TGLInt; value: PGLInt): TGLInt; cdecl; external OpenGLLibName name 'glXGetConfig';
function glXGetCurrentContext: GLXContext; cdecl; external OpenGLLibName name 'glXGetCurrentContext';
function glXGetCurrentDrawable: GLXDrawable; cdecl; external OpenGLLibName name 'glXGetCurrentDrawable';
procedure glXWaitGL; cdecl; external OpenGLLibName name 'glXWaitGL';
procedure glXWaitX; cdecl; external OpenGLLibName name 'glXWaitX';
procedure glXUseXFont(font: XFont; first: TGLInt; count: TGLInt; list: TGLint); cdecl; external OpenGLLibName name 'glXUseXFont';
function glXQueryExtensionsString(dpy: PDisplay; screen: TGLInt): PGLChar; cdecl; external OpenGLLibName name 'glXQueryExtensionsString';
function glXQueryServerString(dpy: PDisplay; screen: TGLInt; name: TGLInt): PGLChar; cdecl; external OpenGLLibName name 'glXQueryServerString';
function glXGetClientString(dpy: PDisplay; name: TGLInt): PGLChar; cdecl; external OpenGLLibName name 'glXGetClientString';
function glXGetCurrentDisplay: PDisplay; cdecl; external OpenGLLibName name 'glXGetCurrentDisplay';
{$ELSE}
function wglGetProcAddress(ProcName: PChar): Pointer; stdcall; external OpenGLLibName name 'wglGetProcAddress'; // @addr $4AFF3C @ida "int (__stdcall *__stdcall $name(const char *lpProcName))();"
function wglCreateContext(DC: THandle): THandle; stdcall; external OpenGLLibName name 'wglCreateContext'; // @addr $4AFF44
function wglDeleteContext(Context: THandle): LongBool; stdcall; external OpenGLLibName name 'wglDeleteContext'; // @addr $4AFF4C
function wglGetCurrentDC: HDC; stdcall; external OpenGLLibName name 'wglGetCurrentDC'; // @addr $4AFF54 @ida "HDC __stdcall $name();"
function wglMakeCurrent(DC, Context: THandle): LongBool; stdcall; external OpenGLLibName name 'wglMakeCurrent'; // @addr $4AFF5C
function wglShareLists(Source, Destination: THandle): LongBool; stdcall; external OpenGLLibName name 'wglShareLists'; // @addr $4AFF64
function wglUseFontBitmapsA(DC: THandle; First, Count, ListBase: Cardinal): LongBool; stdcall; external OpenGLLibName name 'wglUseFontBitmapsA'; // @unbound
function wglUseFontOutlinesA(DC: THandle; First, Count, ListBase: Cardinal;
  Deviation, Extrusion: Single; Format: Integer; Metrics: Pointer): LongBool; stdcall; external OpenGLLibName name 'wglUseFontOutlinesA'; // @unbound
function wglUseFontBitmapsW(DC: THandle; First, Count, ListBase: Cardinal): LongBool; stdcall; external OpenGLLibName name 'wglUseFontBitmapsW'; // @addr $4AFF6C
function wglUseFontOutlinesW(DC: THandle; First, Count, ListBase: Cardinal;
  Deviation, Extrusion: Single; Format: Integer; Metrics: Pointer): LongBool; stdcall; external OpenGLLibName name 'wglUseFontOutlinesW'; // @addr $4AFF74
function wglUseFontBitmaps(DC: THandle; First, Count, ListBase: Cardinal): LongBool; stdcall; external OpenGLLibName name 'wglUseFontBitmapsA'; // @addr $4AFF7C
function wglUseFontOutlines(DC: THandle; First, Count, ListBase: Cardinal;
  Deviation, Extrusion: Single; Format: Integer; Metrics: Pointer): LongBool; stdcall; external OpenGLLibName name 'wglUseFontOutlinesA'; // @addr $4AFF84

{$ENDIF}

type
  EOpenGLError = class(Exception) // @size $0C
  end;

  TGLVendor = (dglNone, dglATI, dglNVIDIA, dglINTEL, dglVMWARE); // @size $01
  TVendorIdentifier = (TVID_NVIDIA, TVID_ATI, TVID_INTEL0, TVID_INTEL1, TVID_S3, TVID_3DLABS,
    TVID_MATROX, TVID_SIS); // @size $01

const
  cTVendorIdentifier: array[TVendorIdentifier] of Cardinal = ($10DE, $1002, $163C, $8086, $5333, $3D3D, $102B, $1039); // @addr $8F4C94 @indirect $8FC998
  cTVendorIdentifierName: array[TVendorIdentifier] of AnsiString = ('NVIDIA', 'ATI', 'INTEL', 'INTEL', 'S3', '3DLABS', 'MATROX', 'SIS'); // @addr $8F4CB4

var
  gAdapter_Loaded: Boolean = False; // @addr $8F4CD4 @indirect $8FC34C
  gAdapter_Identified: Boolean = False; // @addr $8F4CD8 @indirect $8FC368
  gAdapter_Vendor: TVendorIdentifier; // @addr $902DD0
  gAdapter_Product: Word; // @addr $902DD2
  gAdapter_Version: Word; // @addr $902DD4
  gAdapter_SubVersion: Word; // @addr $902DD6
  gAdapter_Build: Word; // @addr $902DD8
  gAdapter_SubVersionBuild: Cardinal; // @addr $902DDC
  gAdapter_Driver: AnsiString; // @addr $902DE0
  gAdapter_Description: AnsiString; // @addr $902DE4
  gAdapter_DeviceName: AnsiString; // @addr $902DE8
  gAdapter_VendorID: Word; // @addr $902DEC
  gAdapter_DeviceID: Word; // @addr $902DEE
  gAdapter_SubSysID: Word; // @addr $902DF0
  gAdapter_Revision: Word; // @addr $902DF2
  gAdapter_WHQLLevel: Word; // @addr $902DF4

function GLVendor: TGLVendor; // @addr $4B004C
function GLVersion: Integer; // @addr $4B016C
function GLRenderer: Integer; // @addr $4B0234
function GLLibGetProcAddress(ProcName: PChar): Pointer; // @unbound
procedure RaiseOpenGLError(const Message: AnsiString); // @unbound
function IsOpenGLInitialized: Boolean; // @unbound
procedure UnloadOpenGL; // @unbound
function LoadOpenGLFromLibrary(OpenGLName, GLUName: AnsiString): Boolean; // @unbound
function IsOpenGLLoaded: Boolean; // @unbound
function IsOpenGLVersionMet(MajorVersion, MinorVersion: Integer): Boolean; // @unbound
function GLGetProcAddress(ProcName: PChar): Pointer; // @addr $4B02FC
procedure CheckOpenGLError; // @addr $4B0304
procedure ClearGLError; // @addr $4B03B8
procedure ReadExtensions; // @addr $4B03D0
{$IFDEF LINUX}
procedure ReadGLXExtensions;
{$ELSE}
procedure ReadWGLExtensions; // @addr $4BA4A4
{$ENDIF}
procedure TrimAndSplitVersionString(Buffer: AnsiString; out Max, Min: Integer); // @addr $4BA8A0
function IsVersionMet(MajorVersion, MinorVersion, ActualMajorVersion, ActualMinorVersion: Integer): Boolean; // @addr $4BAA40
procedure ReadImplementationProperties; // @addr $4BAAB8
{$IFDEF LINUX}
procedure ReadGLXImplementationProperties;
{$ELSE}
procedure ReadWGLImplementationProperties; // @addr $4BD754
{$ENDIF}

function InitOpenGL: Boolean; // @addr $4BDBB0
function InitOpenGLFromLibrary(const OpenGLName, GLUName: AnsiString): Boolean; // @addr $4BDC04
procedure CloseOpenGL; // @addr $4BDB78
function LoadOpenGL: Boolean; // @addr $4BDC7C
function IsMesaGL: Boolean; // @addr $4BDC84

implementation

uses {$IFDEF LINUX}Dynlibs, Math{$ELSE}Windows{$IFDEF CPUX86_64}, Math{$ENDIF}{$ENDIF};

var
  CachedVendor: TGLVendor = dglNone; // @addr $8F4CDC
  CachedDriverVersion: Integer = -1; // @addr $8F4CE0
  CachedRendererModel: Integer = -1; // @addr $8F4CE4
{$IFDEF LINUX}
  OpenGLLibrary: TLibHandle = NilHandle;
  GLULibrary: TLibHandle = NilHandle;
{$ELSE}
  OpenGLLibrary: HMODULE; // @addr $902DFC
  GLULibrary: HMODULE; // @addr $902E00
{$ENDIF}

{ @routine $4B004C GLVendor }
function GLVendor: TGLVendor;
var
  Vendor: AnsiString;
begin
  if CachedVendor = dglNone then
  begin
    Vendor := LowerCase(AnsiString(glGetString($1F00)));
    if Pos('nvidia', Vendor) > 0 then
      CachedVendor := dglNVIDIA
    else if Pos('intel', Vendor) > 0 then
      CachedVendor := dglINTEL
    else if (Pos('ati', Vendor) > 0) or (Pos('amd', Vendor) > 0) then
      CachedVendor := dglATI
    else if Pos('vmware', Vendor) > 0 then
      CachedVendor := dglVMWARE;
  end;
  Result := CachedVendor;
end;
{ @end $4B004C }

{ @routine $4B016C GLVersion }
function GLVersion: Integer;
var
  Version, Digits: AnsiString;
  I: Integer;

  // @nested $4B0160 IsNumber
  function IsNumber(C: Char): Boolean; // @addr $4B0160
  begin
    case C of
      '0'..'9': Result := True;
    else
      Result := False;
    end;
  end;

begin
  if CachedDriverVersion = -1 then
  begin
    Version := glGetString(GL_VERSION);
    I := 1;
    Digits := '';
    while I <= Length(Version) do
    begin
      if IsNumber(Version[I]) then
        Digits := Digits + Version[I];
      Inc(I);
    end;
    CachedDriverVersion := StrToIntDef(Digits, -1);
  end;
  Result := CachedDriverVersion;
end;
{ @end $4B016C }

{ @routine $4B0234 GLRenderer }
function GLRenderer: Integer;
var
  Renderer, Digits: AnsiString;
  I: Integer;

  // @nested $4B0228 IsNumber
  function IsNumber(C: Char): Boolean; // @addr $4B0228
  begin
    case C of
      '0'..'9': Result := True;
    else
      Result := False;
    end;
  end;

begin
  if CachedRendererModel = -1 then
  begin
    Renderer := glGetString($1F01);
    I := 1;
    Digits := '';
    while (I <= Length(Renderer)) and (Length(Digits) < 4) do
    begin
      if IsNumber(Renderer[I]) then
        Digits := Digits + Renderer[I];
      Inc(I);
    end;
    CachedRendererModel := StrToIntDef(Digits, -1);
  end;
  Result := CachedRendererModel;
end;
{ @end $4B0234 }

{ @routine $4B02FC GLGetProcAddress }
function GLGetProcAddress(ProcName: PChar): Pointer;
begin
{$IFDEF LINUX}
  Result := nil;
  if Assigned(glXGetProcAddress) then
    Result := glXGetProcAddress(ProcName);
  if (Result = nil) and Assigned(glXGetProcAddressARB) then
    Result := glXGetProcAddressARB(ProcName);
  if Result = nil then
    Result := Dynlibs.GetProcAddress(OpenGLLibrary, ProcName);
{$ELSE}
  Result := wglGetProcAddress(ProcName);
  {$IFDEF FPC}
  if (PtrUInt(Result) <= 3) or (Result = Pointer(PtrInt(-1))) then
    Result := nil;
  {$ENDIF}
{$ENDIF}
end;
{ @end $4B02FC }

function GLLibGetProcAddress(ProcName: PChar): Pointer;
begin
  Result := GetProcAddress(OpenGLLibrary, ProcName);
end;

{ @routine $4B0304 CheckOpenGLError }
procedure CheckOpenGLError;
var
  ErrorCode: Cardinal;
  Count: Word;
begin
  ErrorCode := glGetError;
  if ErrorCode <> 0 then
  begin
    Count := 0;
    try
      while (glGetError <> 0) and (Count < 6) do
        Inc(Count);
    except
    end;
    if not vIgnoreOpenGLErrors then
      raise EOpenGLError.Create(string(gluErrorString(ErrorCode)));
  end;
end;
{ @end $4B0304 }

{ @routine $4B03B8 ClearGLError }
procedure ClearGLError;
var
  Count: Integer;
begin
  Count := 0;
  while (glGetError <> 0) and (Count < 6) do
    Inc(Count);
end;
{ @end $4B03B8 }

procedure RaiseOpenGLError(const Message: AnsiString);
begin
  raise EOpenGLError.Create(Message);
end;

{ @routine $4B03D0 ReadExtensions }
procedure ReadExtensions;
begin
  glBlendColor := GLGetProcAddress('glBlendColor');
  glBlendEquation := GLGetProcAddress('glBlendEquation');
  glDrawRangeElements := GLGetProcAddress('glDrawRangeElements');
  glColorTable := GLGetProcAddress('glColorTable');
  glColorTableParameterfv := GLGetProcAddress('glColorTableParameterfv');
  glColorTableParameteriv := GLGetProcAddress('glColorTableParameteriv');
  glCopyColorTable := GLGetProcAddress('glCopyColorTable');
  glGetColorTable := GLGetProcAddress('glGetColorTable');
  glGetColorTableParameterfv := GLGetProcAddress('glGetColorTableParameterfv');
  glGetColorTableParameteriv := GLGetProcAddress('glGetColorTableParameteriv');
  glColorSubTable := GLGetProcAddress('glColorSubTable');
  glCopyColorSubTable := GLGetProcAddress('glCopyColorSubTable');
  glConvolutionFilter1D := GLGetProcAddress('glConvolutionFilter1D');
  glConvolutionFilter2D := GLGetProcAddress('glConvolutionFilter2D');
  glConvolutionParameterf := GLGetProcAddress('glConvolutionParameterf');
  glConvolutionParameterfv := GLGetProcAddress('glConvolutionParameterfv');
  glConvolutionParameteri := GLGetProcAddress('glConvolutionParameteri');
  glConvolutionParameteriv := GLGetProcAddress('glConvolutionParameteriv');
  glCopyConvolutionFilter1D := GLGetProcAddress('glCopyConvolutionFilter1D');
  glCopyConvolutionFilter2D := GLGetProcAddress('glCopyConvolutionFilter2D');
  glGetConvolutionFilter := GLGetProcAddress('glGetConvolutionFilter');
  glGetConvolutionParameterfv := GLGetProcAddress('glGetConvolutionParameterfv');
  glGetConvolutionParameteriv := GLGetProcAddress('glGetConvolutionParameteriv');
  glGetSeparableFilter := GLGetProcAddress('glGetSeparableFilter');
  glSeparableFilter2D := GLGetProcAddress('glSeparableFilter2D');
  glGetHistogram := GLGetProcAddress('glGetHistogram');
  glGetHistogramParameterfv := GLGetProcAddress('glGetHistogramParameterfv');
  glGetHistogramParameteriv := GLGetProcAddress('glGetHistogramParameteriv');
  glGetMinmax := GLGetProcAddress('glGetMinmax');
  glGetMinmaxParameterfv := GLGetProcAddress('glGetMinmaxParameterfv');
  glGetMinmaxParameteriv := GLGetProcAddress('glGetMinmaxParameteriv');
  glHistogram := GLGetProcAddress('glHistogram');
  glMinmax := GLGetProcAddress('glMinmax');
  glResetHistogram := GLGetProcAddress('glResetHistogram');
  glResetMinmax := GLGetProcAddress('glResetMinmax');
  glTexImage3D := GLGetProcAddress('glTexImage3D');
  glTexSubImage3D := GLGetProcAddress('glTexSubImage3D');
  glCopyTexSubImage3D := GLGetProcAddress('glCopyTexSubImage3D');
  glActiveTexture := GLGetProcAddress('glActiveTexture');
  glClientActiveTexture := GLGetProcAddress('glClientActiveTexture');
  glMultiTexCoord1d := GLGetProcAddress('glMultiTexCoord1d');
  glMultiTexCoord1dV := GLGetProcAddress('glMultiTexCoord1dV');
  glMultiTexCoord1f := GLGetProcAddress('glMultiTexCoord1f');
  glMultiTexCoord1fV := GLGetProcAddress('glMultiTexCoord1fV');
  glMultiTexCoord1i := GLGetProcAddress('glMultiTexCoord1i');
  glMultiTexCoord1iV := GLGetProcAddress('glMultiTexCoord1iV');
  glMultiTexCoord1s := GLGetProcAddress('glMultiTexCoord1s');
  glMultiTexCoord1sV := GLGetProcAddress('glMultiTexCoord1sV');
  glMultiTexCoord2d := GLGetProcAddress('glMultiTexCoord2d');
  glMultiTexCoord2dv := GLGetProcAddress('glMultiTexCoord2dv');
  glMultiTexCoord2f := GLGetProcAddress('glMultiTexCoord2f');
  glMultiTexCoord2fv := GLGetProcAddress('glMultiTexCoord2fv');
  glMultiTexCoord2i := GLGetProcAddress('glMultiTexCoord2i');
  glMultiTexCoord2iv := GLGetProcAddress('glMultiTexCoord2iv');
  glMultiTexCoord2s := GLGetProcAddress('glMultiTexCoord2s');
  glMultiTexCoord2sv := GLGetProcAddress('glMultiTexCoord2sv');
  glMultiTexCoord3d := GLGetProcAddress('glMultiTexCoord3d');
  glMultiTexCoord3dv := GLGetProcAddress('glMultiTexCoord3dv');
  glMultiTexCoord3f := GLGetProcAddress('glMultiTexCoord3f');
  glMultiTexCoord3fv := GLGetProcAddress('glMultiTexCoord3fv');
  glMultiTexCoord3i := GLGetProcAddress('glMultiTexCoord3i');
  glMultiTexCoord3iv := GLGetProcAddress('glMultiTexCoord3iv');
  glMultiTexCoord3s := GLGetProcAddress('glMultiTexCoord3s');
  glMultiTexCoord3sv := GLGetProcAddress('glMultiTexCoord3sv');
  glMultiTexCoord4d := GLGetProcAddress('glMultiTexCoord4d');
  glMultiTexCoord4dv := GLGetProcAddress('glMultiTexCoord4dv');
  glMultiTexCoord4f := GLGetProcAddress('glMultiTexCoord4f');
  glMultiTexCoord4fv := GLGetProcAddress('glMultiTexCoord4fv');
  glMultiTexCoord4i := GLGetProcAddress('glMultiTexCoord4i');
  glMultiTexCoord4iv := GLGetProcAddress('glMultiTexCoord4iv');
  glMultiTexCoord4s := GLGetProcAddress('glMultiTexCoord4s');
  glMultiTexCoord4sv := GLGetProcAddress('glMultiTexCoord4sv');
  glLoadTransposeMatrixf := GLGetProcAddress('glLoadTransposeMatrixf');
  glLoadTransposeMatrixd := GLGetProcAddress('glLoadTransposeMatrixd');
  glMultTransposeMatrixf := GLGetProcAddress('glMultTransposeMatrixf');
  glMultTransposeMatrixd := GLGetProcAddress('glMultTransposeMatrixd');
  glSampleCoverage := GLGetProcAddress('glSampleCoverage');
  glCompressedTexImage3D := GLGetProcAddress('glCompressedTexImage3D');
  glCompressedTexImage2D := GLGetProcAddress('glCompressedTexImage2D');
  glCompressedTexImage1D := GLGetProcAddress('glCompressedTexImage1D');
  glCompressedTexSubImage3D := GLGetProcAddress('glCompressedTexSubImage3D');
  glCompressedTexSubImage2D := GLGetProcAddress('glCompressedTexSubImage2D');
  glCompressedTexSubImage1D := GLGetProcAddress('glCompressedTexSubImage1D');
  glGetCompressedTexImage := GLGetProcAddress('glGetCompressedTexImage');
  glBlendFuncSeparate := GLGetProcAddress('glBlendFuncSeparate');
  glFogCoordf := GLGetProcAddress('glFogCoordf');
  glFogCoordfv := GLGetProcAddress('glFogCoordfv');
  glFogCoordd := GLGetProcAddress('glFogCoordd');
  glFogCoorddv := GLGetProcAddress('glFogCoorddv');
  glFogCoordPointer := GLGetProcAddress('glFogCoordPointer');
  glMultiDrawArrays := GLGetProcAddress('glMultiDrawArrays');
  glMultiDrawElements := GLGetProcAddress('glMultiDrawElements');
  glPointParameterf := GLGetProcAddress('glPointParameterf');
  glPointParameterfv := GLGetProcAddress('glPointParameterfv');
  glPointParameteri := GLGetProcAddress('glPointParameteri');
  glPointParameteriv := GLGetProcAddress('glPointParameteriv');
  glSecondaryColor3b := GLGetProcAddress('glSecondaryColor3b');
  glSecondaryColor3bv := GLGetProcAddress('glSecondaryColor3bv');
  glSecondaryColor3d := GLGetProcAddress('glSecondaryColor3d');
  glSecondaryColor3dv := GLGetProcAddress('glSecondaryColor3dv');
  glSecondaryColor3f := GLGetProcAddress('glSecondaryColor3f');
  glSecondaryColor3fv := GLGetProcAddress('glSecondaryColor3fv');
  glSecondaryColor3i := GLGetProcAddress('glSecondaryColor3i');
  glSecondaryColor3iv := GLGetProcAddress('glSecondaryColor3iv');
  glSecondaryColor3s := GLGetProcAddress('glSecondaryColor3s');
  glSecondaryColor3sv := GLGetProcAddress('glSecondaryColor3sv');
  glSecondaryColor3ub := GLGetProcAddress('glSecondaryColor3ub');
  glSecondaryColor3ubv := GLGetProcAddress('glSecondaryColor3ubv');
  glSecondaryColor3ui := GLGetProcAddress('glSecondaryColor3ui');
  glSecondaryColor3uiv := GLGetProcAddress('glSecondaryColor3uiv');
  glSecondaryColor3us := GLGetProcAddress('glSecondaryColor3us');
  glSecondaryColor3usv := GLGetProcAddress('glSecondaryColor3usv');
  glSecondaryColorPointer := GLGetProcAddress('glSecondaryColorPointer');
  glWindowPos2d := GLGetProcAddress('glWindowPos2d');
  glWindowPos2dv := GLGetProcAddress('glWindowPos2dv');
  glWindowPos2f := GLGetProcAddress('glWindowPos2f');
  glWindowPos2fv := GLGetProcAddress('glWindowPos2fv');
  glWindowPos2i := GLGetProcAddress('glWindowPos2i');
  glWindowPos2iv := GLGetProcAddress('glWindowPos2iv');
  glWindowPos2s := GLGetProcAddress('glWindowPos2s');
  glWindowPos2sv := GLGetProcAddress('glWindowPos2sv');
  glWindowPos3d := GLGetProcAddress('glWindowPos3d');
  glWindowPos3dv := GLGetProcAddress('glWindowPos3dv');
  glWindowPos3f := GLGetProcAddress('glWindowPos3f');
  glWindowPos3fv := GLGetProcAddress('glWindowPos3fv');
  glWindowPos3i := GLGetProcAddress('glWindowPos3i');
  glWindowPos3iv := GLGetProcAddress('glWindowPos3iv');
  glWindowPos3s := GLGetProcAddress('glWindowPos3s');
  glWindowPos3sv := GLGetProcAddress('glWindowPos3sv');
  glGenQueries := GLGetProcAddress('glGenQueries');
  glDeleteQueries := GLGetProcAddress('glDeleteQueries');
  glIsQuery := GLGetProcAddress('glIsQuery');
  glBeginQuery := GLGetProcAddress('glBeginQuery');
  glEndQuery := GLGetProcAddress('glEndQuery');
  glGetQueryiv := GLGetProcAddress('glGetQueryiv');
  glGetQueryObjectiv := GLGetProcAddress('glGetQueryObjectiv');
  glGetQueryObjectuiv := GLGetProcAddress('glGetQueryObjectuiv');
  glBindBuffer := GLGetProcAddress('glBindBuffer');
  glDeleteBuffers := GLGetProcAddress('glDeleteBuffers');
  glGenBuffers := GLGetProcAddress('glGenBuffers');
  glIsBuffer := GLGetProcAddress('glIsBuffer');
  glBufferData := GLGetProcAddress('glBufferData');
  glBufferSubData := GLGetProcAddress('glBufferSubData');
  glGetBufferSubData := GLGetProcAddress('glGetBufferSubData');
  glMapBuffer := GLGetProcAddress('glMapBuffer');
  glUnmapBuffer := GLGetProcAddress('glUnmapBuffer');
  glGetBufferParameteriv := GLGetProcAddress('glGetBufferParameteriv');
  glGetBufferPointerv := GLGetProcAddress('glGetBufferPointerv');
  glBlendEquationSeparate := GLGetProcAddress('glBlendEquationSeparate');
  glDrawBuffers := GLGetProcAddress('glDrawBuffers');
  glStencilOpSeparate := GLGetProcAddress('glStencilOpSeparate');
  glStencilFuncSeparate := GLGetProcAddress('glStencilFuncSeparate');
  glStencilMaskSeparate := GLGetProcAddress('glStencilMaskSeparate');
  glAttachShader := GLGetProcAddress('glAttachShader');
  glBindAttribLocation := GLGetProcAddress('glBindAttribLocation');
  glCompileShader := GLGetProcAddress('glCompileShader');
  glCreateProgram := GLGetProcAddress('glCreateProgram');
  glCreateShader := GLGetProcAddress('glCreateShader');
  glDeleteProgram := GLGetProcAddress('glDeleteProgram');
  glDeleteShader := GLGetProcAddress('glDeleteShader');
  glDetachShader := GLGetProcAddress('glDetachShader');
  glDisableVertexAttribArray := GLGetProcAddress('glDisableVertexAttribArray');
  glEnableVertexAttribArray := GLGetProcAddress('glEnableVertexAttribArray');
  glGetActiveAttrib := GLGetProcAddress('glGetActiveAttrib');
  glGetActiveUniform := GLGetProcAddress('glGetActiveUniform');
  glGetAttachedShaders := GLGetProcAddress('glGetAttachedShaders');
  glGetAttribLocation := GLGetProcAddress('glGetAttribLocation');
  glGetProgramiv := GLGetProcAddress('glGetProgramiv');
  glGetProgramInfoLog := GLGetProcAddress('glGetProgramInfoLog');
  glGetShaderiv := GLGetProcAddress('glGetShaderiv');
  glGetShaderInfoLog := GLGetProcAddress('glGetShaderInfoLog');
  glGetShaderSource := GLGetProcAddress('glGetShaderSource');
  glGetUniformLocation := GLGetProcAddress('glGetUniformLocation');
  glGetUniformfv := GLGetProcAddress('glGetUniformfv');
  glGetUniformiv := GLGetProcAddress('glGetUniformiv');
  glGetVertexAttribdv := GLGetProcAddress('glGetVertexAttribdv');
  glGetVertexAttribfv := GLGetProcAddress('glGetVertexAttribfv');
  glGetVertexAttribiv := GLGetProcAddress('glGetVertexAttribiv');
  glGetVertexAttribPointerv := GLGetProcAddress('glGetVertexAttribPointerv');
  glIsProgram := GLGetProcAddress('glIsProgram');
  glIsShader := GLGetProcAddress('glIsShader');
  glLinkProgram := GLGetProcAddress('glLinkProgram');
  glShaderSource := GLGetProcAddress('glShaderSource');
  glUseProgram := GLGetProcAddress('glUseProgram');
  glUniform1f := GLGetProcAddress('glUniform1f');
  glUniform2f := GLGetProcAddress('glUniform2f');
  glUniform3f := GLGetProcAddress('glUniform3f');
  glUniform4f := GLGetProcAddress('glUniform4f');
  glUniform1i := GLGetProcAddress('glUniform1i');
  glUniform2i := GLGetProcAddress('glUniform2i');
  glUniform3i := GLGetProcAddress('glUniform3i');
  glUniform4i := GLGetProcAddress('glUniform4i');
  glUniform1fv := GLGetProcAddress('glUniform1fv');
  glUniform2fv := GLGetProcAddress('glUniform2fv');
  glUniform3fv := GLGetProcAddress('glUniform3fv');
  glUniform4fv := GLGetProcAddress('glUniform4fv');
  glUniform1iv := GLGetProcAddress('glUniform1iv');
  glUniform2iv := GLGetProcAddress('glUniform2iv');
  glUniform3iv := GLGetProcAddress('glUniform3iv');
  glUniform4iv := GLGetProcAddress('glUniform4iv');
  glUniformMatrix2fv := GLGetProcAddress('glUniformMatrix2fv');
  glUniformMatrix3fv := GLGetProcAddress('glUniformMatrix3fv');
  glUniformMatrix4fv := GLGetProcAddress('glUniformMatrix4fv');
  glValidateProgram := GLGetProcAddress('glValidateProgram');
  glVertexAttrib1d := GLGetProcAddress('glVertexAttrib1d');
  glVertexAttrib1dv := GLGetProcAddress('glVertexAttrib1dv');
  glVertexAttrib1f := GLGetProcAddress('glVertexAttrib1f');
  glVertexAttrib1fv := GLGetProcAddress('glVertexAttrib1fv');
  glVertexAttrib1s := GLGetProcAddress('glVertexAttrib1s');
  glVertexAttrib1sv := GLGetProcAddress('glVertexAttrib1sv');
  glVertexAttrib2d := GLGetProcAddress('glVertexAttrib2d');
  glVertexAttrib2dv := GLGetProcAddress('glVertexAttrib2dv');
  glVertexAttrib2f := GLGetProcAddress('glVertexAttrib2f');
  glVertexAttrib2fv := GLGetProcAddress('glVertexAttrib2fv');
  glVertexAttrib2s := GLGetProcAddress('glVertexAttrib2s');
  glVertexAttrib2sv := GLGetProcAddress('glVertexAttrib2sv');
  glVertexAttrib3d := GLGetProcAddress('glVertexAttrib3d');
  glVertexAttrib3dv := GLGetProcAddress('glVertexAttrib3dv');
  glVertexAttrib3f := GLGetProcAddress('glVertexAttrib3f');
  glVertexAttrib3fv := GLGetProcAddress('glVertexAttrib3fv');
  glVertexAttrib3s := GLGetProcAddress('glVertexAttrib3s');
  glVertexAttrib3sv := GLGetProcAddress('glVertexAttrib3sv');
  glVertexAttrib4Nbv := GLGetProcAddress('glVertexAttrib4Nbv');
  glVertexAttrib4Niv := GLGetProcAddress('glVertexAttrib4Niv');
  glVertexAttrib4Nsv := GLGetProcAddress('glVertexAttrib4Nsv');
  glVertexAttrib4Nub := GLGetProcAddress('glVertexAttrib4Nub');
  glVertexAttrib4Nubv := GLGetProcAddress('glVertexAttrib4Nubv');
  glVertexAttrib4Nuiv := GLGetProcAddress('glVertexAttrib4Nuiv');
  glVertexAttrib4Nusv := GLGetProcAddress('glVertexAttrib4Nusv');
  glVertexAttrib4bv := GLGetProcAddress('glVertexAttrib4bv');
  glVertexAttrib4d := GLGetProcAddress('glVertexAttrib4d');
  glVertexAttrib4dv := GLGetProcAddress('glVertexAttrib4dv');
  glVertexAttrib4f := GLGetProcAddress('glVertexAttrib4f');
  glVertexAttrib4fv := GLGetProcAddress('glVertexAttrib4fv');
  glVertexAttrib4iv := GLGetProcAddress('glVertexAttrib4iv');
  glVertexAttrib4s := GLGetProcAddress('glVertexAttrib4s');
  glVertexAttrib4sv := GLGetProcAddress('glVertexAttrib4sv');
  glVertexAttrib4ubv := GLGetProcAddress('glVertexAttrib4ubv');
  glVertexAttrib4uiv := GLGetProcAddress('glVertexAttrib4uiv');
  glVertexAttrib4usv := GLGetProcAddress('glVertexAttrib4usv');
  glVertexAttribPointer := GLGetProcAddress('glVertexAttribPointer');
  glUniformMatrix2x3fv := GLGetProcAddress('glUniformMatrix2x3fv');
  glUniformMatrix3x2fv := GLGetProcAddress('glUniformMatrix3x2fv');
  glUniformMatrix2x4fv := GLGetProcAddress('glUniformMatrix2x4fv');
  glUniformMatrix4x2fv := GLGetProcAddress('glUniformMatrix4x2fv');
  glUniformMatrix3x4fv := GLGetProcAddress('glUniformMatrix3x4fv');
  glUniformMatrix4x3fv := GLGetProcAddress('glUniformMatrix4x3fv');
  glVertexAttribI1i := GLGetProcAddress('glVertexAttribI1i');
  glVertexAttribI2i := GLGetProcAddress('glVertexAttribI2i');
  glVertexAttribI3i := GLGetProcAddress('glVertexAttribI3i');
  glVertexAttribI4i := GLGetProcAddress('glVertexAttribI4i');
  glVertexAttribI1ui := GLGetProcAddress('glVertexAttribI1ui');
  glVertexAttribI2ui := GLGetProcAddress('glVertexAttribI2ui');
  glVertexAttribI3ui := GLGetProcAddress('glVertexAttribI3ui');
  glVertexAttribI4ui := GLGetProcAddress('glVertexAttribI4ui');
  glVertexAttribI1iv := GLGetProcAddress('glVertexAttribI1iv');
  glVertexAttribI2iv := GLGetProcAddress('glVertexAttribI2iv');
  glVertexAttribI3iv := GLGetProcAddress('glVertexAttribI3iv');
  glVertexAttribI4iv := GLGetProcAddress('glVertexAttribI4iv');
  glVertexAttribI1uiv := GLGetProcAddress('glVertexAttribI1uiv');
  glVertexAttribI2uiv := GLGetProcAddress('glVertexAttribI2uiv');
  glVertexAttribI3uiv := GLGetProcAddress('glVertexAttribI3uiv');
  glVertexAttribI4uiv := GLGetProcAddress('glVertexAttribI4uiv');
  glVertexAttribI4bv := GLGetProcAddress('glVertexAttribI4bv');
  glVertexAttribI4sv := GLGetProcAddress('glVertexAttribI4sv');
  glVertexAttribI4ubv := GLGetProcAddress('glVertexAttribI4ubv');
  glVertexAttribI4usv := GLGetProcAddress('glVertexAttribI4usv');
  glVertexAttribIPointer := GLGetProcAddress('glVertexAttribIPointer');
  glGetVertexAttribIiv := GLGetProcAddress('glGetVertexAttribIiv');
  glGetVertexAttribIuiv := GLGetProcAddress('glGetVertexAttribIuiv');
  glUniform1ui := GLGetProcAddress('glUniform1ui');
  glUniform2ui := GLGetProcAddress('glUniform2ui');
  glUniform3ui := GLGetProcAddress('glUniform3ui');
  glUniform4ui := GLGetProcAddress('glUniform4ui');
  glUniform1uiv := GLGetProcAddress('glUniform1uiv');
  glUniform2uiv := GLGetProcAddress('glUniform2uiv');
  glUniform3uiv := GLGetProcAddress('glUniform3uiv');
  glUniform4uiv := GLGetProcAddress('glUniform4uiv');
  glGetUniformuiv := GLGetProcAddress('glGetUniformuiv');
  glBindFragDataLocation := GLGetProcAddress('glBindFragDataLocation');
  glGetFragDataLocation := GLGetProcAddress('glGetFragDataLocation');
  glBeginConditionalRender := GLGetProcAddress('glBeginConditionalRender');
  glEndConditionalRender := GLGetProcAddress('glEndConditionalRender');
  glClampColor := GLGetProcAddress('glClampColor');
  glTexParameterIiv := GLGetProcAddress('glTexParameterIiv');
  glTexParameterIuiv := GLGetProcAddress('glTexParameterIuiv');
  glGetTexParameterIiv := GLGetProcAddress('glGetTexParameterIiv');
  glGetTexParameterIuiv := GLGetProcAddress('glGetTexParameterIuiv');
  glColorMaski := GLGetProcAddress('glColorMaski');
  glGetBooleani_v := GLGetProcAddress('glGetBooleani_v');
  glGetIntegeri_v := GLGetProcAddress('glGetIntegeri_v');
  glEnablei := GLGetProcAddress('glEnablei');
  glDisablei := GLGetProcAddress('glDisablei');
  glIsEnabledi := GLGetProcAddress('glIsEnabledi');
  glBindBufferRange := GLGetProcAddress('glBindBufferRange');
  glBindBufferBase := GLGetProcAddress('glBindBufferBase');
  glBeginTransformFeedback := GLGetProcAddress('glBeginTransformFeedback');
  glEndTransformFeedback := GLGetProcAddress('glEndTransformFeedback');
  glTransformFeedbackVaryings := GLGetProcAddress('glTransformFeedbackVaryings');
  glGetTransformFeedbackVarying := GLGetProcAddress('glGetTransformFeedbackVarying');
  glClearBufferiv := GLGetProcAddress('glClearBufferiv');
  glClearBufferuiv := GLGetProcAddress('glClearBufferuiv');
  glClearBufferfv := GLGetProcAddress('glClearBufferfv');
  glClearBufferfi := GLGetProcAddress('glClearBufferfi');
  glGetStringi := GLGetProcAddress('glGetStringi');
  glDrawArraysInstanced := GLGetProcAddress('glDrawArraysInstanced');
  glDrawElementsInstanced := GLGetProcAddress('glDrawElementsInstanced');
  glTexBuffer := GLGetProcAddress('glTexBuffer');
  glPrimitiveRestartIndex := GLGetProcAddress('glPrimitiveRestartIndex');
  glGetInteger64i_v := GLGetProcAddress('glGetInteger64i_v');
  glGetBufferParameteri64v := GLGetProcAddress('glGetBufferParameteri64v');
  glProgramParameteri := GLGetProcAddress('glProgramParameteri');
  glFramebufferTexture := GLGetProcAddress('glFramebufferTexture');
  glVertexAttribDivisor := GLGetProcAddress('glVertexAttribDivisor');
  glBlendEquationi := GLGetProcAddress('glBlendEquationi');
  glBlendEquationSeparatei := GLGetProcAddress('glBlendEquationSeparatei');
  glBlendFunci := GLGetProcAddress('glBlendFunci');
  glBlendFuncSeparatei := GLGetProcAddress('glBlendFuncSeparatei');
  glMinSampleShading := GLGetProcAddress('glMinSampleShading');
  gluNurbsCallbackDataEXT := GLGetProcAddress('gluNurbsCallbackDataEXT');
  gluNewNurbsTessellatorEXT := GLGetProcAddress('gluNewNurbsTessellatorEXT');
  gluDeleteNurbsTessellatorEXT := GLGetProcAddress('gluDeleteNurbsTessellatorEXT');
  glActiveTextureARB := GLGetProcAddress('glActiveTextureARB');
  glClientActiveTextureARB := GLGetProcAddress('glClientActiveTextureARB');
  glMultiTexCoord1dARB := GLGetProcAddress('glMultiTexCoord1dARB');
  glMultiTexCoord1dVARB := GLGetProcAddress('glMultiTexCoord1dVARB');
  glMultiTexCoord1fARB := GLGetProcAddress('glMultiTexCoord1fARB');
  glMultiTexCoord1fVARB := GLGetProcAddress('glMultiTexCoord1fVARB');
  glMultiTexCoord1iARB := GLGetProcAddress('glMultiTexCoord1iARB');
  glMultiTexCoord1iVARB := GLGetProcAddress('glMultiTexCoord1iVARB');
  glMultiTexCoord1sARB := GLGetProcAddress('glMultiTexCoord1sARB');
  glMultiTexCoord1sVARB := GLGetProcAddress('glMultiTexCoord1sVARB');
  glMultiTexCoord2dARB := GLGetProcAddress('glMultiTexCoord2dARB');
  glMultiTexCoord2dvARB := GLGetProcAddress('glMultiTexCoord2dvARB');
  glMultiTexCoord2fARB := GLGetProcAddress('glMultiTexCoord2fARB');
  glMultiTexCoord2fvARB := GLGetProcAddress('glMultiTexCoord2fvARB');
  glMultiTexCoord2iARB := GLGetProcAddress('glMultiTexCoord2iARB');
  glMultiTexCoord2ivARB := GLGetProcAddress('glMultiTexCoord2ivARB');
  glMultiTexCoord2sARB := GLGetProcAddress('glMultiTexCoord2sARB');
  glMultiTexCoord2svARB := GLGetProcAddress('glMultiTexCoord2svARB');
  glMultiTexCoord3dARB := GLGetProcAddress('glMultiTexCoord3dARB');
  glMultiTexCoord3dvARB := GLGetProcAddress('glMultiTexCoord3dvARB');
  glMultiTexCoord3fARB := GLGetProcAddress('glMultiTexCoord3fARB');
  glMultiTexCoord3fvARB := GLGetProcAddress('glMultiTexCoord3fvARB');
  glMultiTexCoord3iARB := GLGetProcAddress('glMultiTexCoord3iARB');
  glMultiTexCoord3ivARB := GLGetProcAddress('glMultiTexCoord3ivARB');
  glMultiTexCoord3sARB := GLGetProcAddress('glMultiTexCoord3sARB');
  glMultiTexCoord3svARB := GLGetProcAddress('glMultiTexCoord3svARB');
  glMultiTexCoord4dARB := GLGetProcAddress('glMultiTexCoord4dARB');
  glMultiTexCoord4dvARB := GLGetProcAddress('glMultiTexCoord4dvARB');
  glMultiTexCoord4fARB := GLGetProcAddress('glMultiTexCoord4fARB');
  glMultiTexCoord4fvARB := GLGetProcAddress('glMultiTexCoord4fvARB');
  glMultiTexCoord4iARB := GLGetProcAddress('glMultiTexCoord4iARB');
  glMultiTexCoord4ivARB := GLGetProcAddress('glMultiTexCoord4ivARB');
  glMultiTexCoord4sARB := GLGetProcAddress('glMultiTexCoord4sARB');
  glMultiTexCoord4svARB := GLGetProcAddress('glMultiTexCoord4svARB');
  glLoadTransposeMatrixfARB := GLGetProcAddress('glLoadTransposeMatrixfARB');
  glLoadTransposeMatrixdARB := GLGetProcAddress('glLoadTransposeMatrixdARB');
  glMultTransposeMatrixfARB := GLGetProcAddress('glMultTransposeMatrixfARB');
  glMultTransposeMatrixdARB := GLGetProcAddress('glMultTransposeMatrixdARB');
  glSampleCoverageARB := GLGetProcAddress('glSampleCoverageARB');
  glCompressedTexImage3DARB := GLGetProcAddress('glCompressedTexImage3DARB');
  glCompressedTexImage2DARB := GLGetProcAddress('glCompressedTexImage2DARB');
  glCompressedTexImage1DARB := GLGetProcAddress('glCompressedTexImage1DARB');
  glCompressedTexSubImage3DARB := GLGetProcAddress('glCompressedTexSubImage3DARB');
  glCompressedTexSubImage2DARB := GLGetProcAddress('glCompressedTexSubImage2DARB');
  glCompressedTexSubImage1DARB := GLGetProcAddress('glCompressedTexSubImage1DARB');
  glGetCompressedTexImageARB := GLGetProcAddress('glGetCompressedTexImageARB');
  glPointParameterfARB := GLGetProcAddress('glPointParameterfARB');
  glPointParameterfvARB := GLGetProcAddress('glPointParameterfvARB');
  glWeightbvARB := GLGetProcAddress('glWeightbvARB');
  glWeightsvARB := GLGetProcAddress('glWeightsvARB');
  glWeightivARB := GLGetProcAddress('glWeightivARB');
  glWeightfvARB := GLGetProcAddress('glWeightfvARB');
  glWeightdvARB := GLGetProcAddress('glWeightdvARB');
  glWeightubvARB := GLGetProcAddress('glWeightubvARB');
  glWeightusvARB := GLGetProcAddress('glWeightusvARB');
  glWeightuivARB := GLGetProcAddress('glWeightuivARB');
  glWeightPointerARB := GLGetProcAddress('glWeightPointerARB');
  glVertexBlendARB := GLGetProcAddress('glVertexBlendARB');
  glCurrentPaletteMatrixARB := GLGetProcAddress('glCurrentPaletteMatrixARB');
  glMatrixIndexubvARB := GLGetProcAddress('glMatrixIndexubvARB');
  glMatrixIndexusvARB := GLGetProcAddress('glMatrixIndexusvARB');
  glMatrixIndexuivARB := GLGetProcAddress('glMatrixIndexuivARB');
  glMatrixIndexPointerARB := GLGetProcAddress('glMatrixIndexPointerARB');
  glWindowPos2dARB := GLGetProcAddress('glWindowPos2dARB');
  glWindowPos2dvARB := GLGetProcAddress('glWindowPos2dvARB');
  glWindowPos2fARB := GLGetProcAddress('glWindowPos2fARB');
  glWindowPos2fvARB := GLGetProcAddress('glWindowPos2fvARB');
  glWindowPos2iARB := GLGetProcAddress('glWindowPos2iARB');
  glWindowPos2ivARB := GLGetProcAddress('glWindowPos2ivARB');
  glWindowPos2sARB := GLGetProcAddress('glWindowPos2sARB');
  glWindowPos2svARB := GLGetProcAddress('glWindowPos2svARB');
  glWindowPos3dARB := GLGetProcAddress('glWindowPos3dARB');
  glWindowPos3dvARB := GLGetProcAddress('glWindowPos3dvARB');
  glWindowPos3fARB := GLGetProcAddress('glWindowPos3fARB');
  glWindowPos3fvARB := GLGetProcAddress('glWindowPos3fvARB');
  glWindowPos3iARB := GLGetProcAddress('glWindowPos3iARB');
  glWindowPos3ivARB := GLGetProcAddress('glWindowPos3ivARB');
  glWindowPos3sARB := GLGetProcAddress('glWindowPos3sARB');
  glWindowPos3svARB := GLGetProcAddress('glWindowPos3svARB');
  glVertexAttrib1dARB := GLGetProcAddress('glVertexAttrib1dARB');
  glVertexAttrib1dvARB := GLGetProcAddress('glVertexAttrib1dvARB');
  glVertexAttrib1fARB := GLGetProcAddress('glVertexAttrib1fARB');
  glVertexAttrib1fvARB := GLGetProcAddress('glVertexAttrib1fvARB');
  glVertexAttrib1sARB := GLGetProcAddress('glVertexAttrib1sARB');
  glVertexAttrib1svARB := GLGetProcAddress('glVertexAttrib1svARB');
  glVertexAttrib2dARB := GLGetProcAddress('glVertexAttrib2dARB');
  glVertexAttrib2dvARB := GLGetProcAddress('glVertexAttrib2dvARB');
  glVertexAttrib2fARB := GLGetProcAddress('glVertexAttrib2fARB');
  glVertexAttrib2fvARB := GLGetProcAddress('glVertexAttrib2fvARB');
  glVertexAttrib2sARB := GLGetProcAddress('glVertexAttrib2sARB');
  glVertexAttrib2svARB := GLGetProcAddress('glVertexAttrib2svARB');
  glVertexAttrib3dARB := GLGetProcAddress('glVertexAttrib3dARB');
  glVertexAttrib3dvARB := GLGetProcAddress('glVertexAttrib3dvARB');
  glVertexAttrib3fARB := GLGetProcAddress('glVertexAttrib3fARB');
  glVertexAttrib3fvARB := GLGetProcAddress('glVertexAttrib3fvARB');
  glVertexAttrib3sARB := GLGetProcAddress('glVertexAttrib3sARB');
  glVertexAttrib3svARB := GLGetProcAddress('glVertexAttrib3svARB');
  glVertexAttrib4NbvARB := GLGetProcAddress('glVertexAttrib4NbvARB');
  glVertexAttrib4NivARB := GLGetProcAddress('glVertexAttrib4NivARB');
  glVertexAttrib4NsvARB := GLGetProcAddress('glVertexAttrib4NsvARB');
  glVertexAttrib4NubARB := GLGetProcAddress('glVertexAttrib4NubARB');
  glVertexAttrib4NubvARB := GLGetProcAddress('glVertexAttrib4NubvARB');
  glVertexAttrib4NuivARB := GLGetProcAddress('glVertexAttrib4NuivARB');
  glVertexAttrib4NusvARB := GLGetProcAddress('glVertexAttrib4NusvARB');
  glVertexAttrib4bvARB := GLGetProcAddress('glVertexAttrib4bvARB');
  glVertexAttrib4dARB := GLGetProcAddress('glVertexAttrib4dARB');
  glVertexAttrib4dvARB := GLGetProcAddress('glVertexAttrib4dvARB');
  glVertexAttrib4fARB := GLGetProcAddress('glVertexAttrib4fARB');
  glVertexAttrib4fvARB := GLGetProcAddress('glVertexAttrib4fvARB');
  glVertexAttrib4ivARB := GLGetProcAddress('glVertexAttrib4ivARB');
  glVertexAttrib4sARB := GLGetProcAddress('glVertexAttrib4sARB');
  glVertexAttrib4svARB := GLGetProcAddress('glVertexAttrib4svARB');
  glVertexAttrib4ubvARB := GLGetProcAddress('glVertexAttrib4ubvARB');
  glVertexAttrib4uivARB := GLGetProcAddress('glVertexAttrib4uivARB');
  glVertexAttrib4usvARB := GLGetProcAddress('glVertexAttrib4usvARB');
  glVertexAttribPointerARB := GLGetProcAddress('glVertexAttribPointerARB');
  glEnableVertexAttribArrayARB := GLGetProcAddress('glEnableVertexAttribArrayARB');
  glDisableVertexAttribArrayARB := GLGetProcAddress('glDisableVertexAttribArrayARB');
  glProgramStringARB := GLGetProcAddress('glProgramStringARB');
  glBindProgramARB := GLGetProcAddress('glBindProgramARB');
  glDeleteProgramsARB := GLGetProcAddress('glDeleteProgramsARB');
  glGenProgramsARB := GLGetProcAddress('glGenProgramsARB');
  glProgramEnvParameter4dARB := GLGetProcAddress('glProgramEnvParameter4dARB');
  glProgramEnvParameter4dvARB := GLGetProcAddress('glProgramEnvParameter4dvARB');
  glProgramEnvParameter4fARB := GLGetProcAddress('glProgramEnvParameter4fARB');
  glProgramEnvParameter4fvARB := GLGetProcAddress('glProgramEnvParameter4fvARB');
  glProgramLocalParameter4dARB := GLGetProcAddress('glProgramLocalParameter4dARB');
  glProgramLocalParameter4dvARB := GLGetProcAddress('glProgramLocalParameter4dvARB');
  glProgramLocalParameter4fARB := GLGetProcAddress('glProgramLocalParameter4fARB');
  glProgramLocalParameter4fvARB := GLGetProcAddress('glProgramLocalParameter4fvARB');
  glGetProgramEnvParameterdvARB := GLGetProcAddress('glGetProgramEnvParameterdvARB');
  glGetProgramEnvParameterfvARB := GLGetProcAddress('glGetProgramEnvParameterfvARB');
  glGetProgramLocalParameterdvARB := GLGetProcAddress('glGetProgramLocalParameterdvARB');
  glGetProgramLocalParameterfvARB := GLGetProcAddress('glGetProgramLocalParameterfvARB');
  glGetProgramivARB := GLGetProcAddress('glGetProgramivARB');
  glGetProgramStringARB := GLGetProcAddress('glGetProgramStringARB');
  glGetVertexAttribdvARB := GLGetProcAddress('glGetVertexAttribdvARB');
  glGetVertexAttribfvARB := GLGetProcAddress('glGetVertexAttribfvARB');
  glGetVertexAttribivARB := GLGetProcAddress('glGetVertexAttribivARB');
  glGetVertexAttribPointervARB := GLGetProcAddress('glGetVertexAttribPointervARB');
  glIsProgramARB := GLGetProcAddress('glIsProgramARB');
  glBindBufferARB := GLGetProcAddress('glBindBufferARB');
  glDeleteBuffersARB := GLGetProcAddress('glDeleteBuffersARB');
  glGenBuffersARB := GLGetProcAddress('glGenBuffersARB');
  glIsBufferARB := GLGetProcAddress('glIsBufferARB');
  glBufferDataARB := GLGetProcAddress('glBufferDataARB');
  glBufferSubDataARB := GLGetProcAddress('glBufferSubDataARB');
  glGetBufferSubDataARB := GLGetProcAddress('glGetBufferSubDataARB');
  glMapBufferARB := GLGetProcAddress('glMapBufferARB');
  glUnmapBufferARB := GLGetProcAddress('glUnmapBufferARB');
  glGetBufferParameterivARB := GLGetProcAddress('glGetBufferParameterivARB');
  glGetBufferPointervARB := GLGetProcAddress('glGetBufferPointervARB');
  glGenQueriesARB := GLGetProcAddress('glGenQueriesARB');
  glDeleteQueriesARB := GLGetProcAddress('glDeleteQueriesARB');
  glIsQueryARB := GLGetProcAddress('glIsQueryARB');
  glBeginQueryARB := GLGetProcAddress('glBeginQueryARB');
  glEndQueryARB := GLGetProcAddress('glEndQueryARB');
  glGetQueryivARB := GLGetProcAddress('glGetQueryivARB');
  glGetQueryObjectivARB := GLGetProcAddress('glGetQueryObjectivARB');
  glGetQueryObjectuivARB := GLGetProcAddress('glGetQueryObjectuivARB');
  glDeleteObjectARB := GLGetProcAddress('glDeleteObjectARB');
  glGetHandleARB := GLGetProcAddress('glGetHandleARB');
  glDetachObjectARB := GLGetProcAddress('glDetachObjectARB');
  glCreateShaderObjectARB := GLGetProcAddress('glCreateShaderObjectARB');
  glShaderSourceARB := GLGetProcAddress('glShaderSourceARB');
  glCompileShaderARB := GLGetProcAddress('glCompileShaderARB');
  glCreateProgramObjectARB := GLGetProcAddress('glCreateProgramObjectARB');
  glAttachObjectARB := GLGetProcAddress('glAttachObjectARB');
  glLinkProgramARB := GLGetProcAddress('glLinkProgramARB');
  glUseProgramObjectARB := GLGetProcAddress('glUseProgramObjectARB');
  glValidateProgramARB := GLGetProcAddress('glValidateProgramARB');
  glUniform1fARB := GLGetProcAddress('glUniform1fARB');
  glUniform2fARB := GLGetProcAddress('glUniform2fARB');
  glUniform3fARB := GLGetProcAddress('glUniform3fARB');
  glUniform4fARB := GLGetProcAddress('glUniform4fARB');
  glUniform1iARB := GLGetProcAddress('glUniform1iARB');
  glUniform2iARB := GLGetProcAddress('glUniform2iARB');
  glUniform3iARB := GLGetProcAddress('glUniform3iARB');
  glUniform4iARB := GLGetProcAddress('glUniform4iARB');
  glUniform1fvARB := GLGetProcAddress('glUniform1fvARB');
  glUniform2fvARB := GLGetProcAddress('glUniform2fvARB');
  glUniform3fvARB := GLGetProcAddress('glUniform3fvARB');
  glUniform4fvARB := GLGetProcAddress('glUniform4fvARB');
  glUniform1ivARB := GLGetProcAddress('glUniform1ivARB');
  glUniform2ivARB := GLGetProcAddress('glUniform2ivARB');
  glUniform3ivARB := GLGetProcAddress('glUniform3ivARB');
  glUniform4ivARB := GLGetProcAddress('glUniform4ivARB');
  glUniformMatrix2fvARB := GLGetProcAddress('glUniformMatrix2fvARB');
  glUniformMatrix3fvARB := GLGetProcAddress('glUniformMatrix3fvARB');
  glUniformMatrix4fvARB := GLGetProcAddress('glUniformMatrix4fvARB');
  glGetObjectParameterfvARB := GLGetProcAddress('glGetObjectParameterfvARB');
  glGetObjectParameterivARB := GLGetProcAddress('glGetObjectParameterivARB');
  glGetInfoLogARB := GLGetProcAddress('glGetInfoLogARB');
  glGetAttachedObjectsARB := GLGetProcAddress('glGetAttachedObjectsARB');
  glGetUniformLocationARB := GLGetProcAddress('glGetUniformLocationARB');
  glGetActiveUniformARB := GLGetProcAddress('glGetActiveUniformARB');
  glGetUniformfvARB := GLGetProcAddress('glGetUniformfvARB');
  glGetUniformivARB := GLGetProcAddress('glGetUniformivARB');
  glGetShaderSourceARB := GLGetProcAddress('glGetShaderSourceARB');
  glBindAttribLocationARB := GLGetProcAddress('glBindAttribLocationARB');
  glGetActiveAttribARB := GLGetProcAddress('glGetActiveAttribARB');
  glGetAttribLocationARB := GLGetProcAddress('glGetAttribLocationARB');
  glDrawBuffersARB := GLGetProcAddress('glDrawBuffersARB');
  glClampColorARB := GLGetProcAddress('glClampColorARB');
  glDrawArraysInstancedARB := GLGetProcAddress('glDrawArraysInstancedARB');
  glDrawElementsInstancedARB := GLGetProcAddress('glDrawElementsInstancedARB');
  glIsRenderbuffer := GLGetProcAddress('glIsRenderbuffer');
  glBindRenderbuffer := GLGetProcAddress('glBindRenderbuffer');
  glDeleteRenderbuffers := GLGetProcAddress('glDeleteRenderbuffers');
  glGenRenderbuffers := GLGetProcAddress('glGenRenderbuffers');
  glRenderbufferStorage := GLGetProcAddress('glRenderbufferStorage');
  glRenderbufferStorageMultisample := GLGetProcAddress('glRenderbufferStorageMultisample');
  glGetRenderbufferParameteriv := GLGetProcAddress('glGetRenderbufferParameteriv');
  glIsFramebuffer := GLGetProcAddress('glIsFramebuffer');
  glBindFramebuffer := GLGetProcAddress('glBindFramebuffer');
  glDeleteFramebuffers := GLGetProcAddress('glDeleteFramebuffers');
  glGenFramebuffers := GLGetProcAddress('glGenFramebuffers');
  glCheckFramebufferStatus := GLGetProcAddress('glCheckFramebufferStatus');
  glFramebufferTexture1D := GLGetProcAddress('glFramebufferTexture1D');
  glFramebufferTexture2D := GLGetProcAddress('glFramebufferTexture2D');
  glFramebufferTexture3D := GLGetProcAddress('glFramebufferTexture3D');
  glFramebufferTextureLayer := GLGetProcAddress('glFramebufferTextureLayer');
  glFramebufferRenderbuffer := GLGetProcAddress('glFramebufferRenderbuffer');
  glGetFramebufferAttachmentParameteriv := GLGetProcAddress('glGetFramebufferAttachmentParameteriv');
  glBlitFramebuffer := GLGetProcAddress('glBlitFramebuffer');
  glGenerateMipmap := GLGetProcAddress('glGenerateMipmap');
  glProgramParameteriARB := GLGetProcAddress('glProgramParameteriARB');
  glFramebufferTextureARB := GLGetProcAddress('glFramebufferTextureARB');
  glFramebufferTextureLayerARB := GLGetProcAddress('glFramebufferTextureLayerARB');
  glFramebufferTextureFaceARB := GLGetProcAddress('glFramebufferTextureFaceARB');
  glVertexAttribDivisorARB := GLGetProcAddress('glVertexAttribDivisorARB');
  glMapBufferRange := GLGetProcAddress('glMapBufferRange');
  glFlushMappedBufferRange := GLGetProcAddress('glFlushMappedBufferRange');
  glTexBufferARB := GLGetProcAddress('glTexBufferARB');
  glBindVertexArray := GLGetProcAddress('glBindVertexArray');
  glDeleteVertexArrays := GLGetProcAddress('glDeleteVertexArrays');
  glGenVertexArrays := GLGetProcAddress('glGenVertexArrays');
  glIsVertexArray := GLGetProcAddress('glIsVertexArray');
  glGetUniformIndices := GLGetProcAddress('glGetUniformIndices');
  glGetActiveUniformsiv := GLGetProcAddress('glGetActiveUniformsiv');
  glGetActiveUniformName := GLGetProcAddress('glGetActiveUniformName');
  glGetUniformBlockIndex := GLGetProcAddress('glGetUniformBlockIndex');
  glGetActiveUniformBlockiv := GLGetProcAddress('glGetActiveUniformBlockiv');
  glGetActiveUniformBlockName := GLGetProcAddress('glGetActiveUniformBlockName');
  glUniformBlockBinding := GLGetProcAddress('glUniformBlockBinding');
  glCopyBufferSubData := GLGetProcAddress('glCopyBufferSubData');
  glDrawElementsBaseVertex := GLGetProcAddress('glDrawElementsBaseVertex');
  glDrawRangeElementsBaseVertex := GLGetProcAddress('glDrawRangeElementsBaseVertex');
  glDrawElementsInstancedBaseVertex := GLGetProcAddress('glDrawElementsInstancedBaseVertex');
  glMultiDrawElementsBaseVertex := GLGetProcAddress('glMultiDrawElementsBaseVertex');
  glProvokingVertex := GLGetProcAddress('glProvokingVertex');
  glFenceSync := GLGetProcAddress('glFenceSync');
  glIsSync := GLGetProcAddress('glIsSync');
  glDeleteSync := GLGetProcAddress('glDeleteSync');
  glClientWaitSync := GLGetProcAddress('glClientWaitSync');
  glWaitSync := GLGetProcAddress('glWaitSync');
  glGetInteger64v := GLGetProcAddress('glGetInteger64v');
  glGetSynciv := GLGetProcAddress('glGetSynciv');
  glTexImage2DMultisample := GLGetProcAddress('glTexImage2DMultisample');
  glTexImage3DMultisample := GLGetProcAddress('glTexImage3DMultisample');
  glGetMultisamplefv := GLGetProcAddress('glGetMultisamplefv');
  glSampleMaski := GLGetProcAddress('glSampleMaski');
  glBlendEquationiARB := GLGetProcAddress('glBlendEquationiARB');
  glBlendEquationSeparateiARB := GLGetProcAddress('glBlendEquationSeparateiARB');
  glBlendFunciARB := GLGetProcAddress('glBlendFunciARB');
  glBlendFuncSeparateiARB := GLGetProcAddress('glBlendFuncSeparateiARB');
  glMinSampleShadingARB := GLGetProcAddress('glMinSampleShadingARB');
  glBindFragDataLocationIndexed := GLGetProcAddress('glBindFragDataLocationIndexed');
  glGetFragDataIndex := GLGetProcAddress('glGetFragDataIndex');
  glGenSamplers := GLGetProcAddress('glGenSamplers');
  glDeleteSamplers := GLGetProcAddress('glDeleteSamplers');
  glIsSampler := GLGetProcAddress('glIsSampler');
  glBindSampler := GLGetProcAddress('glBindSampler');
  glSamplerParameteri := GLGetProcAddress('glSamplerParameteri');
  glSamplerParameteriv := GLGetProcAddress('glSamplerParameteriv');
  glSamplerParameterf := GLGetProcAddress('glSamplerParameterf');
  glSamplerParameterfv := GLGetProcAddress('glSamplerParameterfv');
  glSamplerParameterIiv := GLGetProcAddress('glSamplerParameterIiv');
  glSamplerParameterIuiv := GLGetProcAddress('glSamplerParameterIuiv');
  glGetSamplerParameteriv := GLGetProcAddress('glGetSamplerParameteriv');
  glGetSamplerParameterIiv := GLGetProcAddress('glGetSamplerParameterIiv');
  glGetSamplerParameterfv := GLGetProcAddress('glGetSamplerParameterfv');
  glGetSamplerParameterIfv := GLGetProcAddress('glGetSamplerParameterIfv');
  glQueryCounter := GLGetProcAddress('glQueryCounter');
  glGetQueryObjecti64v := GLGetProcAddress('glGetQueryObjecti64v');
  glGetQueryObjectui64v := GLGetProcAddress('glGetQueryObjectui64v');
  glVertexP2ui := GLGetProcAddress('glVertexP2ui');
  glVertexP2uiv := GLGetProcAddress('glVertexP2uiv');
  glVertexP3ui := GLGetProcAddress('glVertexP3ui');
  glVertexP3uiv := GLGetProcAddress('glVertexP3uiv');
  glVertexP4ui := GLGetProcAddress('glVertexP4ui');
  glVertexP4uiv := GLGetProcAddress('glVertexP4uiv');
  glTexCoordP1ui := GLGetProcAddress('glTexCoordP1ui');
  glTexCoordP1uiv := GLGetProcAddress('glTexCoordP1uiv');
  glTexCoordP2ui := GLGetProcAddress('glTexCoordP2ui');
  glTexCoordP2uiv := GLGetProcAddress('glTexCoordP2uiv');
  glTexCoordP3ui := GLGetProcAddress('glTexCoordP3ui');
  glTexCoordP3uiv := GLGetProcAddress('glTexCoordP3uiv');
  glTexCoordP4ui := GLGetProcAddress('glTexCoordP4ui');
  glTexCoordP4uiv := GLGetProcAddress('glTexCoordP4uiv');
  glMultiTexCoordP1ui := GLGetProcAddress('glMultiTexCoordP1ui');
  glMultiTexCoordP1uiv := GLGetProcAddress('glMultiTexCoordP1uiv');
  glMultiTexCoordP2ui := GLGetProcAddress('glMultiTexCoordP2ui');
  glMultiTexCoordP2uiv := GLGetProcAddress('glMultiTexCoordP2uiv');
  glMultiTexCoordP3ui := GLGetProcAddress('glMultiTexCoordP3ui');
  glMultiTexCoordP3uiv := GLGetProcAddress('glMultiTexCoordP3uiv');
  glMultiTexCoordP4ui := GLGetProcAddress('glMultiTexCoordP4ui');
  glMultiTexCoordP4uiv := GLGetProcAddress('glMultiTexCoordP4uiv');
  glNormalP3ui := GLGetProcAddress('glNormalP3ui');
  glNormalP3uiv := GLGetProcAddress('glNormalP3uiv');
  glColorP3ui := GLGetProcAddress('glColorP3ui');
  glColorP3uiv := GLGetProcAddress('glColorP3uiv');
  glColorP4ui := GLGetProcAddress('glColorP4ui');
  glColorP4uiv := GLGetProcAddress('glColorP4uiv');
  glSecondaryColorP3ui := GLGetProcAddress('glSecondaryColorP3ui');
  glSecondaryColorP3uiv := GLGetProcAddress('glSecondaryColorP3uiv');
  glVertexAttribP1ui := GLGetProcAddress('glVertexAttribP1ui');
  glVertexAttribP1uiv := GLGetProcAddress('glVertexAttribP1uiv');
  glVertexAttribP2ui := GLGetProcAddress('glVertexAttribP2ui');
  glVertexAttribP2uiv := GLGetProcAddress('glVertexAttribP2uiv');
  glVertexAttribP3ui := GLGetProcAddress('glVertexAttribP3ui');
  glVertexAttribP3uiv := GLGetProcAddress('glVertexAttribP3uiv');
  glVertexAttribP4ui := GLGetProcAddress('glVertexAttribP4ui');
  glVertexAttribP4uiv := GLGetProcAddress('glVertexAttribP4uiv');
  glDrawArraysIndirect := GLGetProcAddress('glDrawArraysIndirect');
  glDrawElementsIndirect := GLGetProcAddress('glDrawElementsIndirect');
  glUniform1d := GLGetProcAddress('glUniform1d');
  glUniform2d := GLGetProcAddress('glUniform2d');
  glUniform3d := GLGetProcAddress('glUniform3d');
  glUniform4d := GLGetProcAddress('glUniform4d');
  glUniform1dv := GLGetProcAddress('glUniform1dv');
  glUniform2dv := GLGetProcAddress('glUniform2dv');
  glUniform3dv := GLGetProcAddress('glUniform3dv');
  glUniform4dv := GLGetProcAddress('glUniform4dv');
  glUniformMatrix2dv := GLGetProcAddress('glUniformMatrix2dv');
  glUniformMatrix3dv := GLGetProcAddress('glUniformMatrix3dv');
  glUniformMatrix4dv := GLGetProcAddress('glUniformMatrix4dv');
  glUniformMatrix2x3dv := GLGetProcAddress('glUniformMatrix2x3dv');
  glUniformMatrix2x4dv := GLGetProcAddress('glUniformMatrix2x4dv');
  glUniformMatrix3x2dv := GLGetProcAddress('glUniformMatrix3x2dv');
  glUniformMatrix3x4dv := GLGetProcAddress('glUniformMatrix3x4dv');
  glUniformMatrix4x2dv := GLGetProcAddress('glUniformMatrix4x2dv');
  glUniformMatrix4x3dv := GLGetProcAddress('glUniformMatrix4x3dv');
  glGetUniformdv := GLGetProcAddress('glGetUniformdv');
  glProgramUniform1dEXT := GLGetProcAddress('glProgramUniform1dEXT');
  glProgramUniform2dEXT := GLGetProcAddress('glProgramUniform2dEXT');
  glProgramUniform3dEXT := GLGetProcAddress('glProgramUniform3dEXT');
  glProgramUniform4dEXT := GLGetProcAddress('glProgramUniform4dEXT');
  glProgramUniform1dvEXT := GLGetProcAddress('glProgramUniform1dvEXT');
  glProgramUniform2dvEXT := GLGetProcAddress('glProgramUniform2dvEXT');
  glProgramUniform3dvEXT := GLGetProcAddress('glProgramUniform3dvEXT');
  glProgramUniform4dvEXT := GLGetProcAddress('glProgramUniform4dvEXT');
  glProgramUniformMatrix2dvEXT := GLGetProcAddress('glProgramUniformMatrix2dvEXT');
  glProgramUniformMatrix3dvEXT := GLGetProcAddress('glProgramUniformMatrix3dvEXT');
  glProgramUniformMatrix4dvEXT := GLGetProcAddress('glProgramUniformMatrix4dvEXT');
  glProgramUniformMatrix2x3dvEXT := GLGetProcAddress('glProgramUniformMatrix2x3dvEXT');
  glProgramUniformMatrix2x4dvEXT := GLGetProcAddress('glProgramUniformMatrix2x4dvEXT');
  glProgramUniformMatrix3x2dvEXT := GLGetProcAddress('glProgramUniformMatrix3x2dvEXT');
  glProgramUniformMatrix3x4dvEXT := GLGetProcAddress('glProgramUniformMatrix3x4dvEXT');
  glProgramUniformMatrix4x2dvEXT := GLGetProcAddress('glProgramUniformMatrix4x2dvEXT');
  glProgramUniformMatrix4x3dvEXT := GLGetProcAddress('glProgramUniformMatrix4x3dvEXT');
  glGetSubroutineUniformLocation := GLGetProcAddress('glGetSubroutineUniformLocation');
  glGetSubroutineIndex := GLGetProcAddress('glGetSubroutineIndex');
  glGetActiveSubroutineUniformiv := GLGetProcAddress('glGetActiveSubroutineUniformiv');
  glGetActiveSubroutineUniformName := GLGetProcAddress('glGetActiveSubroutineUniformName');
  glGetActiveSubroutineName := GLGetProcAddress('glGetActiveSubroutineName');
  glUniformSubroutinesuiv := GLGetProcAddress('glUniformSubroutinesuiv');
  glGetUniformSubroutineuiv := GLGetProcAddress('glGetUniformSubroutineuiv');
  glGetProgramStageiv := GLGetProcAddress('glGetProgramStageiv');
  glPatchParameteri := GLGetProcAddress('glPatchParameteri');
  glPatchParameterfv := GLGetProcAddress('glPatchParameterfv');
  glBindTransformFeedback := GLGetProcAddress('glBindTransformFeedback');
  glDeleteTransformFeedbacks := GLGetProcAddress('glDeleteTransformFeedbacks');
  glGenTransformFeedbacks := GLGetProcAddress('glGenTransformFeedbacks');
  glIsTransformFeedback := GLGetProcAddress('glIsTransformFeedback');
  glPauseTransformFeedback := GLGetProcAddress('glPauseTransformFeedback');
  glResumeTransformFeedback := GLGetProcAddress('glResumeTransformFeedback');
  glDrawTransformFeedback := GLGetProcAddress('glDrawTransformFeedback');
  glDrawTransformFeedbackStream := GLGetProcAddress('glDrawTransformFeedbackStream');
  glBeginQueryIndexed := GLGetProcAddress('glBeginQueryIndexed');
  glEndQueryIndexed := GLGetProcAddress('glEndQueryIndexed');
  glGetQueryIndexediv := GLGetProcAddress('glGetQueryIndexediv');
  glReleaseShaderCompiler := GLGetProcAddress('glReleaseShaderCompiler');
  glShaderBinary := GLGetProcAddress('glShaderBinary');
  glGetShaderPrecisionFormat := GLGetProcAddress('glGetShaderPrecisionFormat');
  glDepthRangef := GLGetProcAddress('glDepthRangef');
  glClearDepthf := GLGetProcAddress('glClearDepthf');
  glGetProgramBinary := GLGetProcAddress('glGetProgramBinary');
  glProgramBinary := GLGetProcAddress('glProgramBinary');
  glProgramParameteri := GLGetProcAddress('glProgramParameteri');
  glUseProgramStages := GLGetProcAddress('glUseProgramStages');
  glActiveShaderProgram := GLGetProcAddress('glActiveShaderProgram');
  glCreateShaderProgramv := GLGetProcAddress('glCreateShaderProgramv');
  glBindProgramPipeline := GLGetProcAddress('glBindProgramPipeline');
  glDeleteProgramPipelines := GLGetProcAddress('glDeleteProgramPipelines');
  glGenProgramPipelines := GLGetProcAddress('glGenProgramPipelines');
  glIsProgramPipeline := GLGetProcAddress('glIsProgramPipeline');
  glGetProgramPipelineiv := GLGetProcAddress('glGetProgramPipelineiv');
  glProgramUniform1i := GLGetProcAddress('glProgramUniform1i');
  glProgramUniform1iv := GLGetProcAddress('glProgramUniform1iv');
  glProgramUniform1f := GLGetProcAddress('glProgramUniform1f');
  glProgramUniform1fv := GLGetProcAddress('glProgramUniform1fv');
  glProgramUniform1d := GLGetProcAddress('glProgramUniform1d');
  glProgramUniform1dv := GLGetProcAddress('glProgramUniform1dv');
  glProgramUniform1ui := GLGetProcAddress('glProgramUniform1ui');
  glProgramUniform1uiv := GLGetProcAddress('glProgramUniform1uiv');
  glProgramUniform2i := GLGetProcAddress('glProgramUniform2i');
  glProgramUniform2iv := GLGetProcAddress('glProgramUniform2iv');
  glProgramUniform2f := GLGetProcAddress('glProgramUniform2f');
  glProgramUniform2fv := GLGetProcAddress('glProgramUniform2fv');
  glProgramUniform2d := GLGetProcAddress('glProgramUniform2d');
  glProgramUniform2dv := GLGetProcAddress('glProgramUniform2dv');
  glProgramUniform2ui := GLGetProcAddress('glProgramUniform2ui');
  glProgramUniform2uiv := GLGetProcAddress('glProgramUniform2uiv');
  glProgramUniform3i := GLGetProcAddress('glProgramUniform3i');
  glProgramUniform3iv := GLGetProcAddress('glProgramUniform3iv');
  glProgramUniform3f := GLGetProcAddress('glProgramUniform3f');
  glProgramUniform3fv := GLGetProcAddress('glProgramUniform3fv');
  glProgramUniform3d := GLGetProcAddress('glProgramUniform3d');
  glProgramUniform3dv := GLGetProcAddress('glProgramUniform3dv');
  glProgramUniform3ui := GLGetProcAddress('glProgramUniform3ui');
  glProgramUniform3uiv := GLGetProcAddress('glProgramUniform3uiv');
  glProgramUniform4i := GLGetProcAddress('glProgramUniform4i');
  glProgramUniform4iv := GLGetProcAddress('glProgramUniform4iv');
  glProgramUniform4f := GLGetProcAddress('glProgramUniform4f');
  glProgramUniform4fv := GLGetProcAddress('glProgramUniform4fv');
  glProgramUniform4d := GLGetProcAddress('glProgramUniform4d');
  glProgramUniform4dv := GLGetProcAddress('glProgramUniform4dv');
  glProgramUniform4ui := GLGetProcAddress('glProgramUniform4ui');
  glProgramUniform4uiv := GLGetProcAddress('glProgramUniform4uiv');
  glProgramUniformMatrix2fv := GLGetProcAddress('glProgramUniformMatrix2fv');
  glProgramUniformMatrix3fv := GLGetProcAddress('glProgramUniformMatrix3fv');
  glProgramUniformMatrix4fv := GLGetProcAddress('glProgramUniformMatrix4fv');
  glProgramUniformMatrix2dv := GLGetProcAddress('glProgramUniformMatrix2dv');
  glProgramUniformMatrix3dv := GLGetProcAddress('glProgramUniformMatrix3dv');
  glProgramUniformMatrix4dv := GLGetProcAddress('glProgramUniformMatrix4dv');
  glProgramUniformMatrix2x3fv := GLGetProcAddress('glProgramUniformMatrix2x3fv');
  glProgramUniformMatrix3x2fv := GLGetProcAddress('glProgramUniformMatrix3x2fv');
  glProgramUniformMatrix2x4fv := GLGetProcAddress('glProgramUniformMatrix2x4fv');
  glProgramUniformMatrix4x2fv := GLGetProcAddress('glProgramUniformMatrix4x2fv');
  glProgramUniformMatrix3x4fv := GLGetProcAddress('glProgramUniformMatrix3x4fv');
  glProgramUniformMatrix4x3fv := GLGetProcAddress('glProgramUniformMatrix4x3fv');
  glProgramUniformMatrix2x3dv := GLGetProcAddress('glProgramUniformMatrix2x3dv');
  glProgramUniformMatrix3x2dv := GLGetProcAddress('glProgramUniformMatrix3x2dv');
  glProgramUniformMatrix2x4dv := GLGetProcAddress('glProgramUniformMatrix2x4dv');
  glProgramUniformMatrix4x2dv := GLGetProcAddress('glProgramUniformMatrix4x2dv');
  glProgramUniformMatrix3x4dv := GLGetProcAddress('glProgramUniformMatrix3x4dv');
  glProgramUniformMatrix4x3dv := GLGetProcAddress('glProgramUniformMatrix4x3dv');
  glValidateProgramPipeline := GLGetProcAddress('glValidateProgramPipeline');
  glGetProgramPipelineInfoLog := GLGetProcAddress('glGetProgramPipelineInfoLog');
  glVertexAttribL1d := GLGetProcAddress('glVertexAttribL1d');
  glVertexAttribL2d := GLGetProcAddress('glVertexAttribL2d');
  glVertexAttribL3d := GLGetProcAddress('glVertexAttribL3d');
  glVertexAttribL4d := GLGetProcAddress('glVertexAttribL4d');
  glVertexAttribL1dv := GLGetProcAddress('glVertexAttribL1dv');
  glVertexAttribL2dv := GLGetProcAddress('glVertexAttribL2dv');
  glVertexAttribL3dv := GLGetProcAddress('glVertexAttribL3dv');
  glVertexAttribL4dv := GLGetProcAddress('glVertexAttribL4dv');
  glVertexAttribLPointer := GLGetProcAddress('glVertexAttribLPointer');
  glGetVertexAttribLdv := GLGetProcAddress('glGetVertexAttribLdv');
  glVertexArrayVertexAttribLOffsetEXT := GLGetProcAddress('glVertexArrayVertexAttribLOffsetEXT');
  glViewportArrayv := GLGetProcAddress('glViewportArrayv');
  glViewportIndexedf := GLGetProcAddress('glViewportIndexedf');
  glViewportIndexedfv := GLGetProcAddress('glViewportIndexedfv');
  glScissorArrayv := GLGetProcAddress('glScissorArrayv');
  glScissorIndexed := GLGetProcAddress('glScissorIndexed');
  glScissorIndexedv := GLGetProcAddress('glScissorIndexedv');
  glDepthRangeArrayv := GLGetProcAddress('glDepthRangeArrayv');
  glDepthRangeIndexed := GLGetProcAddress('glDepthRangeIndexed');
  glGetFloati_v := GLGetProcAddress('glGetFloati_v');
  glGetDoublei_v := GLGetProcAddress('glGetDoublei_v');
  glDebugMessageControlARB := GLGetProcAddress('glDebugMessageControlARB');
  glDebugMessageInsertARB := GLGetProcAddress('glDebugMessageInsertARB');
  glDebugMessageCallbackARB := GLGetProcAddress('glDebugMessageCallbackARB');
  glGetDebugMessageLogARB := GLGetProcAddress('glGetDebugMessageLogARB');
  glGetGraphicsResetStatusARB := GLGetProcAddress('glGetGraphicsResetStatusARB');
  glGetnMapdvARB := GLGetProcAddress('glGetnMapdvARB');
  glGetnMapfvARB := GLGetProcAddress('glGetnMapfvARB');
  glGetnMapivARB := GLGetProcAddress('glGetnMapivARB');
  glGetnPixelMapfvARB := GLGetProcAddress('glGetnPixelMapfvARB');
  glGetnPixelMapuivARB := GLGetProcAddress('glGetnPixelMapuivARB');
  glGetnPixelMapusvARB := GLGetProcAddress('glGetnPixelMapusvARB');
  glGetnPolygonStippleARB := GLGetProcAddress('glGetnPolygonStippleARB');
  glGetnColorTableARB := GLGetProcAddress('glGetnColorTableARB');
  glGetnConvolutionFilterARB := GLGetProcAddress('glGetnConvolutionFilterARB');
  glGetnSeparableFilterARB := GLGetProcAddress('glGetnSeparableFilterARB');
  glGetnHistogramARB := GLGetProcAddress('glGetnHistogramARB');
  glGetnMinmaxARB := GLGetProcAddress('glGetnMinmaxARB');
  glGetnTexImageARB := GLGetProcAddress('glGetnTexImageARB');
  glReadnPixelsARB := GLGetProcAddress('glReadnPixelsARB');
  glGetnCompressedTexImageARB := GLGetProcAddress('glGetnCompressedTexImageARB');
  glGetnUniformfvARB := GLGetProcAddress('glGetnUniformfvARB');
  glGetnUniformivARB := GLGetProcAddress('glGetnUniformivARB');
  glGetnUniformuivARB := GLGetProcAddress('glGetnUniformuivARB');
  glGetnUniformdvARB := GLGetProcAddress('glGetnUniformdvARB');
  glSamplePassARB := GLGetProcAddress('glSamplePassARB');
  glArrayElementArrayEXT := GLGetProcAddress('glArrayElementArrayEXT');
  glAddSwapHintRectWIN := GLGetProcAddress('glAddSwapHintRectWIN');
  glBlendColorEXT := GLGetProcAddress('glBlendColorEXT');
  glPolygonOffsetEXT := GLGetProcAddress('glPolygonOffsetEXT');
  glTexImage3DEXT := GLGetProcAddress('glTexImage3DEXT');
  glTexSubImage1dEXT := GLGetProcAddress('glTexSubImage1DEXT');
  glTexSubImage2dEXT := GLGetProcAddress('glTexSubImage2DEXT');
  glTexSubImage3dEXT := GLGetProcAddress('glTexSubImage3DEXT');
  glCopyTexImage1DEXT := GLGetProcAddress('glCopyTexImage1DEXT');
  glCopyTexImage2DEXT := GLGetProcAddress('glCopyTexImage2DEXT');
  glCopyTexSubImage1DEXT := GLGetProcAddress('glCopyTexSubImage1DEXT');
  glCopyTexSubImage2DEXT := GLGetProcAddress('glCopyTexSubImage2DEXT');
  glCopyTexSubImage3DEXT := GLGetProcAddress('glCopyTexSubImage3DEXT');
  glGenTexturesEXT := GLGetProcAddress('glGenTexturesEXT');
  glDeleteTexturesEXT := GLGetProcAddress('glDeleteTexturesEXT');
  glBindTextureEXT := GLGetProcAddress('glBindTextureEXT');
  glPrioritizeTexturesEXT := GLGetProcAddress('glPrioritizeTexturesEXT');
  glAreTexturesResidentEXT := GLGetProcAddress('glAreTexturesResidentEXT');
  glIsTextureEXT := GLGetProcAddress('glIsTextureEXT');
  glSampleMaskSGIS := GLGetProcAddress('glSampleMaskSGIS');
  glSamplePatternSGIS := GLGetProcAddress('glSamplePatternSGIS');
  glBlendEquationEXT := GLGetProcAddress('glBlendEquationEXT');
  glColorTableEXT := GLGetProcAddress('glColorTableEXT');
  glColorSubTableEXT := GLGetProcAddress('glColorSubTableEXT');
  glGetColorTableEXT := GLGetProcAddress('glGetColorTableEXT');
  glGetColorTableParameterivEXT := GLGetProcAddress('glGetColorTableParameterivEXT');
  glGetColorTableParameterfvEXT := GLGetProcAddress('glGetColorTableParameterfvEXT');
  glIndexMaterialEXT := GLGetProcAddress('glIndexMaterialEXT');
  glIndexFuncEXT := GLGetProcAddress('glIndexFuncEXT');
  glLockArraysEXT := GLGetProcAddress('glLockArraysEXT');
  glUnlockArraysEXT := GLGetProcAddress('glUnlockArraysEXT');
  glDrawRangeElementsEXT := GLGetProcAddress('glDrawRangeElementsEXT');
  glSecondaryColor3bEXT := GLGetProcAddress('glSecondaryColor3bEXT');
  glSecondaryColor3bvEXT := GLGetProcAddress('glSecondaryColor3bvEXT');
  glSecondaryColor3dEXT := GLGetProcAddress('glSecondaryColor3dEXT');
  glSecondaryColor3dvEXT := GLGetProcAddress('glSecondaryColor3dvEXT');
  glSecondaryColor3fEXT := GLGetProcAddress('glSecondaryColor3fEXT');
  glSecondaryColor3fvEXT := GLGetProcAddress('glSecondaryColor3fvEXT');
  glSecondaryColor3iEXT := GLGetProcAddress('glSecondaryColor3iEXT');
  glSecondaryColor3ivEXT := GLGetProcAddress('glSecondaryColor3ivEXT');
  glSecondaryColor3sEXT := GLGetProcAddress('glSecondaryColor3sEXT');
  glSecondaryColor3svEXT := GLGetProcAddress('glSecondaryColor3svEXT');
  glSecondaryColor3ubEXT := GLGetProcAddress('glSecondaryColor3ubEXT');
  glSecondaryColor3ubvEXT := GLGetProcAddress('glSecondaryColor3ubvEXT');
  glSecondaryColor3uiEXT := GLGetProcAddress('glSecondaryColor3uiEXT');
  glSecondaryColor3uivEXT := GLGetProcAddress('glSecondaryColor3uivEXT');
  glSecondaryColor3usEXT := GLGetProcAddress('glSecondaryColor3usEXT');
  glSecondaryColor3usvEXT := GLGetProcAddress('glSecondaryColor3usvEXT');
  glSecondaryColorPointerEXT := GLGetProcAddress('glSecondaryColorPointerEXT');
  glMultiDrawArraysEXT := GLGetProcAddress('glMultiDrawArraysEXT');
  glMultiDrawElementsEXT := GLGetProcAddress('glMultiDrawElementsEXT');
  glFogCoordfEXT := GLGetProcAddress('glFogCoordfEXT');
  glFogCoordfvEXT := GLGetProcAddress('glFogCoordfvEXT');
  glFogCoorddEXT := GLGetProcAddress('glFogCoorddEXT');
  glFogCoorddvEXT := GLGetProcAddress('glFogCoorddvEXT');
  glFogCoordPointerEXT := GLGetProcAddress('glFogCoordPointerEXT');
  glBlendFuncSeparateEXT := GLGetProcAddress('glBlendFuncSeparateEXT');
  glFlushVertexArrayRangeNV := GLGetProcAddress('glFlushVertexArrayRangeNV');
  glVertexArrayRangeNV := GLGetProcAddress('glVertexArrayRangeNV');
  wglAllocateMemoryNV := GLGetProcAddress('wglAllocateMemoryNV');
  wglFreeMemoryNV := GLGetProcAddress('wglFreeMemoryNV');
  glCombinerParameterfvNV := GLGetProcAddress('glCombinerParameterfvNV');
  glCombinerParameterfNV := GLGetProcAddress('glCombinerParameterfNV');
  glCombinerParameterivNV := GLGetProcAddress('glCombinerParameterivNV');
  glCombinerParameteriNV := GLGetProcAddress('glCombinerParameteriNV');
  glCombinerInputNV := GLGetProcAddress('glCombinerInputNV');
  glCombinerOutputNV := GLGetProcAddress('glCombinerOutputNV');
  glFinalCombinerInputNV := GLGetProcAddress('glFinalCombinerInputNV');
  glGetCombinerInputParameterfvNV := GLGetProcAddress('glGetCombinerInputParameterfvNV');
  glGetCombinerInputParameterivNV := GLGetProcAddress('glGetCombinerInputParameterivNV');
  glGetCombinerOutputParameterfvNV := GLGetProcAddress('glGetCombinerOutputParameterfvNV');
  glGetCombinerOutputParameterivNV := GLGetProcAddress('glGetCombinerOutputParameterivNV');
  glGetFinalCombinerInputParameterfvNV := GLGetProcAddress('glGetFinalCombinerInputParameterfvNV');
  glGetFinalCombinerInputParameterivNV := GLGetProcAddress('glGetFinalCombinerInputParameterivNV');
  glResizeBuffersMESA := GLGetProcAddress('glResizeBuffersMESA');
  glTbufferMask3DFX := GLGetProcAddress('glTbufferMask3DFX');
  glSampleMaskEXT := GLGetProcAddress('glSampleMaskEXT');
  glSamplePatternEXT := GLGetProcAddress('glSamplePatternEXT');
  glTextureColorMaskSGIS := GLGetProcAddress('glTextureColorMaskSGIS');
  glGenFencesNV := GLGetProcAddress('glGenFencesNV');
  glDeleteFencesNV := GLGetProcAddress('glDeleteFencesNV');
  glSetFenceNV := GLGetProcAddress('glSetFenceNV');
  glTestFenceNV := GLGetProcAddress('glTestFenceNV');
  glFinishFenceNV := GLGetProcAddress('glFinishFenceNV');
  glIsFenceNV := GLGetProcAddress('glIsFenceNV');
  glGetFenceivNV := GLGetProcAddress('glGetFenceivNV');
  glRenderbufferStorageMultisampleCoverageNV := GLGetProcAddress('glRenderbufferStorageMultisampleCoverageNV');
  glAreProgramsResidentNV := GLGetProcAddress('glAreProgramsResidentNV');
  glBindProgramNV := GLGetProcAddress('glBindProgramNV');
  glDeleteProgramsNV := GLGetProcAddress('glDeleteProgramsNV');
  glExecuteProgramNV := GLGetProcAddress('glExecuteProgramNV');
  glGenProgramsNV := GLGetProcAddress('glGenProgramsNV');
  glGetProgramParameterdvNV := GLGetProcAddress('glGetProgramParameterdvNV');
  glGetProgramParameterfvNV := GLGetProcAddress('glGetProgramParameterfvNV');
  glGetProgramivNV := GLGetProcAddress('glGetProgramivNV');
  glGetProgramStringNV := GLGetProcAddress('glGetProgramStringNV');
  glGetTrackMatrixivNV := GLGetProcAddress('glGetTrackMatrixivNV');
  glGetVertexAttribdvNV := GLGetProcAddress('glGetVertexAttribdvNV');
  glGetVertexAttribfvNV := GLGetProcAddress('glGetVertexAttribfvNV');
  glGetVertexAttribivNV := GLGetProcAddress('glGetVertexAttribivNV');
  glGetVertexAttribPointervNV := GLGetProcAddress('glGetVertexAttribPointervNV');
  glIsProgramNV := GLGetProcAddress('glIsProgramNV');
  glLoadProgramNV := GLGetProcAddress('glLoadProgramNV');
  glProgramParameter4dNV := GLGetProcAddress('glProgramParameter4dNV');
  glProgramParameter4dvNV := GLGetProcAddress('glProgramParameter4dvNV');
  glProgramParameter4fNV := GLGetProcAddress('glProgramParameter4fNV');
  glProgramParameter4fvNV := GLGetProcAddress('glProgramParameter4fvNV');
  glProgramParameters4dvNV := GLGetProcAddress('glProgramParameters4dvNV');
  glProgramParameters4fvNV := GLGetProcAddress('glProgramParameters4fvNV');
  glRequestResidentProgramsNV := GLGetProcAddress('glRequestResidentProgramsNV');
  glTrackMatrixNV := GLGetProcAddress('glTrackMatrixNV');
  glVertexAttribPointerNV := GLGetProcAddress('glVertexAttribPointerNV');
  glVertexAttrib1dNV := GLGetProcAddress('glVertexAttrib1dNV');
  glVertexAttrib1dvNV := GLGetProcAddress('glVertexAttrib1dvNV');
  glVertexAttrib1fNV := GLGetProcAddress('glVertexAttrib1fNV');
  glVertexAttrib1fvNV := GLGetProcAddress('glVertexAttrib1fvNV');
  glVertexAttrib1sNV := GLGetProcAddress('glVertexAttrib1sNV');
  glVertexAttrib1svNV := GLGetProcAddress('glVertexAttrib1svNV');
  glVertexAttrib2dNV := GLGetProcAddress('glVertexAttrib2dNV');
  glVertexAttrib2dvNV := GLGetProcAddress('glVertexAttrib2dvNV');
  glVertexAttrib2fNV := GLGetProcAddress('glVertexAttrib2fNV');
  glVertexAttrib2fvNV := GLGetProcAddress('glVertexAttrib2fvNV');
  glVertexAttrib2sNV := GLGetProcAddress('glVertexAttrib2sNV');
  glVertexAttrib2svNV := GLGetProcAddress('glVertexAttrib2svNV');
  glVertexAttrib3dNV := GLGetProcAddress('glVertexAttrib3dNV');
  glVertexAttrib3dvNV := GLGetProcAddress('glVertexAttrib3dvNV');
  glVertexAttrib3fNV := GLGetProcAddress('glVertexAttrib3fNV');
  glVertexAttrib3fvNV := GLGetProcAddress('glVertexAttrib3fvNV');
  glVertexAttrib3sNV := GLGetProcAddress('glVertexAttrib3sNV');
  glVertexAttrib3svNV := GLGetProcAddress('glVertexAttrib3svNV');
  glVertexAttrib4dNV := GLGetProcAddress('glVertexAttrib4dNV');
  glVertexAttrib4dvNV := GLGetProcAddress('glVertexAttrib4dvNV');
  glVertexAttrib4fNV := GLGetProcAddress('glVertexAttrib4fNV');
  glVertexAttrib4fvNV := GLGetProcAddress('glVertexAttrib4fvNV');
  glVertexAttrib4sNV := GLGetProcAddress('glVertexAttrib4sNV');
  glVertexAttrib4svNV := GLGetProcAddress('glVertexAttrib4svNV');
  glVertexAttrib4ubvNV := GLGetProcAddress('glVertexAttrib4ubvNV');
  glVertexAttribs1dvNV := GLGetProcAddress('glVertexAttribs1dvNV');
  glVertexAttribs1fvNV := GLGetProcAddress('glVertexAttribs1fvNV');
  glVertexAttribs1svNV := GLGetProcAddress('glVertexAttribs1svNV');
  glVertexAttribs2dvNV := GLGetProcAddress('glVertexAttribs2dvNV');
  glVertexAttribs2fvNV := GLGetProcAddress('glVertexAttribs2fvNV');
  glVertexAttribs2svNV := GLGetProcAddress('glVertexAttribs2svNV');
  glVertexAttribs3dvNV := GLGetProcAddress('glVertexAttribs3dvNV');
  glVertexAttribs3fvNV := GLGetProcAddress('glVertexAttribs3fvNV');
  glVertexAttribs3svNV := GLGetProcAddress('glVertexAttribs3svNV');
  glVertexAttribs4dvNV := GLGetProcAddress('glVertexAttribs4dvNV');
  glVertexAttribs4fvNV := GLGetProcAddress('glVertexAttribs4fvNV');
  glVertexAttribs4svNV := GLGetProcAddress('glVertexAttribs4svNV');
  glVertexAttribs4ubvNV := GLGetProcAddress('glVertexAttribs4ubvN');
  glGenOcclusionQueriesNV := GLGetProcAddress('glGenOcclusionQueriesNV');
  glDeleteOcclusionQueriesNV := GLGetProcAddress('glDeleteOcclusionQueriesNV');
  glIsOcclusionQueryNV := GLGetProcAddress('glIsOcclusionQueryNV');
  glBeginOcclusionQueryNV := GLGetProcAddress('glBeginOcclusionQueryNV');
  glEndOcclusionQueryNV := GLGetProcAddress('glEndOcclusionQueryNV');
  glGetOcclusionQueryivNV := GLGetProcAddress('glGetOcclusionQueryivNV');
  glGetOcclusionQueryuivNV := GLGetProcAddress('glGetOcclusionQueryuivNV');
  glPointParameteriNV := GLGetProcAddress('glPointParameteriNV');
  glPointParameterivNV := GLGetProcAddress('glPointParameterivNV');
  glActiveStencilFaceEXT := GLGetProcAddress('glActiveStencilFaceEXT');
  glDrawBuffersATI := GLGetProcAddress('glDrawBuffersATI');
  glPrimitiveRestartNV := GLGetProcAddress('glPrimitiveRestartNV');
  glPrimitiveRestartIndexNV := GLGetProcAddress('glPrimitiveRestartIndexNV');
  glPrimitiveRestartIndex := GLGetProcAddress('glPrimitiveRestartIndex');
  if not Assigned(glPrimitiveRestartIndex) then
    glPrimitiveRestartIndex := glPrimitiveRestartIndexNV;
  glDepthBoundsEXT := GLGetProcAddress('glDepthBoundsEXT');
  glBlendEquationSeparateEXT := GLGetProcAddress('glBlendEquationSeparateEXT');
  glIsRenderbufferEXT := GLGetProcAddress('glIsRenderbufferEXT');
  glBindRenderbufferEXT := GLGetProcAddress('glBindRenderbufferEXT');
  glDeleteRenderbuffersEXT := GLGetProcAddress('glDeleteRenderbuffersEXT');
  glGenRenderbuffersEXT := GLGetProcAddress('glGenRenderbuffersEXT');
  glRenderbufferStorageEXT := GLGetProcAddress('glRenderbufferStorageEXT');
  glGetRenderbufferParameterivEXT := GLGetProcAddress('glGetRenderbufferParameterivEXT');
  glIsFramebufferEXT := GLGetProcAddress('glIsFramebufferEXT');
  glBindFramebufferEXT := GLGetProcAddress('glBindFramebufferEXT');
  glDeleteFramebuffersEXT := GLGetProcAddress('glDeleteFramebuffersEXT');
  glGenFramebuffersEXT := GLGetProcAddress('glGenFramebuffersEXT');
  glCheckFramebufferStatusEXT := GLGetProcAddress('glCheckFramebufferStatusEXT');
  glFramebufferTexture1DEXT := GLGetProcAddress('glFramebufferTexture1DEXT');
  glFramebufferTexture2DEXT := GLGetProcAddress('glFramebufferTexture2DEXT');
  glFramebufferTexture3DEXT := GLGetProcAddress('glFramebufferTexture3DEXT');
  glFramebufferRenderbufferEXT := GLGetProcAddress('glFramebufferRenderbufferEXT');
  glGetFramebufferAttachmentParameterivEXT := GLGetProcAddress('glGetFramebufferAttachmentParameterivEXT');
  glGenerateMipmapEXT := GLGetProcAddress('glGenerateMipmapEXT');
  glStringMarkerGREMEDY := GLGetProcAddress('glStringMarkerGREMEDY');
  glStencilClearTagEXT := GLGetProcAddress('glStencilClearTagEXT');
  glBlitFramebufferEXT := GLGetProcAddress('glBlitFramebufferEXT');
  glRenderbufferStorageMultisampleEXT := GLGetProcAddress('glRenderbufferStorageMultisampleEXT');
  glGetQueryObjecti64vEXT := GLGetProcAddress('glGetQueryObjecti64vEXT');
  glGetQueryObjectui64vEXT := GLGetProcAddress('glGetQueryObjectui64vEXT');
  glProgramEnvParameters4fvEXT := GLGetProcAddress('glProgramEnvParameters4fvEXT');
  glProgramLocalParameters4fvEXT := GLGetProcAddress('glProgramLocalParameters4fvEXT');
  glProgramVertexLimitNV := GLGetProcAddress('glProgramVertexLimitNV');
  glProgramParameteriEXT := GLGetProcAddress('glProgramParameteriEXT');
  glFramebufferTextureEXT := GLGetProcAddress('glFramebufferTextureEXT');
  glFramebufferTextureLayerEXT := GLGetProcAddress('glFramebufferTextureLayerEXT');
  glFramebufferTextureFaceEXT := GLGetProcAddress('glFramebufferTextureFaceEXT');
  glVertexAttribI1iEXT := GLGetProcAddress('glVertexAttribI1iEXT');
  glVertexAttribI2iEXT := GLGetProcAddress('glVertexAttribI2iEXT');
  glVertexAttribI3iEXT := GLGetProcAddress('glVertexAttribI3iEXT');
  glVertexAttribI4iEXT := GLGetProcAddress('glVertexAttribI4iEXT');
  glVertexAttribI1uiEXT := GLGetProcAddress('glVertexAttribI1uiEXT');
  glVertexAttribI2uiEXT := GLGetProcAddress('glVertexAttribI2uiEXT');
  glVertexAttribI3uiEXT := GLGetProcAddress('glVertexAttribI3uiEXT');
  glVertexAttribI4uiEXT := GLGetProcAddress('glVertexAttribI4uiEXT');
  glVertexAttribI1ivEXT := GLGetProcAddress('glVertexAttribI1ivEXT');
  glVertexAttribI2ivEXT := GLGetProcAddress('glVertexAttribI2ivEXT');
  glVertexAttribI3ivEXT := GLGetProcAddress('glVertexAttribI3ivEXT');
  glVertexAttribI4ivEXT := GLGetProcAddress('glVertexAttribI4ivEXT');
  glVertexAttribI1uivEXT := GLGetProcAddress('glVertexAttribI1uivEXT');
  glVertexAttribI2uivEXT := GLGetProcAddress('glVertexAttribI2uivEXT');
  glVertexAttribI3uivEXT := GLGetProcAddress('glVertexAttribI3uivEXT');
  glVertexAttribI4uivEXT := GLGetProcAddress('glVertexAttribI4uivEXT');
  glVertexAttribI4bvEXT := GLGetProcAddress('glVertexAttribI4bvEXT');
  glVertexAttribI4svEXT := GLGetProcAddress('glVertexAttribI4svEXT');
  glVertexAttribI4ubvEXT := GLGetProcAddress('glVertexAttribI4ubvEXT');
  glVertexAttribI4usvEXT := GLGetProcAddress('glVertexAttribI4usvEXT');
  glVertexAttribIPointerEXT := GLGetProcAddress('glVertexAttribIPointerEXT');
  glGetVertexAttribIivEXT := GLGetProcAddress('glGetVertexAttribIivEXT');
  glGetVertexAttribIuivEXT := GLGetProcAddress('glGetVertexAttribIuivEXT');
  glUniform1uiEXT := GLGetProcAddress('glUniform1uiEXT');
  glUniform2uiEXT := GLGetProcAddress('glUniform2uiEXT');
  glUniform3uiEXT := GLGetProcAddress('glUniform3uiEXT');
  glUniform4uiEXT := GLGetProcAddress('glUniform4uiEXT');
  glUniform1uivEXT := GLGetProcAddress('glUniform1uivEXT');
  glUniform2uivEXT := GLGetProcAddress('glUniform2uivEXT');
  glUniform3uivEXT := GLGetProcAddress('glUniform3uivEXT');
  glUniform4uivEXT := GLGetProcAddress('glUniform4uivEXT');
  glGetUniformuivEXT := GLGetProcAddress('glGetUniformuivEXT');
  glBindFragDataLocationEXT := GLGetProcAddress('glBindFragDataLocationEXT');
  glGetFragDataLocationEXT := GLGetProcAddress('glGetFragDataLocationEXT');
  glDrawArraysInstancedEXT := GLGetProcAddress('glDrawArraysInstancedEXT');
  glDrawElementsInstancedEXT := GLGetProcAddress('glDrawElementsInstancedEXT');
  glTexBufferEXT := GLGetProcAddress('glTexBufferEXT');
  glColorMaskIndexedEXT := GLGetProcAddress('glColorMaskIndexedEXT');
  glGetBooleanIndexedvEXT := GLGetProcAddress('glGetBooleanIndexedvEXT');
  glGetIntegerIndexedvEXT := GLGetProcAddress('glGetIntegerIndexedvEXT');
  glEnableIndexedEXT := GLGetProcAddress('glEnableIndexedEXT');
  glDisableIndexedEXT := GLGetProcAddress('glDisableIndexedEXT');
  glIsEnabledIndexedEXT := GLGetProcAddress('glIsEnabledIndexedEXT');
  glBindBufferRangeNV := GLGetProcAddress('glBindBufferRangeNV');
  glBindBufferOffsetNV := GLGetProcAddress('glBindBufferOffsetNV');
  glBindBufferBaseNV := GLGetProcAddress('glBindBufferBaseNV');
  glTransformFeedbackAttribsNV := GLGetProcAddress('glTransformFeedbackAttribsNV');
  glTransformFeedbackVaryingsNV := GLGetProcAddress('glTransformFeedbackVaryingsNV');
  glBeginTransformFeedbackNV := GLGetProcAddress('glBeginTransformFeedbackNV');
  glEndTransformFeedbackNV := GLGetProcAddress('glEndTransformFeedbackNV');
  glGetVaryingLocationNV := GLGetProcAddress('glGetVaryingLocationNV');
  glGetActiveVaryingNV := GLGetProcAddress('glGetActiveVaryingNV');
  glActiveVaryingNV := GLGetProcAddress('glActiveVaryingNV');
  glGetTransformFeedbackVaryingNV := GLGetProcAddress('glGetTransformFeedbackVaryingNV');
  glUniformBufferEXT := GLGetProcAddress('glUniformBufferEXT');
  glGetUniformBufferSizeEXT := GLGetProcAddress('glGetUniformBufferSizeEXT');
  glGetUniformOffsetEXT := GLGetProcAddress('glGetUniformOffsetEXT');
  glClearColorIiEXT := GLGetProcAddress('glClearColorIiEXT');
  glClearColorIuiEXT := GLGetProcAddress('glClearColorIuiEXT');
  glTexParameterIivEXT := GLGetProcAddress('glTexParameterIivEXT');
  glTexParameterIuivEXT := GLGetProcAddress('glTexParameterIuivEXT');
  glGetTexParameterIivEXT := GLGetProcAddress('glGetTexParameterIivEXT');
  glGetTexParameterIuivEXT := GLGetProcAddress('glGetTexParameterIuivEXT');
  glFrameTerminatorGREMEDY := GLGetProcAddress('glFrameTerminatorGREMEDY');
  glBeginConditionalRenderNV := GLGetProcAddress('glBeginConditionalRenderNV');
  glEndConditionalRenderNV := GLGetProcAddress('glEndConditionalRenderNV');
  glBindBufferRangeEXT := GLGetProcAddress('glBindBufferRangeEXT');
  glBindBufferOffsetEXT := GLGetProcAddress('glBindBufferOffsetEXT');
  glBindBufferBaseEXT := GLGetProcAddress('glBindBufferBaseEXT');
  glBeginTransformFeedbackEXT := GLGetProcAddress('glBeginTransformFeedbackEXT');
  glEndTransformFeedbackEXT := GLGetProcAddress('glEndTransformFeedbackEXT');
  glTransformFeedbackVaryingsEXT := GLGetProcAddress('glTransformFeedbackVaryingsEXT');
  glGetTransformFeedbackVaryingEXT := GLGetProcAddress('glGetTransformFeedbackVaryingEXT');
  glTessellationFactorAMD := GLGetProcAddress('glTessellationFactorAMD');
  glTessellationModeAMD := GLGetProcAddress('glTessellationModeAMD');
  glCopyImageSubDataNV := GLGetProcAddress('glCopyImageSubDataNV');
  glMakeBufferResidentNV := GLGetProcAddress('glMakeBufferResidentNV');
  glMakeBufferNonResidentNV := GLGetProcAddress('glMakeBufferNonResidentNV');
  glIsBufferResidentNV := GLGetProcAddress('glIsBufferResidentNV');
  glMakeNamedBufferResidentNV := GLGetProcAddress('glMakeNamedBufferResidentNV');
  glMakeNamedBufferNonResidentNV := GLGetProcAddress('glMakeNamedBufferNonResidentNV');
  glIsNamedBufferResidentNV := GLGetProcAddress('glIsNamedBufferResidentNV');
  glGetBufferParameterui64vNV := GLGetProcAddress('glGetBufferParameterui64vNV');
  glGetNamedBufferParameterui64vNV := GLGetProcAddress('glGetNamedBufferParameterui64vNV');
  glGetIntegerui64vNV := GLGetProcAddress('glGetIntegerui64vNV');
  glUniformui64NV := GLGetProcAddress('glUniformui64NV');
  glUniformui64vNV := GLGetProcAddress('glUniformui64vNV');
  glGetUniformui64vNV := GLGetProcAddress('glGetUniformui64vNV');
  glProgramUniformui64NV := GLGetProcAddress('glProgramUniformui64NV');
  glProgramUniformui64vNV := GLGetProcAddress('glProgramUniformui64vNV');
  glBufferAddressRangeNV := GLGetProcAddress('glBufferAddressRangeNV');
  glVertexFormatNV := GLGetProcAddress('glVertexFormatNV');
  glNormalFormatNV := GLGetProcAddress('glNormalFormatNV');
  glColorFormatNV := GLGetProcAddress('glColorFormatNV');
  glIndexFormatNV := GLGetProcAddress('glIndexFormatNV');
  glTexCoordFormatNV := GLGetProcAddress('glTexCoordFormatNV');
  glEdgeFlagFormatNV := GLGetProcAddress('glEdgeFlagFormatNV');
  glSecondaryColorFormatNV := GLGetProcAddress('glSecondaryColorFormatNV');
  glFogCoordFormatNV := GLGetProcAddress('glFogCoordFormatNV');
  glVertexAttribFormatNV := GLGetProcAddress('glVertexAttribFormatNV');
  glVertexAttribIFormatNV := GLGetProcAddress('glVertexAttribIFormatNV');
  glGetIntegerui64i_vNV := GLGetProcAddress('glGetIntegerui64i_vNV');
{$IFDEF LINUX}
  ReadGLXExtensions;
{$ELSE}
  ReadWGLExtensions;
{$ENDIF}
  GLVendor;
  GLVersion;
  GLRenderer;
end;
{ @end $4B03D0 }

{$IFDEF LINUX}
procedure ReadGLXExtensions;
begin
  glXGetProcAddress := GLLibGetProcAddress('glXGetProcAddress');
  glXGetProcAddressARB := GLLibGetProcAddress('glXGetProcAddressARB');
  glXChooseFBConfig := GLGetProcAddress('glXChooseFBConfig');
  glXGetFBConfigAttrib := GLGetProcAddress('glXGetFBConfigAttrib');
  glXGetFBConfigs := GLGetProcAddress('glXGetFBConfigs');
  glXGetVisualFromFBConfig := GLGetProcAddress('glXGetVisualFromFBConfig');
  glXCreateWindow := GLGetProcAddress('glXCreateWindow');
  glXDestroyWindow := GLGetProcAddress('glXDestroyWindow');
  glXCreatePixmap := GLGetProcAddress('glXCreatePixmap');
  glXDestroyPixmap := GLGetProcAddress('glXDestroyPixmap');
  glXCreatePbuffer := GLGetProcAddress('glXCreatePbuffer');
  glXDestroyPbuffer := GLGetProcAddress('glXDestroyPbuffer');
  glXQueryDrawable := GLGetProcAddress('glXQueryDrawable');
  glXCreateNewContext := GLGetProcAddress('glXCreateNewContext');
  glXMakeContextCurrent := GLGetProcAddress('glXMakeContextCurrent');
  glXGetCurrentReadDrawable := GLGetProcAddress('glXGetCurrentReadDrawable');
  glXQueryContext := GLGetProcAddress('glXQueryContext');
  glXSelectEvent := GLGetProcAddress('glXSelectEvent');
  glXGetSelectedEvent := GLGetProcAddress('glXGetSelectedEvent');
  glXBindTexImageARB := GLGetProcAddress('glXBindTexImageARB');
  glXReleaseTexImageARB := GLGetProcAddress('glXReleaseTexImageARB');
  glxDrawableAttribARB := GLGetProcAddress('glxDrawableAttribARB');
  glXCreateContextAttribsARB := GLGetProcAddress('glXCreateContextAttribsARB');
  glXSwapIntervalSGI := GLGetProcAddress('glXSwapIntervalSGI');
  glXGetVideoSyncSGI := GLGetProcAddress('glXGetVideoSyncSGI');
  glXWaitVideoSyncSGI := GLGetProcAddress('glXWaitVideoSyncSGI');
  glXFreeContextEXT := GLGetProcAddress('glXFreeContextEXT');
  glXGetContextIDEXT := GLGetProcAddress('glXGetContextIDEXT');
  glXGetCurrentDisplayEXT := GLGetProcAddress('glXGetCurrentDisplayEXT');
  glXImportContextEXT := GLGetProcAddress('glXImportContextEXT');
  glXQueryContextInfoEXT := GLGetProcAddress('glXQueryContextInfoEXT');
  glXCopySubBufferMESA := GLGetProcAddress('glXCopySubBufferMESA');
  glXCreateGLXPixmapMESA := GLGetProcAddress('glXCreateGLXPixmapMESA');
  glXReleaseBuffersMESA := GLGetProcAddress('glXReleaseBuffersMESA');
  glXSet3DfxModeMESA := GLGetProcAddress('glXSet3DfxModeMESA');
  glXBindTexImageEXT := GLGetProcAddress('glXBindTexImageEXT');
  glXReleaseTexImageEXT := GLGetProcAddress('glXReleaseTexImageEXT');
  glXMakeCurrentReadSGI := GLGetProcAddress('glXMakeCurrentReadSGI');
  glXGetCurrentReadDrawableSGI := GLGetProcAddress('glXGetCurrentReadDrawableSGI');
  glXGetFBConfigAttribSGIX := GLGetProcAddress('glXGetFBConfigAttribSGIX');
  glXChooseFBConfigSGIX := GLGetProcAddress('glXChooseFBConfigSGIX');
  glXCreateGLXPixmapWithConfigSGIX := GLGetProcAddress('glXCreateGLXPixmapWithConfigSGIX');
  glXCreateContextWithConfigSGIX := GLGetProcAddress('glXCreateContextWithConfigSGIX');
  glXGetVisualFromFBConfigSGIX := GLGetProcAddress('glXGetVisualFromFBConfigSGIX');
  glXGetFBConfigFromVisualSGIX := GLGetProcAddress('glXGetFBConfigFromVisualSGIX');
  glXCreateGLXPbufferSGIX := GLGetProcAddress('glXCreateGLXPbufferSGIX');
  glXDestroyGLXPbufferSGIX := GLGetProcAddress('glXDestroyGLXPbufferSGIX');
  glXQueryGLXPbufferSGIX := GLGetProcAddress('glXQueryGLXPbufferSGIX');
  glXSelectEventSGIX := GLGetProcAddress('glXSelectEventSGIX');
  glXGetSelectedEventSGIX := GLGetProcAddress('glXGetSelectedEventSGIX');
  glXCushionSGI := GLGetProcAddress('glXCushionSGI');
  glXBindChannelToWindowSGIX := GLGetProcAddress('glXBindChannelToWindowSGIX');
  glXChannelRectSGIX := GLGetProcAddress('glXChannelRectSGIX');
  glXQueryChannelRectSGIX := GLGetProcAddress('glXQueryChannelRectSGIX');
  glXQueryChannelDeltasSGIX := GLGetProcAddress('glXQueryChannelDeltasSGIX');
  glXChannelRectSyncSGIX := GLGetProcAddress('glXChannelRectSyncSGIX');
  glXJoinSwapGroupSGIX := GLGetProcAddress('glXJoinSwapGroupSGIX');
  glXBindSwapBarrierSGIX := GLGetProcAddress('glXBindSwapBarrierSGIX');
  glXQueryMaxSwapBarriersSGIX := GLGetProcAddress('glXQueryMaxSwapBarriersSGIX');
  glXQueryHyperpipeNetworkSGIX := GLGetProcAddress('glXQueryHyperpipeNetworkSGIX');
  glXHyperpipeConfigSGIX := GLGetProcAddress('glXHyperpipeConfigSGIX');
  glXQueryHyperpipeConfigSGIX := GLGetProcAddress('glXQueryHyperpipeConfigSGIX');
  glXDestroyHyperpipeConfigSGIX := GLGetProcAddress('glXDestroyHyperpipeConfigSGIX');
  glXBindHyperpipeSGIX := GLGetProcAddress('glXBindHyperpipeSGIX');
  glXQueryHyperpipeBestAttribSGIX := GLGetProcAddress('glXQueryHyperpipeBestAttribSGIX');
  glXHyperpipeAttribSGIX := GLGetProcAddress('glXHyperpipeAttribSGIX');
  glXQueryHyperpipeAttribSGIX := GLGetProcAddress('glXQueryHyperpipeAttribSGIX');
  glXGetAGPOffsetMESA := GLGetProcAddress('glXGetAGPOffsetMESA');
  glXEnumerateVideoDevicesNV := GLGetProcAddress('glXEnumerateVideoDevicesNV');
  glXBindVideoDeviceNV := GLGetProcAddress('glXBindVideoDeviceNV');
  glxGetVideoDeviceNV := GLGetProcAddress('glxGetVideoDeviceNV');
  glXCopySubBufferMESA := GLGetProcAddress('glXCopySubBufferMESA');
  glXReleaseBuffersMESA := GLGetProcAddress('glXReleaseBuffersMESA');
  glXCreateGLXPixmapMESA := GLGetProcAddress('glXCreateGLXPixmapMESA');
  glXSet3DfxModeMESA := GLGetProcAddress('glXSet3DfxModeMESA');
  glXAllocateMemoryNV := GLGetProcAddress('glXAllocateMemoryNV');
  glXFreeMemoryNV := GLGetProcAddress('glXFreeMemoryNV');
  glXReleaseVideoDeviceNV := GLGetProcAddress('glXReleaseVideoDeviceNV');
  glXBindVideoImageNV := GLGetProcAddress('glXBindVideoImageNV');
  glXReleaseVideoImageNV := GLGetProcAddress('glXReleaseVideoImageNV');
  glXSendPbufferToVideoNV := GLGetProcAddress('glXSendPbufferToVideoNV');
  glXGetVideoInfoNV := GLGetProcAddress('glXGetVideoInfoNV');
  glXJoinSwapGroupNV := GLGetProcAddress('glXJoinSwapGroupNV');
  glXBindSwapBarrierNV := GLGetProcAddress('glXBindSwapBarrierNV');
  glXQuerySwapGroupNV := GLGetProcAddress('glXQuerySwapGroupNV');
  glXQueryMaxSwapGroupsNV := GLGetProcAddress('glXQueryMaxSwapGroupsNV');
  glXQueryFrameCountNV := GLGetProcAddress('glXQueryFrameCountNV');
  glXResetFrameCountNV := GLGetProcAddress('glXResetFrameCountNV');
  glXBindVideoCaptureDeviceNV := GLGetProcAddress('glXBindVideoCaptureDeviceNV');
  glXEnumerateVideoCaptureDevicesNV := GLGetProcAddress('glXEnumerateVideoCaptureDevicesNV');
  glxLockVideoCaptureDeviceNV := GLGetProcAddress('glxLockVideoCaptureDeviceNV');
  glXQueryVideoCaptureDeviceNV := GLGetProcAddress('glXQueryVideoCaptureDeviceNV');
  glXReleaseVideoCaptureDeviceNV := GLGetProcAddress('glXReleaseVideoCaptureDeviceNV');
  glXSwapIntervalEXT := GLGetProcAddress('glXSwapIntervalEXT');
  glXCopyImageSubDataNV := GLGetProcAddress('glXCopyImageSubDataNV');
end;
{$ELSE}
{ @routine $4BA4A4 ReadWGLExtensions }
procedure ReadWGLExtensions;
begin
  wglCreateBufferRegionARB := GLGetProcAddress('wglCreateBufferRegionARB');
  wglDeleteBufferRegionARB := GLGetProcAddress('wglDeleteBufferRegionARB');
  wglSaveBufferRegionARB := GLGetProcAddress('wglSaveBufferRegionARB');
  wglRestoreBufferRegionARB := GLGetProcAddress('wglRestoreBufferRegionARB');
  wglGetExtensionsStringARB := GLGetProcAddress('wglGetExtensionsStringARB');
  wglGetPixelFormatAttribivARB := GLGetProcAddress('wglGetPixelFormatAttribivARB');
  wglGetPixelFormatAttribfvARB := GLGetProcAddress('wglGetPixelFormatAttribfvARB');
  wglChoosePixelFormatARB := GLGetProcAddress('wglChoosePixelFormatARB');
  wglMakeContextCurrentARB := GLGetProcAddress('wglMakeContextCurrentARB');
  wglGetCurrentReadDCARB := GLGetProcAddress('wglGetCurrentReadDCARB');
  wglCreatePbufferARB := GLGetProcAddress('wglCreatePbufferARB');
  wglGetPbufferDCARB := GLGetProcAddress('wglGetPbufferDCARB');
  wglReleasePbufferDCARB := GLGetProcAddress('wglReleasePbufferDCARB');
  wglDestroyPbufferARB := GLGetProcAddress('wglDestroyPbufferARB');
  wglQueryPbufferARB := GLGetProcAddress('wglQueryPbufferARB');
  wglBindTexImageARB := GLGetProcAddress('wglBindTexImageARB');
  wglReleaseTexImageARB := GLGetProcAddress('wglReleaseTexImageARB');
  wglSetPbufferAttribARB := GLGetProcAddress('wglSetPbufferAttribARB');
  wglCreateContextAttribsARB := GLGetProcAddress('wglCreateContextAttribsARB');
  wglSwapIntervalEXT := GLGetProcAddress('wglSwapIntervalEXT');
  wglGetSwapIntervalEXT := GLGetProcAddress('wglGetSwapIntervalEXT');
  wglEnumGpusNV := GLGetProcAddress('wglEnumGpusNV');
  wglEnumGpuDevicesNV := GLGetProcAddress('wglEnumGpuDevicesNV');
  wglCreateAffinityDCNV := GLGetProcAddress('wglCreateAffinityDCNV');
  wglEnumGpusFromAffinityDCNV := GLGetProcAddress('wglEnumGpusFromAffinityDCNV');
  wglDeleteDCNV := GLGetProcAddress('wglDeleteDCNV');
end;
{ @end $4BA4A4 }
{$ENDIF}

{ @routine $4BA8A0 TrimAndSplitVersionString }
procedure TrimAndSplitVersionString(Buffer: AnsiString; out Max, Min: Integer);
var
  I: Integer;
begin
  try
    I := Pos('.', Buffer);
    if (I > 1) and (I < Length(Buffer)) and
      (Buffer[I - 1] in ['0'..'9']) and (Buffer[I + 1] in ['0'..'9']) then
    begin
      Dec(I);
      while (I > 0) and (Buffer[I] in ['0'..'9']) do
        Dec(I);
      Delete(Buffer, 1, I);
      I := Pos('.', Buffer) + 1;
      while (I <= Length(Buffer)) and (Buffer[I] in ['0'..'9']) do
        Inc(I);
      Delete(Buffer, I, 255);
      I := Pos('.', Buffer);
      Max := StrToInt(Copy(Buffer, 1, I - 1));
      Min := StrToInt(Copy(Buffer, I + 1, 255));
    end
    else
      Abort;
  except
    Min := 0;
    Max := 0;
  end;
end;
{ @end $4BA8A0 }

{ @routine $4BAA40 IsVersionMet }
function IsVersionMet(MajorVersion, MinorVersion, ActualMajorVersion, ActualMinorVersion: Integer): Boolean;
begin
  Result := (ActualMajorVersion > MajorVersion) or
    ((ActualMajorVersion = MajorVersion) and (ActualMinorVersion >= MinorVersion));
end;
{ @end $4BAA40 }

{ @routine $4BAAB8 ReadImplementationProperties }
procedure ReadImplementationProperties;
var
  Buffer: AnsiString;
  MajorVersion, MinorVersion: Integer;

  // @nested $4BAA5C CheckExtension
  function CheckExtension(const Extension: AnsiString): Boolean; // @addr $4BAA5C
  var
    ExtPos: Integer;
  begin
    ExtPos := Pos(Extension, Buffer);
    Result := ExtPos > 0;
    if Result then
      Result := (ExtPos + Length(Extension) - 1 = Length(Buffer)) or
        (Buffer[ExtPos + Length(Extension)] = ' ');
  end;

begin
  Buffer := glGetString(GL_VERSION);
  TrimAndSplitVersionString(Buffer, MajorVersion, MinorVersion);
  GL_VERSION_1_0 := True;
  GL_VERSION_1_1 := IsVersionMet(1, 1, MajorVersion, MinorVersion);
  GL_VERSION_1_2 := IsVersionMet(1, 2, MajorVersion, MinorVersion);
  GL_VERSION_1_3 := IsVersionMet(1, 3, MajorVersion, MinorVersion);
  GL_VERSION_1_4 := IsVersionMet(1, 4, MajorVersion, MinorVersion);
  GL_VERSION_1_5 := IsVersionMet(1, 5, MajorVersion, MinorVersion);
  GL_VERSION_2_0 := IsVersionMet(2, 0, MajorVersion, MinorVersion);
  GL_VERSION_2_1 := IsVersionMet(2, 1, MajorVersion, MinorVersion);
  GL_VERSION_3_0 := IsVersionMet(3, 0, MajorVersion, MinorVersion);
  GL_VERSION_3_1 := IsVersionMet(3, 1, MajorVersion, MinorVersion);
  GL_VERSION_3_2 := IsVersionMet(3, 2, MajorVersion, MinorVersion);
  GL_VERSION_3_3 := IsVersionMet(3, 3, MajorVersion, MinorVersion);
  GL_VERSION_4_0 := IsVersionMet(4, 0, MajorVersion, MinorVersion);
  GL_VERSION_4_1 := IsVersionMet(4, 1, MajorVersion, MinorVersion);

  Buffer := gluGetString(GLU_VERSION);
  TrimAndSplitVersionString(Buffer, MajorVersion, MinorVersion);
  GLU_VERSION_1_1 := True;
  GLU_VERSION_1_2 := IsVersionMet(1, 2, MajorVersion, MinorVersion);
  GLU_VERSION_1_3 := IsVersionMet(1, 3, MajorVersion, MinorVersion);

  Buffer := glGetString(GL_EXTENSIONS);
  GL_ARB_blend_func_extended := CheckExtension('GL_ARB_blend_func_extended');
  GL_ARB_color_buffer_float := CheckExtension('GL_ARB_color_buffer_float');
  GL_ARB_compatibility := CheckExtension('GL_ARB_compatibility');
  GL_ARB_copy_buffer := CheckExtension('GL_ARB_copy_buffer');
  GL_ARB_debug_output := CheckExtension('GL_ARB_debug_output');
  GL_ARB_depth_buffer_float := CheckExtension('GL_ARB_depth_buffer_float');
  GL_ARB_depth_clamp := CheckExtension('GL_ARB_depth_clamp');
  GL_ARB_depth_texture := CheckExtension('GL_ARB_depth_texture');
  GL_ARB_draw_buffers := CheckExtension('GL_ARB_draw_buffers');
  GL_ARB_draw_buffers_blend := CheckExtension('GL_ARB_draw_buffers_blend');
  GL_ARB_draw_elements_base_vertex := CheckExtension('GL_ARB_draw_elements_base_vertex');
  GL_ARB_draw_indirect := CheckExtension('GL_ARB_draw_indirect');
  GL_ARB_draw_instanced := CheckExtension('GL_ARB_draw_instanced');
  GL_ARB_ES2_compatibility := CheckExtension('GL_ARB_ES2_compatibility');
  GL_ARB_explicit_attrib_location := CheckExtension('GL_ARB_explicit_attrib_location');
  GL_ARB_fragment_coord_conventions := CheckExtension('GL_ARB_fragment_coord_conventions');
  GL_ARB_fragment_program := CheckExtension('GL_ARB_fragment_program');
  GL_ARB_fragment_program_shadow := CheckExtension('GL_ARB_fragment_program_shadow');
  GL_ARB_fragment_shader := CheckExtension('GL_ARB_fragment_shader');
  GL_ARB_framebuffer_object := CheckExtension('GL_ARB_framebuffer_object');
  GL_ARB_framebuffer_sRGB := CheckExtension('GL_ARB_framebuffer_sRGB');
  GL_ARB_geometry_shader4 := CheckExtension('GL_ARB_geometry_shader4');
  GL_ARB_get_program_binary := CheckExtension('GL_ARB_get_program_binary');
  GL_ARB_gpu_shader_fp64 := CheckExtension('GL_ARB_gpu_shader_fp64');
  GL_ARB_gpu_shader5 := CheckExtension('GL_ARB_gpu_shader5');
  GL_ARB_half_float_pixel := CheckExtension('GL_ARB_half_float_pixel');
  GL_ARB_half_float_vertex := CheckExtension('GL_ARB_half_float_vertex');
  GL_ARB_imaging := CheckExtension('GL_ARB_imaging');
  GL_ARB_instanced_arrays := CheckExtension('GL_ARB_instanced_arrays');
  GL_ARB_map_buffer_range := CheckExtension('GL_ARB_map_buffer_range');
  GL_ARB_matrix_palette := CheckExtension('GL_ARB_matrix_palette');
  GL_ARB_multisample := CheckExtension('GL_ARB_multisample');
  GL_ARB_multitexture := CheckExtension('GL_ARB_multitexture');
  GL_ARB_occlusion_query := CheckExtension('GL_ARB_occlusion_query');
  GL_ARB_occlusion_query2 := CheckExtension('GL_ARB_occlusion_query2');
  GL_ARB_pixel_buffer_object := CheckExtension('GL_ARB_pixel_buffer_object');
  GL_ARB_point_parameters := CheckExtension('GL_ARB_point_parameters');
  GL_ARB_point_sprite := CheckExtension('GL_ARB_point_sprite');
  GL_ARB_provoking_vertex := CheckExtension('GL_ARB_provoking_vertex');
  GL_ARB_robustness := CheckExtension('GL_ARB_robustness');
  GL_ARB_sample_shading := CheckExtension('GL_ARB_sample_shading');
  GL_ARB_sampler_objects := CheckExtension('GL_ARB_sampler_objects');
  GL_ARB_seamless_cube_map := CheckExtension('GL_ARB_seamless_cube_map');
  GL_ARB_separate_shader_objects := CheckExtension('GL_ARB_separate_shader_objects');
  GL_ARB_shader_bit_encoding := CheckExtension('GL_ARB_shader_bit_encoding');
  GL_ARB_shader_precision := CheckExtension('GL_ARB_shader_precision');
  GL_ARB_shader_objects := CheckExtension('GL_ARB_shader_objects');
  GL_ARB_shader_stencil_export := CheckExtension('GL_ARB_shader_stencil_export');
  GL_ARB_shader_subroutine := CheckExtension('GL_ARB_shader_subroutine');
  GL_ARB_shader_texture_lod := CheckExtension('GL_ARB_shader_texture_lod');
  GL_ARB_shading_language_100 := CheckExtension('GL_ARB_shading_language_100');
  GL_ARB_shadow := CheckExtension('GL_ARB_shadow');
  GL_ARB_shadow_ambient := CheckExtension('GL_ARB_shadow_ambient');
  GL_ARB_sync := CheckExtension('GL_ARB_sync');
  GL_ARB_tessellation_shader := CheckExtension('GL_ARB_tessellation_shader');
  GL_ARB_texture_border_clamp := CheckExtension('GL_ARB_texture_border_clamp');
  GL_ARB_texture_buffer_object := CheckExtension('GL_ARB_texture_buffer_object');
  GL_ARB_texture_buffer_object_rgb32 := CheckExtension('GL_ARB_texture_buffer_object_rgb32');
  GL_ARB_texture_compression := CheckExtension('GL_ARB_texture_compression');
  GL_ARB_texture_compression_rgtc := CheckExtension('GL_ARB_texture_compression_rgtc');
  GL_ARB_texture_cube_map := CheckExtension('GL_ARB_texture_cube_map');
  GL_ARB_texture_cube_map_array := CheckExtension('GL_ARB_texture_cube_map_array');
  GL_ARB_texture_env_add := CheckExtension('GL_ARB_texture_env_add');
  GL_ARB_texture_env_combine := CheckExtension('GL_ARB_texture_env_combine');
  GL_ARB_texture_env_crossbar := CheckExtension('GL_ARB_texture_env_crossbar');
  GL_ARB_texture_env_dot3 := CheckExtension('GL_ARB_texture_env_dot3');
  GL_ARB_texture_float := CheckExtension('GL_ARB_texture_float');
  GL_ARB_texture_gather := CheckExtension('GL_ARB_texture_gather');
  GL_ARB_texture_mirrored_repeat := CheckExtension('GL_ARB_texture_mirrored_repeat');
  GL_ARB_texture_multisample := CheckExtension('GL_ARB_texture_multisample');
  GL_ARB_texture_non_power_of_two := CheckExtension('GL_ARB_texture_non_power_of_two');
  GL_ARB_texture_query_lod := CheckExtension('GL_ARB_texture_query_lod');
  GL_ARB_texture_rectangle := CheckExtension('GL_ARB_texture_rectangle');
  GL_ARB_texture_rg := CheckExtension('GL_ARB_texture_rg');
  GL_ARB_texture_rgb10_a2ui := CheckExtension('GL_ARB_texture_rgb10_a2ui');
  GL_ARB_texture_swizzle := CheckExtension('GL_ARB_texture_swizzle');
  GL_ARB_timer_query := CheckExtension('GL_ARB_timer_query');
  GL_ARB_transform_feedback2 := CheckExtension('GL_ARB_transform_feedback2');
  GL_ARB_transform_feedback3 := CheckExtension('GL_ARB_transform_feedback3');
  GL_ARB_transpose_matrix := CheckExtension('GL_ARB_transpose_matrix');
  GL_ARB_uniform_buffer_object := CheckExtension('GL_ARB_uniform_buffer_object');
  GL_ARB_vertex_array_bgra := CheckExtension('GL_ARB_vertex_array_bgra');
  GL_ARB_vertex_array_object := CheckExtension('GL_ARB_vertex_array_object');
  GL_ARB_vertex_attrib_64bit := CheckExtension('GL_ARB_vertex_attrib_64bit');
  GL_ARB_vertex_blend := CheckExtension('GL_ARB_vertex_blend');
  GL_ARB_vertex_buffer_object := CheckExtension('GL_ARB_vertex_buffer_object');
  GL_ARB_vertex_program := CheckExtension('GL_ARB_vertex_program');
  GL_ARB_vertex_shader := CheckExtension('GL_ARB_vertex_shader');
  GL_ARB_vertex_type_2_10_10_10_rev := CheckExtension('GL_ARB_vertex_type_2_10_10_10_rev');
  GL_ARB_viewport_array := CheckExtension('GL_ARB_viewport_array');
  GL_ARB_window_pos := CheckExtension('GL_ARB_window_pos');
  GL_ARB_texture_compression_bptc := CheckExtension('GL_ARB_texture_compression_bptc');
  GL_3DFX_multisample := CheckExtension('GL_3DFX_multisample');
  GL_3DFX_tbuffer := CheckExtension('GL_3DFX_tbuffer');
  GL_3DFX_texture_compression_FXT1 := CheckExtension('GL_3DFX_texture_compression_FXT1');
  GL_ATI_draw_buffers := CheckExtension('GL_ATI_draw_buffers');
  GL_ATI_texture_compression_3dc := CheckExtension('GL_ATI_texture_compression_3dc');
  GL_ATI_texture_float := CheckExtension('GL_ATI_texture_float');
  GL_ATI_texture_mirror_once := CheckExtension('GL_ATI_texture_mirror_once');
  GL_S3_s3tc := CheckExtension('GL_S3_s3tc');
  GL_EXT_abgr := CheckExtension('GL_EXT_abgr');
  GL_EXT_bgra := CheckExtension('GL_EXT_bgra');
  GL_EXT_bindable_uniform := CheckExtension('GL_EXT_bindable_uniform');
  GL_EXT_blend_color := CheckExtension('GL_EXT_blend_color');
  GL_EXT_blend_equation_separate := CheckExtension('GL_EXT_blend_equation_separate');
  GL_EXT_blend_func_separate := CheckExtension('GL_EXT_blend_func_separate');
  GL_EXT_blend_logic_op := CheckExtension('GL_EXT_blend_logic_op');
  GL_EXT_blend_minmax := CheckExtension('GL_EXT_blend_minmax');
  GL_EXT_blend_subtract := CheckExtension('GL_EXT_blend_subtract');
  GL_EXT_Cg_shader := CheckExtension('GL_EXT_Cg_shader');
  GL_EXT_clip_volume_hint := CheckExtension('GL_EXT_clip_volume_hint');
  GL_EXT_compiled_vertex_array := CheckExtension('GL_EXT_compiled_vertex_array');
  GL_EXT_copy_texture := CheckExtension('GL_EXT_copy_texture');
  GL_EXT_depth_bounds_test := CheckExtension('GL_EXT_depth_bounds_test');
  GL_EXT_draw_buffers2 := CheckExtension('GL_EXT_draw_buffers2');
  GL_EXT_draw_instanced := CheckExtension('GL_EXT_draw_instanced');
  GL_EXT_draw_range_elements := CheckExtension('GL_EXT_draw_range_elements');
  GL_EXT_fog_coord := CheckExtension('GL_EXT_fog_coord');
  GL_EXT_framebuffer_blit := CheckExtension('GL_EXT_framebuffer_blit');
  GL_EXT_framebuffer_multisample := CheckExtension('GL_EXT_framebuffer_multisample');
  GL_EXT_framebuffer_object := CheckExtension('GL_EXT_framebuffer_object');
  GL_EXT_framebuffer_sRGB := CheckExtension('GL_EXT_framebuffer_sRGB');
  GL_EXT_geometry_shader4 := CheckExtension('GL_EXT_geometry_shader4');
  GL_EXT_gpu_program_parameters := CheckExtension('GL_EXT_gpu_program_parameters');
  GL_EXT_gpu_shader4 := CheckExtension('GL_EXT_gpu_shader4');
  GL_EXT_multi_draw_arrays := CheckExtension('GL_EXT_multi_draw_arrays');
  GL_EXT_multisample := CheckExtension('GL_EXT_multisample');
  GL_EXT_packed_depth_stencil := CheckExtension('GL_EXT_packed_depth_stencil');
  GL_EXT_packed_float := CheckExtension('GL_EXT_packed_float');
  GL_EXT_packed_pixels := CheckExtension('GL_EXT_packed_pixels');
  GL_EXT_paletted_texture := CheckExtension('GL_EXT_paletted_texture');
  GL_EXT_pixel_buffer_object := CheckExtension('GL_EXT_pixel_buffer_object');
  GL_EXT_polygon_offset := CheckExtension('GL_EXT_polygon_offset');
  GL_EXT_rescale_normal := CheckExtension('GL_EXT_rescale_normal');
  GL_EXT_secondary_color := CheckExtension('GL_EXT_secondary_color');
  GL_EXT_separate_specular_color := CheckExtension('GL_EXT_separate_specular_color');
  GL_EXT_shadow_funcs := CheckExtension('GL_EXT_shadow_funcs');
  GL_EXT_shared_texture_palette := CheckExtension('GL_EXT_shared_texture_palette');
  GL_EXT_stencil_clear_tag := CheckExtension('GL_EXT_stencil_clear_tag');
  GL_EXT_stencil_two_side := CheckExtension('EXT_stencil_two_side');
  GL_EXT_stencil_wrap := CheckExtension('GL_EXT_stencil_wrap');
  GL_EXT_texture3D := CheckExtension('GL_EXT_texture3D');
  GL_EXT_texture_array := CheckExtension('GL_EXT_texture_array');
  GL_EXT_texture_buffer_object := CheckExtension('GL_EXT_texture_buffer_object');
  GL_EXT_texture_compression_latc := CheckExtension('GL_EXT_texture_compression_latc');
  GL_EXT_texture_compression_rgtc := CheckExtension('GL_EXT_texture_compression_rgtc');
  GL_EXT_texture_compression_s3tc := CheckExtension('GL_EXT_texture_compression_s3tc');
  GL_EXT_texture_cube_map := CheckExtension('GL_EXT_texture_cube_map');
  GL_EXT_texture_edge_clamp := CheckExtension('GL_EXT_texture_edge_clamp');
  GL_EXT_texture_env_add := CheckExtension('GL_EXT_texture_env_add');
  GL_EXT_texture_env_combine := CheckExtension('GL_EXT_texture_env_combine');
  GL_EXT_texture_env_dot3 := CheckExtension('GL_EXT_texture_env_dot3');
  GL_EXT_texture_filter_anisotropic := CheckExtension('GL_EXT_texture_filter_anisotropic');
  if GL_EXT_texture_filter_anisotropic then
    glGetFloatv(GL_MAX_TEXTURE_MAX_ANISOTROPY_EXT, @vMaxAnisotropy)
  else
    vMaxAnisotropy := 1;
  GL_EXT_texture_integer := CheckExtension('GL_EXT_texture_integer');
  GL_EXT_texture_lod := CheckExtension('GL_EXT_texture_lod');
  GL_EXT_texture_lod_bias := CheckExtension('GL_EXT_texture_lod_bias');
  GL_EXT_texture_mirror_clamp := CheckExtension('GL_EXT_texture_mirror_clamp');
  GL_EXT_texture_object := CheckExtension('GL_EXT_texture_object');
  GL_EXT_texture_rectangle := CheckExtension('GL_EXT_texture_rectangle');
  GL_EXT_texture_sRGB := CheckExtension('GL_EXT_texture_sRGB');
  GL_EXT_texture_shared_exponent := CheckExtension('GL_EXT_texture_shared_exponent');
  GL_EXT_timer_query := CheckExtension('GL_EXT_timer_query');
  GL_EXT_transform_feedback := CheckExtension('GL_EXT_transform_feedback');
  GL_EXT_vertex_array := CheckExtension('GL_EXT_vertex_array');
  GL_HP_occlusion_test := CheckExtension('GL_HP_occlusion_test');
  GL_IBM_rasterpos_clip := CheckExtension('GL_IBM_rasterpos_clip');
  GL_KTX_buffer_region := CheckExtension('GL_KTX_buffer_region');
  GL_MESA_resize_buffers := CheckExtension('GL_MESA_resize_buffers');
  GL_NV_blend_square := CheckExtension('GL_NV_blend_square');
  GL_NV_conditional_render := CheckExtension('GL_NV_conditional_render');
  GL_NV_copy_image := CheckExtension('GL_NV_copy_image');
  GL_NV_depth_buffer_float := CheckExtension('GL_NV_depth_buffer_float');
  GL_NV_fence := CheckExtension('GL_NV_fence');
  GL_NV_float_buffer := CheckExtension('GL_NV_float_buffer');
  GL_NV_fog_distance := CheckExtension('GL_NV_fog_distance');
  GL_NV_geometry_program4 := CheckExtension('GL_NV_geometry_program4');
  GL_NV_light_max_exponent := CheckExtension('GL_NV_light_max_exponent');
  GL_NV_multisample_filter_hint := CheckExtension('GL_NV_multisample_filter_hint');
  GL_NV_occlusion_query := CheckExtension('GL_NV_occlusion_query');
  GL_NV_point_sprite := CheckExtension('GL_NV_point_sprite');
  GL_NV_primitive_restart := CheckExtension('GL_NV_primitive_restart');
  GL_NV_register_combiners := CheckExtension('GL_NV_register_combiners');
  GL_NV_shader_buffer_load := CheckExtension('GL_NV_shader_buffer_load');
  GL_NV_texgen_reflection := CheckExtension('GL_NV_texgen_reflection');
  GL_NV_texture_compression_vtc := CheckExtension('GL_NV_texture_compression_vtc');
  GL_NV_texture_env_combine4 := CheckExtension('GL_NV_texture_env_combine4');
  GL_NV_texture_rectangle := CheckExtension('GL_NV_texture_rectangle');
  GL_NV_texture_shader := CheckExtension('GL_NV_texture_shader');
  GL_NV_texture_shader2 := CheckExtension('GL_NV_texture_shader2');
  GL_NV_texture_shader3 := CheckExtension('GL_NV_texture_shader3');
  GL_NV_transform_feedback := CheckExtension('GL_NV_transform_feedback');
  GL_NV_vertex_array_range := CheckExtension('GL_NV_vertex_array_range');
  GL_NV_vertex_array_range2 := CheckExtension('GL_NV_vertex_array_range2');
  GL_NV_vertex_buffer_unified_memory := CheckExtension('GL_NV_vertex_buffer_unified_memory');
  GL_NV_vertex_program := CheckExtension('GL_NV_vertex_program');
  GL_NV_framebuffer_multisample_coverage := CheckExtension('GL_NV_framebuffer_multisample_coverage');
  GL_SGI_color_matrix := CheckExtension('GL_SGI_color_matrix');
  GL_SGIS_generate_mipmap := CheckExtension('GL_SGIS_generate_mipmap');
  GL_SGIS_multisample := CheckExtension('GL_SGIS_multisample');
  GL_SGIS_texture_border_clamp := CheckExtension('GL_SGIS_texture_border_clamp');
  GL_SGIS_texture_color_mask := CheckExtension('GL_SGIS_texture_color_mask');
  GL_SGIS_texture_edge_clamp := CheckExtension('GL_SGIS_texture_edge_clamp');
  GL_SGIS_texture_lod := CheckExtension('GL_SGIS_texture_lod');
  GL_SGIX_depth_texture := CheckExtension('GL_SGIX_depth_texture');
  GL_SGIX_shadow := CheckExtension('GL_SGIX_shadow');
  GL_SGIX_shadow_ambient := CheckExtension('GL_SGIX_shadow_ambient');
  GL_AMD_vertex_shader_tessellator := CheckExtension('GL_AMD_vertex_shader_tessellator');
  GL_WIN_swap_hint := CheckExtension('GL_WIN_swap_hint');
  GL_GREMEDY_frame_terminator := CheckExtension('GL_GREMEDY_frame_terminator');
  GL_GREMEDY_string_marker := CheckExtension('GL_GREMEDY_string_marker');

  Buffer := gluGetString(GLU_EXTENSIONS);
  GLU_EXT_nurbs_tessellator := CheckExtension('GLU_EXT_nurbs_tessellator');
  GLU_EXT_object_space_tess := CheckExtension('GLU_EXT_object_space_tess');
  GLU_EXT_TEXTURE := CheckExtension('GLU_EXT_TEXTURE');
{$IFDEF LINUX}
  ReadGLXImplementationProperties;
{$ELSE}
  ReadWGLImplementationProperties;
{$ENDIF}
end;
{ @end $4BAAB8 }

{$IFDEF LINUX}
procedure ReadGLXImplementationProperties;
var
  Display: PDisplay;
  Buffer: AnsiString;
  MajorVersion, MinorVersion: Integer;

  function CheckExtension(const Extension: AnsiString): Boolean;
  var
    ExtPos: Integer;
  begin
    ExtPos := Pos(Extension, Buffer);
    Result := ExtPos > 0;
    if Result then
      Result := (ExtPos + Length(Extension) - 1 = Length(Buffer)) or
        (Buffer[ExtPos + Length(Extension)] = ' ');
  end;

begin
  Display := glXGetCurrentDisplay;
  Buffer := glXQueryServerString(Display, XDefaultScreen(Display), GLX_VERSION);
  TrimAndSplitVersionString(Buffer, MajorVersion, MinorVersion);
  GLX_VERSION_1_1 := IsVersionMet(1, 1, MajorVersion, MinorVersion);
  GLX_VERSION_1_2 := IsVersionMet(1, 2, MajorVersion, MinorVersion);
  GLX_VERSION_1_3 := IsVersionMet(1, 3, MajorVersion, MinorVersion);
  GLX_VERSION_1_4 := IsVersionMet(1, 4, MajorVersion, MinorVersion);
  GL_VERSION_1_0 := True;
  GL_VERSION_1_1 := GLX_VERSION_1_1;
  GL_VERSION_1_2 := GLX_VERSION_1_2;
  GL_VERSION_1_3 := GLX_VERSION_1_3;
  GL_VERSION_1_4 := GLX_VERSION_1_4;
  if Assigned(@glXQueryExtensionsString) then Buffer := glXQueryExtensionsString(Display, 0)
  else Buffer := '';
  GLX_ARB_create_context := CheckExtension('GLX_ARB_create_context');
  GLX_ARB_create_context_profile := CheckExtension('GLX_ARB_create_context_profile');
  GLX_ARB_framebuffer_sRGB := CheckExtension('GLX_ARB_framebuffer_sRGB');
  GLX_EXT_framebuffer_sRGB := CheckExtension('GLX_EXT_framebuffer_sRGB');
  GLX_EXT_fbconfig_packed_float := CheckExtension('GLX_EXT_fbconfig_packed_float');
  GLX_SGI_swap_control := CheckExtension('GLX_SGI_swap_control');
  GLX_ARB_multisample := CheckExtension('GLX_ARB_multisample');
  GLX_SGIS_multisample := CheckExtension('GLX_SGIS_multisample');
  GLX_EXT_visual_info := CheckExtension('GLX_EXT_visual_info');
  GLX_SGI_video_sync := CheckExtension('GLX_SGI_video_sync');
  GLX_SGI_make_current_read := CheckExtension('GLX_SGI_make_current_read');
  GLX_SGIX_video_source := CheckExtension('GLX_SGIX_video_source');
  GLX_EXT_visual_rating := CheckExtension('GLX_EXT_visual_rating');
  GLX_EXT_import_context := CheckExtension('GLX_EXT_import_context');
  GLX_SGIX_fbconfig := CheckExtension('GLX_SGIX_fbconfig');
  GLX_SGIX_pbuffer := CheckExtension('GLX_SGIX_pbuffer');
  GLX_SGI_cushion := CheckExtension('GLX_SGI_cushion');
  GLX_SGIX_video_resize := CheckExtension('GLX_SGIX_video_resize');
  GLX_SGIX_dmbuffer := CheckExtension('GLX_SGIX_dmbuffer');
  GLX_SGIX_swap_group := CheckExtension('GLX_SGIX_swap_group');
  GLX_SGIX_swap_barrier := CheckExtension('GLX_SGIX_swap_barrier');
  GLX_SGIS_blended_overlay := CheckExtension('GLX_SGIS_blended_overlay');
  GLX_SGIS_shared_multisample := CheckExtension('GLX_SGIS_shared_multisample');
  GLX_SUN_get_transparent_index := CheckExtension('GLX_SUN_get_transparent_index');
  GLX_3DFX_multisample := CheckExtension('GLX_3DFX_multisample');
  GLX_MESA_copy_sub_buffer := CheckExtension('GLX_MESA_copy_sub_buffer');
  GLX_MESA_pixmap_colormap := CheckExtension('GLX_MESA_pixmap_colormap');
  GLX_MESA_release_buffers := CheckExtension('GLX_MESA_release_buffers');
  GLX_MESA_set_3dfx_mode := CheckExtension('GLX_MESA_set_3dfx_mode');
  GLX_SGIX_visual_select_group := CheckExtension('GLX_SGIX_visual_select_group');
  GLX_SGIX_hyperpipe := CheckExtension('GLX_SGIX_hyperpipe');
  GLX_NV_multisample_coverage := CheckExtension('GLX_NV_multisample_coverage');
end;
{$ELSE}
{ @routine $4BD754 ReadWGLImplementationProperties }
procedure ReadWGLImplementationProperties;
var
  Buffer: AnsiString;

  // @nested $4BD6F8 CheckWGLExtension
  function CheckWGLExtension(const Extension: AnsiString): Boolean; // @addr $4BD6F8
  var
    ExtPos: Integer;
  begin
    ExtPos := Pos(Extension, Buffer);
    Result := ExtPos > 0;
    if Result then
      Result := (ExtPos + Length(Extension) - 1 = Length(Buffer)) or
        (Buffer[ExtPos + Length(Extension)] = ' ');
  end;

begin
  if Assigned(wglGetExtensionsStringARB) then
    Buffer := wglGetExtensionsStringARB(wglGetCurrentDC)
  else
    Buffer := '';
  WGL_ARB_buffer_region := CheckWGLExtension('WGL_ARB_buffer_region');
  WGL_ARB_create_context := CheckWGLExtension('WGL_ARB_create_context');
  WGL_ARB_create_context_profile := CheckWGLExtension('WGL_ARB_create_context_profile');
  WGL_ARB_extensions_string := CheckWGLExtension('WGL_ARB_extensions_string');
  WGL_ARB_framebuffer_sRGB := CheckWGLExtension('WGL_ARB_framebuffer_sRGB');
  WGL_ARB_make_current_read := CheckWGLExtension('WGL_ARB_make_current_read');
  WGL_ARB_multisample := CheckWGLExtension('WGL_ARB_multisample');
  WGL_ARB_pbuffer := CheckWGLExtension('WGL_ARB_pbuffer');
  WGL_ARB_pixel_format := CheckWGLExtension('WGL_ARB_pixel_format');
  WGL_ARB_pixel_format_float := CheckWGLExtension('WGL_ARB_pixel_format_float');
  WGL_ARB_render_texture := CheckWGLExtension('WGL_ARB_render_texture');
  WGL_ATI_pixel_format_float := CheckWGLExtension('WGL_ATI_pixel_format_float');
  WGL_EXT_framebuffer_sRGB := CheckWGLExtension('WGL_EXT_framebuffer_sRGB');
  WGL_EXT_pixel_format_packed_float := CheckWGLExtension('WGL_EXT_pixel_format_packed_float');
  WGL_EXT_swap_control := CheckWGLExtension('WGL_EXT_swap_control');
  WGL_NV_gpu_affinity := CheckWGLExtension('WGL_NV_gpu_affinity');
  WGL_NV_render_depth_texture := CheckWGLExtension('WGL_NV_render_depth_texture');
  WGL_NV_render_texture_rectangle := CheckWGLExtension('WGL_NV_render_texture_rectangle');
  WGL_NV_float_buffer := CheckWGLExtension('WGL_NV_float_buffer');
end;
{ @end $4BD754 }
{$ENDIF}

{ @routine $4BDB78 CloseOpenGL }
procedure CloseOpenGL;
begin
  if OpenGLLibrary <> 0 then
  begin
    FreeLibrary(OpenGLLibrary);
    OpenGLLibrary := 0;
  end;
  if GLULibrary <> 0 then
  begin
    FreeLibrary(GLULibrary);
    GLULibrary := 0;
  end;
end;
{ @end $4BDB78 }

{ @routine $4BDBB0 InitOpenGL }
function InitOpenGL: Boolean;
begin
  if (OpenGLLibrary = 0) or (GLULibrary = 0) then
    Result := InitOpenGLFromLibrary(OpenGLLibName, GLULibName)
  else
    Result := True;
end;
{ @end $4BDBB0 }

{ @routine $4BDC04 InitOpenGLFromLibrary }
function InitOpenGLFromLibrary(const OpenGLName, GLUName: AnsiString): Boolean;
begin
  Result := False;
  CloseOpenGL;
  OpenGLLibrary := LoadLibrary(PChar(OpenGLName));
  GLULibrary := LoadLibrary(PChar(GLUName));
{$IFDEF LINUX}
  if OpenGLLibrary = 0 then OpenGLLibrary := LoadLibrary(PChar(OpenGLName + '.1'));
  if GLULibrary = 0 then GLULibrary := LoadLibrary(PChar(GLUName + '.1'));
{$ENDIF}
  if (OpenGLLibrary <> 0) and (GLULibrary <> 0) then
    Result := True
  else
  begin
    if OpenGLLibrary <> 0 then
      FreeLibrary(OpenGLLibrary);
    if GLULibrary <> 0 then
      FreeLibrary(GLULibrary);
  end;
end;
{ @end $4BDC04 }

function IsOpenGLInitialized: Boolean;
begin
  Result := OpenGLLibrary <> 0;
end;

procedure UnloadOpenGL;
begin
  CloseOpenGL;
end;

{ @routine $4BDC7C LoadOpenGL }
function LoadOpenGL: Boolean;
begin
  Result := InitOpenGL;
end;
{ @end $4BDC7C }

function LoadOpenGLFromLibrary(OpenGLName, GLUName: AnsiString): Boolean;
begin
  Result := InitOpenGLFromLibrary(OpenGLName, GLUName);
end;

function IsOpenGLLoaded: Boolean;
begin
  Result := IsOpenGLInitialized;
end;

{ @routine $4BDC84 IsMesaGL }
function IsMesaGL: Boolean;
begin
  Result := GLGetProcAddress('glResizeBuffersMESA') <> nil;
end;
{ @end $4BDC84 }

// @unit-initialization $4BDD10
function IsOpenGLVersionMet(MajorVersion, MinorVersion: Integer): Boolean;
var
  Version: AnsiString;
  Major, Minor: Integer;
begin
  Version := glGetString(GL_VERSION);
  TrimAndSplitVersionString(Version, Major, Minor);
  Result := IsVersionMet(MajorVersion, MinorVersion, Major, Minor);
end;

initialization
  {$IFDEF LINUX}
  SetExceptionMask([exInvalidOp..exPrecision]);
  {$ELSE}
  Set8087CW($133F);
  {$IFDEF CPUX86_64}
  SetExceptionMask([exInvalidOp..exPrecision]);
  {$ENDIF}
  {$ENDIF}
// @unit-finalization $4BDCA8
finalization
  CloseOpenGL;
end.
