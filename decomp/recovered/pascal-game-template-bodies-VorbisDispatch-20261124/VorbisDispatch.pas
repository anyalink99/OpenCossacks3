unit VorbisDispatch;

interface

uses Windows;

var
  OggModule: HMODULE;
  Entry_oggpack_writeinit: Pointer;
  Entry_oggpack_reset: Pointer;
  Entry_oggpack_writeclear: Pointer;
  Entry_oggpack_readinit: Pointer;
  Entry_oggpack_write: Pointer;
  Entry_oggpack_look: Pointer;
  Entry_oggpack_look_huff: Pointer;
  Entry_oggpack_look1: Pointer;
  Entry_oggpack_adv: Pointer;
  Entry_oggpack_adv_huff: Pointer;
  Entry_oggpack_adv1: Pointer;
  Entry_oggpack_read: Pointer;
  Entry_oggpack_read1: Pointer;
  Entry_oggpack_bytes: Pointer;
  Entry_oggpack_bits: Pointer;
  Entry_oggpack_get_buffer: Pointer;
  Entry_ogg_stream_packetin: Pointer;
  Entry_ogg_stream_pageout: Pointer;
  Entry_ogg_stream_flush: Pointer;
  Entry_ogg_sync_init: Pointer;
  Entry_ogg_sync_clear: Pointer;
  Entry_ogg_sync_reset: Pointer;
  Entry_ogg_sync_destroy: Pointer;
  Entry_ogg_sync_buffer: Pointer;
  Entry_ogg_sync_wrote: Pointer;
  Entry_ogg_sync_pageseek: Pointer;
  Entry_ogg_sync_pageout: Pointer;
  Entry_ogg_stream_pagein: Pointer;
  Entry_ogg_stream_packetout: Pointer;
  Entry_ogg_stream_packetpeek: Pointer;
  Entry_ogg_stream_init: Pointer;
  Entry_ogg_stream_clear: Pointer;
  Entry_ogg_stream_reset: Pointer;
  Entry_ogg_stream_destroy: Pointer;
  Entry_ogg_stream_eos: Pointer;
  Entry_ogg_page_version: Pointer;
  Entry_ogg_page_continued: Pointer;
  Entry_ogg_page_bos: Pointer;
  Entry_ogg_page_eos: Pointer;
  Entry_ogg_page_granulepos: Pointer;
  Entry_ogg_page_serialno: Pointer;
  Entry_ogg_page_pageno: Pointer;
  Entry_ogg_page_packets: Pointer;
  Entry_ogg_packet_clear: Pointer;
  VorbisModule: HMODULE;
  Entry_vorbis_info_init: Pointer;
  Entry_vorbis_info_clear: Pointer;
  Entry_vorbis_comment_init: Pointer;
  Entry_vorbis_comment_add: Pointer;
  Entry_vorbis_comment_add_tag: Pointer;
  Entry_vorbis_comment_query: Pointer;
  Entry_vorbis_comment_query_count: Pointer;
  Entry_vorbis_comment_clear: Pointer;
  Entry_vorbis_block_init: Pointer;
  Entry_vorbis_block_clear: Pointer;
  Entry_vorbis_dsp_clear: Pointer;
  Entry_vorbis_analysis_init: Pointer;
  Entry_vorbis_commentheader_out: Pointer;
  Entry_vorbis_analysis_headerout: Pointer;
  Entry_vorbis_analysis_buffer: Pointer;
  Entry_vorbis_analysis_wrote: Pointer;
  Entry_vorbis_analysis_blockout: Pointer;
  Entry_vorbis_analysis: Pointer;
  Entry_vorbis_synthesis_headerin: Pointer;
  Entry_vorbis_synthesis_init: Pointer;
  Entry_vorbis_synthesis: Pointer;
  Entry_vorbis_synthesis_blockin: Pointer;
  Entry_vorbis_synthesis_pcmout: Pointer;
  Entry_vorbis_synthesis_read: Pointer;
  Entry_vorbis_packet_blocksize: Pointer;
  VCEditModule: HMODULE;
  Entry_vcedit_new_state: Pointer;
  Entry_vcedit_clear: Pointer;
  Entry_vcedit_comments: Pointer;
  Entry_vcedit_open_callbacks: Pointer;
  Entry_vcedit_write: Pointer;
  Entry_vcedit_error: Pointer;
  VorbisEncModule: HMODULE;
  Entry_vorbis_encode_init: Pointer;
  Entry_vorbis_encode_ctl: Pointer;
  VorbisFileModule: HMODULE;
  Entry_ov_clear: Pointer;
  Entry_ov_open_callbacks: Pointer;
  Entry_ov_test_callbacks: Pointer;
  Entry_ov_test_open: Pointer;
  Entry_ov_bitrate: Pointer;
  Entry_ov_bitrate_instant: Pointer;
  Entry_ov_streams: Pointer;
  Entry_ov_seekable: Pointer;
  Entry_ov_serialnumber: Pointer;
  Entry_ov_raw_total: Pointer;
  Entry_ov_pcm_total: Pointer;
  Entry_ov_time_total: Pointer;
  Entry_ov_raw_seek: Pointer;
  Entry_ov_pcm_seek: Pointer;
  Entry_ov_pcm_seek_page: Pointer;
  Entry_ov_time_seek: Pointer;
  Entry_ov_time_seek_page: Pointer;
  Entry_ov_raw_tell: Pointer;
  Entry_ov_pcm_tell: Pointer;
  Entry_ov_time_tell: Pointer;
  Entry_ov_info: Pointer;
  Entry_ov_comment: Pointer;
  Entry_ov_read: Pointer;

