meta:
  id: bftl
  title: bFTL file format
  endian: be

seq:
- id: header
  type: hdr
- id: trailer
  size-eos: true

instances:
  data:
    pos: header.data_start
    type: data_t
    size: header.data_end - header.data_start

  relocations:
    pos: header.reloc_start
    type: u4
    repeat: expr
    repeat-expr: header.reloc_count

  code:
    pos: header.entry
    size: header.data_start - header.entry

types:
  hdr:
    seq:
    - id: magic
      contents: bFLT
    - id: rev
      type: u4
    - id: entry
      type: u4
    - id: data_start
      type: u4
    - id: data_end
      type: u4
    - id: bss_end
      type: u4
    - id: stack_size
      type: u4
    - id: reloc_start
      type: u4
    - id: reloc_count
      type: u4
    - id: flags
      type: u4
      enum: flags
    - id: build_date
      type: u4
    - id: filler
      type: u4
      repeat: expr
      repeat-expr: 5
  data_t:
    seq:
    - id: ptr
      type: u4le
      repeat: until
      repeat-until: _ == 0xffffffff
    - id: data
      size-eos: true

enums:
  flags:
    0x1: flat_flag_ram
    0x2: flat_flag_gotpic
    0x4: flat_flag_gzip
    0x8: flat_flag_gzdata
    0x10: flat_flag_ktrace
