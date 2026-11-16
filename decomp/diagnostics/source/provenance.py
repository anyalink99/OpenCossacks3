"""Observed byte-append provenance. No include regex or installed-file rereads."""
import base64
import copy

from decomp.diagnostics.contracts import wire


def content(raw, encoding):
    wire.check(isinstance(raw, bytes), 'Owned immutable bytes required')
    item = dict(content_b64=base64.b64encode(raw).decode('ascii'),
                sha256=wire.digest(raw), encoding=encoding)
    wire.content(item)
    return item


def resolve_merged_span(source_map, start, end):
    """Resolve a nonempty span within ONE observed insertion; never guess at EOF."""
    wire.validate_source_map(source_map)
    size = len(wire.blob(source_map['merged']['content_b64']))
    wire.uint(start, size + 1); wire.uint(end, size + 1)
    wire.check(start <= end, 'Reversed merged span')
    unknown = dict(precision='unknown', file_id=None, source_start=None, source_end=None)
    if start == end:
        return dict(unknown, reason='Empty/EOF merged span has no byte owner')
    segment = next((s for s in source_map['segments']
                    if s['merged_start'] <= start and end <= s['merged_end']), None)
    if segment is None:
        return dict(unknown, reason='Span crosses insertion boundaries')
    if segment['precision'] == 'synthetic':
        return dict(unknown, reason=segment['reason'])
    if segment['precision'] == 'anchor':
        return dict(file_id=segment['file_id'], source_start=segment['source_start'],
                    source_end=segment['source_end'], precision='anchor', reason=segment['reason'])
    offset = segment['source_start'] + start - segment['merged_start']
    return dict(file_id=segment['file_id'], source_start=offset,
                source_end=offset + end - start, precision='exact', reason='')


class SourceMapBuilder:
    """Host reference; callers must supply observations from the actual loader."""
    def __init__(self, map_id, *, encoding):
        self.map_id, self.encoding = wire.text(map_id), wire.text(encoding)
        content(b'', encoding)
        self.files, self.segments, self.locations = {}, [], {}
        self.occurrences, self.observations, self.chunks = [], [], []
        self.occurrence_ids = set()
        self.size, self.sealed = 0, False

    def writable(self):
        wire.check(not self.sealed, 'Source map is sealed')

    def add_file(self, file_id, *, path, origin, raw, encoding):
        self.writable()
        item = dict(file_id=wire.text(file_id), path=wire.text(path), origin=wire.text(origin),
                    **content(raw, encoding))
        previous = self.files.get(file_id)
        wire.check(previous is None or previous == item, 'File ID reused with different snapshot or origin')
        self.files[file_id] = item

    def append(self, occurrence_id, raw, *, file_id=None, source_start=None, source_end=None,
               precision='synthetic', reason='', outcome='read', parent_occurrence=None):
        self.writable()
        wire.text(occurrence_id)
        wire.check(occurrence_id not in self.occurrence_ids, 'Duplicate insertion occurrence')
        wire.check(parent_occurrence is None or parent_occurrence in self.occurrence_ids, 'Unknown parent occurrence')
        wire.check(isinstance(raw, bytes), 'Append must record actual inserted bytes')
        wire.check(outcome in ('read', 'empty', 'missing', 'failed', 'generated'), 'Unknown read outcome')
        if outcome in ('empty', 'missing', 'failed'):
            wire.check(not raw, 'Unsuccessful/empty read cannot claim inserted file bytes')
        segment = dict(merged_start=self.size, merged_end=self.size + len(raw), file_id=file_id,
                       source_start=source_start, source_end=source_end, precision=precision, reason=reason)
        # Validate a prospective packet before mutating builder state. Empty
        # occurrences carry operational evidence but create no byte ownership.
        if not raw:
            wire.check(precision == 'synthetic' and file_id is None and source_start is None and source_end is None,
                       'Empty occurrence must not claim a file span')
            wire.text(reason)
        tentative = self._packet(self.chunks + [raw], self.segments + ([segment] if raw else []))
        wire.validate_source_map(tentative)
        occurrence = dict(occurrence_id=occurrence_id, parent_occurrence=parent_occurrence,
                          merged_start=self.size, merged_end=self.size + len(raw), outcome=outcome,
                          file_id=file_id, reason=reason)
        self.chunks.append(raw)
        if raw: self.segments.append(segment)
        self.occurrences.append(occurrence)
        self.occurrence_ids.add(occurrence_id)
        self.size += len(raw)

    def _packet(self, chunks=None, segments=None):
        raw = b''.join(self.chunks if chunks is None else chunks)
        return dict(schema_version=1, kind='source_map', map_id=self.map_id,
                    files=list(self.files.values()), merged=content(raw, self.encoding),
                    segments=self.segments if segments is None else segments,
                    locations=list(self.locations.values()),
                    extensions=dict(observed_insertions=self.occurrences,
                                    token_observations=self.observations))

    def location(self, location_id, start, end, *, native_position1=None, raw_line=None, raw_column=None):
        self.writable()
        wire.text(location_id)
        wire.check(location_id not in self.locations and
                   all(o['location_id'] != location_id for o in self.observations), 'Duplicate source location ID')
        if native_position1 is not None:
            wire.uint(native_position1)
            wire.check(native_position1 > 0 and native_position1 - 1 == start,
                       'Native token position is 1-based; wrong merged offset')
        for coordinate in (raw_line, raw_column):
            if coordinate is not None: wire.uint(coordinate)
        resolved = resolve_merged_span(self._packet(), start, end)
        observation = dict(location_id=location_id, merged_start=start, merged_end=end,
                           native_position1=native_position1, raw_line=raw_line, raw_column=raw_column,
                           resolution=copy.deepcopy(resolved))
        self.observations.append(observation)
        if resolved['precision'] != 'unknown':
            self.locations[location_id] = dict(location_id=location_id, **resolved)
        return copy.deepcopy(resolved)

    def seal(self, compiler_input):
        self.writable()
        wire.check(isinstance(compiler_input, bytes) and compiler_input == b''.join(self.chunks),
                   'Observed appends differ from actual compiler input')
        result = self._packet()
        wire.validate_source_map(result)
        self.sealed = True
        return copy.deepcopy(result)