function LoadOgg(FileName: AnsiString): Boolean;
function LoadVorbis(FileName: AnsiString): Boolean;
function LoadVCEdit(FileName: AnsiString): Boolean;
function LoadVorbisEnc(FileName: AnsiString): Boolean;
function LoadVorbisFile(FileName: AnsiString): Boolean;

implementation

function LoadOgg(FileName: AnsiString): Boolean;
begin
  Result := False;
  if OggModule <> 0 then
    Windows.FreeLibrary(OggModule);
  OggModule := Windows.LoadLibraryA(PAnsiChar(FileName));
  if OggModule <> 0 then
  begin
    Entry_oggpack_writeinit := Windows.GetProcAddress(OggModule, 'oggpack_writeinit');
    Entry_oggpack_reset := Windows.GetProcAddress(OggModule, 'oggpack_reset');
    Entry_oggpack_writeclear := Windows.GetProcAddress(OggModule, 'oggpack_writeclear');
    Entry_oggpack_readinit := Windows.GetProcAddress(OggModule, 'oggpack_readinit');
    Entry_oggpack_write := Windows.GetProcAddress(OggModule, 'oggpack_write');
    Entry_oggpack_look := Windows.GetProcAddress(OggModule, 'oggpack_look');
    Entry_oggpack_look_huff := Windows.GetProcAddress(OggModule, 'oggpack_look_huff');
    Entry_oggpack_look1 := Windows.GetProcAddress(OggModule, 'oggpack_look1');
    Entry_oggpack_adv := Windows.GetProcAddress(OggModule, 'oggpack_adv');
    Entry_oggpack_adv_huff := Windows.GetProcAddress(OggModule, 'oggpack_adv_huff');
    Entry_oggpack_adv1 := Windows.GetProcAddress(OggModule, 'oggpack_adv1');
    Entry_oggpack_read := Windows.GetProcAddress(OggModule, 'oggpack_read');
    Entry_oggpack_read1 := Windows.GetProcAddress(OggModule, 'oggpack_read1');
    Entry_oggpack_bytes := Windows.GetProcAddress(OggModule, 'oggpack_bytes');
    Entry_oggpack_bits := Windows.GetProcAddress(OggModule, 'oggpack_bits');
    Entry_oggpack_get_buffer := Windows.GetProcAddress(OggModule, 'oggpack_get_buffer');
    Entry_ogg_stream_packetin := Windows.GetProcAddress(OggModule, 'ogg_stream_packetin');
    Entry_ogg_stream_pageout := Windows.GetProcAddress(OggModule, 'ogg_stream_pageout');
    Entry_ogg_stream_flush := Windows.GetProcAddress(OggModule, 'ogg_stream_flush');
    Entry_ogg_sync_init := Windows.GetProcAddress(OggModule, 'ogg_sync_init');
    Entry_ogg_sync_clear := Windows.GetProcAddress(OggModule, 'ogg_sync_clear');
    Entry_ogg_sync_reset := Windows.GetProcAddress(OggModule, 'ogg_sync_reset');
    Entry_ogg_sync_destroy := Windows.GetProcAddress(OggModule, 'ogg_sync_destroy');
    Entry_ogg_sync_buffer := Windows.GetProcAddress(OggModule, 'ogg_sync_buffer');
    Entry_ogg_sync_wrote := Windows.GetProcAddress(OggModule, 'ogg_sync_wrote');
    Entry_ogg_sync_pageseek := Windows.GetProcAddress(OggModule, 'ogg_sync_pageseek');
    Entry_ogg_sync_pageout := Windows.GetProcAddress(OggModule, 'ogg_sync_pageout');
    Entry_ogg_stream_pagein := Windows.GetProcAddress(OggModule, 'ogg_stream_pagein');
    Entry_ogg_stream_packetout := Windows.GetProcAddress(OggModule, 'ogg_stream_packetout');
    Entry_ogg_stream_packetpeek := Windows.GetProcAddress(OggModule, 'ogg_stream_packetpeek');
    Entry_ogg_stream_init := Windows.GetProcAddress(OggModule, 'ogg_stream_init');
    Entry_ogg_stream_clear := Windows.GetProcAddress(OggModule, 'ogg_stream_clear');
    Entry_ogg_stream_reset := Windows.GetProcAddress(OggModule, 'ogg_stream_reset');
    Entry_ogg_stream_destroy := Windows.GetProcAddress(OggModule, 'ogg_stream_destroy');
    Entry_ogg_stream_eos := Windows.GetProcAddress(OggModule, 'ogg_stream_eos');
    Entry_ogg_page_version := Windows.GetProcAddress(OggModule, 'ogg_page_version');
    Entry_ogg_page_continued := Windows.GetProcAddress(OggModule, 'ogg_page_continued');
    Entry_ogg_page_bos := Windows.GetProcAddress(OggModule, 'ogg_page_bos');
    Entry_ogg_page_eos := Windows.GetProcAddress(OggModule, 'ogg_page_eos');
    Entry_ogg_page_granulepos := Windows.GetProcAddress(OggModule, 'ogg_page_granulepos');
    Entry_ogg_page_serialno := Windows.GetProcAddress(OggModule, 'ogg_page_serialno');
    Entry_ogg_page_pageno := Windows.GetProcAddress(OggModule, 'ogg_page_pageno');
    Entry_ogg_page_packets := Windows.GetProcAddress(OggModule, 'ogg_page_packets');
    Entry_ogg_packet_clear := Windows.GetProcAddress(OggModule, 'ogg_packet_clear');
    Result := True;
  end;
end;

function LoadVorbis(FileName: AnsiString): Boolean;
begin
  Result := False;
  if VorbisModule <> 0 then
    Windows.FreeLibrary(VorbisModule);
  VorbisModule := Windows.LoadLibraryA(PAnsiChar(FileName));
  if VorbisModule <> 0 then
  begin
    Entry_vorbis_info_init := Windows.GetProcAddress(VorbisModule, 'vorbis_info_init');
    Entry_vorbis_info_clear := Windows.GetProcAddress(VorbisModule, 'vorbis_info_clear');
    Entry_vorbis_comment_init := Windows.GetProcAddress(VorbisModule, 'vorbis_comment_init');
    Entry_vorbis_comment_add := Windows.GetProcAddress(VorbisModule, 'vorbis_comment_add');
    Entry_vorbis_comment_add_tag := Windows.GetProcAddress(VorbisModule, 'vorbis_comment_add_tag');
    Entry_vorbis_comment_query := Windows.GetProcAddress(VorbisModule, 'vorbis_comment_query');
    Entry_vorbis_comment_query_count := Windows.GetProcAddress(VorbisModule, 'vorbis_comment_query_count');
    Entry_vorbis_comment_clear := Windows.GetProcAddress(VorbisModule, 'vorbis_comment_clear');
    Entry_vorbis_block_init := Windows.GetProcAddress(VorbisModule, 'vorbis_block_init');
    Entry_vorbis_block_clear := Windows.GetProcAddress(VorbisModule, 'vorbis_block_clear');
    Entry_vorbis_dsp_clear := Windows.GetProcAddress(VorbisModule, 'vorbis_dsp_clear');
    Entry_vorbis_analysis_init := Windows.GetProcAddress(VorbisModule, 'vorbis_analysis_init');
    Entry_vorbis_commentheader_out := Windows.GetProcAddress(VorbisModule, 'vorbis_commentheader_out');
    Entry_vorbis_analysis_headerout := Windows.GetProcAddress(VorbisModule, 'vorbis_analysis_headerout');
    Entry_vorbis_analysis_buffer := Windows.GetProcAddress(VorbisModule, 'vorbis_analysis_buffer');
    Entry_vorbis_analysis_wrote := Windows.GetProcAddress(VorbisModule, 'vorbis_analysis_wrote');
    Entry_vorbis_analysis_blockout := Windows.GetProcAddress(VorbisModule, 'vorbis_analysis_blockout');
    Entry_vorbis_analysis := Windows.GetProcAddress(VorbisModule, 'vorbis_analysis');
    Entry_vorbis_synthesis_headerin := Windows.GetProcAddress(VorbisModule, 'vorbis_synthesis_headerin');
    Entry_vorbis_synthesis_init := Windows.GetProcAddress(VorbisModule, 'vorbis_synthesis_init');
    Entry_vorbis_synthesis := Windows.GetProcAddress(VorbisModule, 'vorbis_synthesis');
    Entry_vorbis_synthesis_blockin := Windows.GetProcAddress(VorbisModule, 'vorbis_synthesis_blockin');
    Entry_vorbis_synthesis_pcmout := Windows.GetProcAddress(VorbisModule, 'vorbis_synthesis_pcmout');
    Entry_vorbis_synthesis_read := Windows.GetProcAddress(VorbisModule, 'vorbis_synthesis_read');
    Entry_vorbis_packet_blocksize := Windows.GetProcAddress(VorbisModule, 'vorbis_packet_blocksize');
    Result := True;
  end;
end;

function LoadVCEdit(FileName: AnsiString): Boolean;
begin
  Result := False;
  if VCEditModule <> 0 then
    Windows.FreeLibrary(VCEditModule);
  VCEditModule := Windows.LoadLibraryA(PAnsiChar(FileName));
  if VCEditModule <> 0 then
  begin
    Entry_vcedit_new_state := Windows.GetProcAddress(VCEditModule, 'vcedit_new_state');
    Entry_vcedit_clear := Windows.GetProcAddress(VCEditModule, 'vcedit_clear');
    Entry_vcedit_comments := Windows.GetProcAddress(VCEditModule, 'vcedit_comments');
    Entry_vcedit_open_callbacks := Windows.GetProcAddress(VCEditModule, 'vcedit_open_callbacks');
    Entry_vcedit_write := Windows.GetProcAddress(VCEditModule, 'vcedit_write');
    Entry_vcedit_error := Windows.GetProcAddress(VCEditModule, 'vcedit_error');
    Result := True;
  end;
end;

function LoadVorbisEnc(FileName: AnsiString): Boolean;
begin
  Result := False;
  if VorbisEncModule <> 0 then
    Windows.FreeLibrary(VorbisEncModule);
  VorbisEncModule := Windows.LoadLibraryA(PAnsiChar(FileName));
  if VorbisEncModule <> 0 then
  begin
    Entry_vorbis_encode_init := Windows.GetProcAddress(VorbisEncModule, 'vorbis_encode_init');
    Entry_vorbis_encode_ctl := Windows.GetProcAddress(VorbisEncModule, 'vorbis_encode_ctl');
    Result := True;
  end;
end;

function LoadVorbisFile(FileName: AnsiString): Boolean;
begin
  Result := False;
  if VorbisFileModule <> 0 then
    Windows.FreeLibrary(VorbisFileModule);
  VorbisFileModule := Windows.LoadLibraryA(PAnsiChar(FileName));
  if VorbisFileModule <> 0 then
  begin
    Entry_ov_clear := Windows.GetProcAddress(VorbisFileModule, 'ov_clear');
    Entry_ov_open_callbacks := Windows.GetProcAddress(VorbisFileModule, 'ov_open_callbacks');
    Entry_ov_test_callbacks := Windows.GetProcAddress(VorbisFileModule, 'ov_test_callbacks');
    Entry_ov_test_open := Windows.GetProcAddress(VorbisFileModule, 'ov_test_open');
    Entry_ov_bitrate := Windows.GetProcAddress(VorbisFileModule, 'ov_bitrate');
    Entry_ov_bitrate_instant := Windows.GetProcAddress(VorbisFileModule, 'ov_bitrate_instant');
    Entry_ov_streams := Windows.GetProcAddress(VorbisFileModule, 'ov_streams');
    Entry_ov_seekable := Windows.GetProcAddress(VorbisFileModule, 'ov_seekable');
    Entry_ov_serialnumber := Windows.GetProcAddress(VorbisFileModule, 'ov_serialnumber');
    Entry_ov_raw_total := Windows.GetProcAddress(VorbisFileModule, 'ov_raw_total');
    Entry_ov_pcm_total := Windows.GetProcAddress(VorbisFileModule, 'ov_pcm_total');
    Entry_ov_time_total := Windows.GetProcAddress(VorbisFileModule, 'ov_time_total');
    Entry_ov_raw_seek := Windows.GetProcAddress(VorbisFileModule, 'ov_raw_seek');
    Entry_ov_pcm_seek := Windows.GetProcAddress(VorbisFileModule, 'ov_pcm_seek');
    Entry_ov_pcm_seek_page := Windows.GetProcAddress(VorbisFileModule, 'ov_pcm_seek_page');
    Entry_ov_time_seek := Windows.GetProcAddress(VorbisFileModule, 'ov_time_seek');
    Entry_ov_time_seek_page := Windows.GetProcAddress(VorbisFileModule, 'ov_time_seek_page');
    Entry_ov_raw_tell := Windows.GetProcAddress(VorbisFileModule, 'ov_raw_tell');
    Entry_ov_pcm_tell := Windows.GetProcAddress(VorbisFileModule, 'ov_pcm_tell');
    Entry_ov_time_tell := Windows.GetProcAddress(VorbisFileModule, 'ov_time_tell');
    Entry_ov_info := Windows.GetProcAddress(VorbisFileModule, 'ov_info');
    Entry_ov_comment := Windows.GetProcAddress(VorbisFileModule, 'ov_comment');
    Entry_ov_read := Windows.GetProcAddress(VorbisFileModule, 'ov_read');
    Result := True;
  end;
end;

end.
