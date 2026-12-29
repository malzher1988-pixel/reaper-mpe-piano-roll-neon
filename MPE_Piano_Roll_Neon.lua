-- MPE Piano Roll (ReaImGui) for REAPER
-- 16 Soft Themes (incl. Win11 Soft Dark + Neon Cyan/Violet/Pink/Green/Blue Soft — soft low-contrast dark grid hierarchy), Unified Scale Grid, Global Synced Swing 0-100%, Velocity Marquee, Clean Bar/Beat Ruler, LFO Per-Note Toggle, Pressure/Slide/ModWheel

if not reaper.ImGui_CreateContext then
  reaper.ShowMessageBox("ReaImGui not found. Install 'ReaImGui' via ReaPack first.", "MPE Piano Roll", 0)
  return
end

local ImGui = reaper
local ctx = ImGui.ImGui_CreateContext("MPE Piano Roll")

local MIN_MIDI, MAX_MIDI = 24, 96
local NOTE_NAMES = {"C", "C#", "D", "D#", "E", "F", "F#", "G", "G#", "A", "A#", "B"}

local THEMES = {
  {
    name = "Beige & Purple",
    win_bg = 0xE3E0D8FF, popup_bg = 0xEBE9E2FF, text = 0x333A45FF,
    btn = 0xD6D3CBFF, btn_hov = 0xC7DDD1FF, btn_act = 0x7AC4A4FF,
    frame = 0xEBE9E2FF, frame_hov = 0xDED8ECFF, accent = 0x7E6BB8FF,
    ruler_l = 0xF5DEC8FF, ruler_r = 0xFDEBD8FF, ruler_txt = 0x8A3B12FF, ruler_ln = 0xE0C2A4FF,
    loop_bg = 0xD5D2CAFF, loop_fill = 0x7AC4A4CC, loop_rim = 0x3A8E6BFF,
    grid_w = 0xEBE9E2FF, grid_w2 = 0xE5E2DAFF, grid_b = 0xDFDDD5FF, grid_t = 0xF5E3E4FF,
    grid_ln_h = 0xD2CFC7FF, grid_ln_v = 0xBDB9B0FF, grid_ln_sub = 0xDBD8D0FF,
    key_w = 0xE5E2DAFF, key_b = 0xD6D3CBFF, key_t = 0xEFE1E2FF,
    note = 0x7EC8A799, note_rim = 0x3A8E6BFF, note_sel = 0xB7A4E3AA, note_sel_rim = 0x6E56B5FF, note_txt = 0x262B33FF,
    sb_bg = 0xD5D2CAFF, sb_thumb = 0x9CA3AFFF,
  },
  {
    name = "Sky & Rose",
    win_bg = 0xDCE8F2FF, popup_bg = 0xE6EFF7FF, text = 0x344252FF,
    btn = 0xCDDCE9FF, btn_hov = 0xF0D2DCFF, btn_act = 0xE59EB5FF,
    frame = 0xE6EFF7FF, frame_hov = 0xEBD8E2FF, accent = 0xD8829DFF,
    ruler_l = 0xEBD5DEFF, ruler_r = 0xF4E4EBFF, ruler_txt = 0x7A3E54FF, ruler_ln = 0xDEC4CEFF,
    loop_bg = 0xCEDAE6FF, loop_fill = 0xE59EB5CC, loop_rim = 0xC26D89FF,
    grid_w = 0xE6EFF7FF, grid_w2 = 0xE0EAF3FF, grid_b = 0xDAE5F0FF, grid_t = 0xF2E2E9FF,
    grid_ln_h = 0xCCD8E4FF, grid_ln_v = 0xB6C6D6FF, grid_ln_sub = 0xD6E1ECFF,
    key_w = 0xE1EBF4FF, key_b = 0xCFDCE8FF, key_t = 0xEEDCE4FF,
    note = 0xE6A4B899, note_rim = 0xC26D89FF, note_sel = 0x89B8DFAA, note_sel_rim = 0x4E83B0FF, note_txt = 0x2B3745FF,
    sb_bg = 0xCEDAE6FF, sb_thumb = 0x94A8BDFF,
  },
  {
    name = "Navy & Green",
    win_bg = 0x263242FF, popup_bg = 0x2D3B4EFF, text = 0xC5D3E2FF,
    btn = 0x314054FF, btn_hov = 0x3A4F61FF, btn_act = 0x4D9E7EFF,
    frame = 0x2D3B4EFF, frame_hov = 0x364A5CFF, accent = 0x5FB894FF,
    ruler_l = 0x2A3748FF, ruler_r = 0x2E3C4FFF, ruler_txt = 0x8CD4B4FF, ruler_ln = 0x1D2733FF,
    loop_bg = 0x212B38FF, loop_fill = 0x4D9E7EAA, loop_rim = 0x6EC4A0FF,
    grid_w = 0x2B3849FF, grid_w2 = 0x273343FF, grid_b = 0x232E3CFF, grid_t = 0x2E404DFF,
    grid_ln_h = 0x1C2530FF, grid_ln_v = 0x18202AFF, grid_ln_sub = 0x202A37FF,
    key_w = 0x314054FF, key_b = 0x263242FF, key_t = 0x344B57FF,
    note = 0x5FB89488, note_rim = 0x7ED4B0FF, note_sel = 0x7AA2D6AA, note_sel_rim = 0x9FC2F0FF, note_txt = 0xEBF2F8FF,
    sb_bg = 0x212B38FF, sb_thumb = 0x455870FF,
  },
  {
    name = "Soft Slate",
    win_bg = 0x3B3E46FF, popup_bg = 0x43464FFF, text = 0xD6D8DEFF,
    btn = 0x484C56FF, btn_hov = 0x545864FF, btn_act = 0x837CA8FF,
    frame = 0x43464FFF, frame_hov = 0x4E525DFF, accent = 0x958EC2FF,
    ruler_l = 0x3F424BFF, ruler_r = 0x464953FF, ruler_txt = 0xC2C0D4FF, ruler_ln = 0x2E3037FF,
    loop_bg = 0x34373EFF, loop_fill = 0x837CA8AA, loop_rim = 0xA69FD1FF,
    grid_w = 0x42454EFF, grid_w2 = 0x3E414AFF, grid_b = 0x393C44FF, grid_t = 0x494654FF,
    grid_ln_h = 0x2F3138FF, grid_ln_v = 0x292B31FF, grid_ln_sub = 0x353840FF,
    key_w = 0x494C56FF, key_b = 0x3C3F47FF, key_t = 0x524E61FF,
    note = 0x76B09E88, note_rim = 0x92CCB9FF, note_sel = 0x9F96CCAA, note_sel_rim = 0xC2BAE8FF, note_txt = 0xF0F1F5FF,
    sb_bg = 0x34373EFF, sb_thumb = 0x5E626EFF,
  },
  {
    name = "Rose & Gray",
    win_bg = 0xDCD9DCFF, popup_bg = 0xE6E3E6FF, text = 0x3C383DFF,
    btn = 0xCFCBCEFF, btn_hov = 0xE3CDD5FF, btn_act = 0xC98EA3FF,
    frame = 0xE6E3E6FF, frame_hov = 0xE2D5DAFF, accent = 0xB87A90FF,
    ruler_l = 0xE3D2D8FF, ruler_r = 0xECE0E4FF, ruler_txt = 0x6E4252FF, ruler_ln = 0xD6BFC7FF,
    loop_bg = 0xCBC7CBFF, loop_fill = 0xC98EA3CC, loop_rim = 0xA8687EFF,
    grid_w = 0xE6E3E6FF, grid_w2 = 0xE0DCE0FF, grid_b = 0xDAD6DAFF, grid_t = 0xEFE1E6FF,
    grid_ln_h = 0xCECACFFF, grid_ln_v = 0xBAB5BBFF, grid_ln_sub = 0xD6D2D6FF,
    key_w = 0xE2DFE2FF, key_b = 0xCFCBCEFF, key_t = 0xEADCE1FF,
    note = 0xCC95A899, note_rim = 0xA8687EFF, note_sel = 0x9C98A6AA, note_sel_rim = 0x6C6875FF, note_txt = 0x2E2A2FFF,
    sb_bg = 0xCBC7CBFF, sb_thumb = 0x9C969CFF,
  },
  {
    name = "Gray & White",
    win_bg = 0xE5E7EBFF, popup_bg = 0xF3F4F6FF, text = 0x374151FF,
    btn = 0xD8DCE3FF, btn_hov = 0xCBD5E1FF, btn_act = 0x94A3B8FF,
    frame = 0xF3F4F6FF, frame_hov = 0xE2E8F0FF, accent = 0x64748BFF,
    ruler_l = 0xE2E6ECFF, ruler_r = 0xEDF0F4FF, ruler_txt = 0x475569FF, ruler_ln = 0xCBD5E1FF,
    loop_bg = 0xD1D5DBFF, loop_fill = 0x94A3B8CC, loop_rim = 0x64748BFF,
    grid_w = 0xF3F4F6FF, grid_w2 = 0xECEEF2FF, grid_b = 0xE5E7EBFF, grid_t = 0xE8ECF2FF,
    grid_ln_h = 0xD8DCE3FF, grid_ln_v = 0xC2C8D1FF, grid_ln_sub = 0xE2E5EBFF,
    key_w = 0xEFF1F5FF, key_b = 0xDCE0E6FF, key_t = 0xE2E8F0FF,
    note = 0x8FA3B899, note_rim = 0x5B7088FF, note_sel = 0xA5B4FCAA, note_sel_rim = 0x6366F1FF, note_txt = 0x1F2937FF,
    sb_bg = 0xD1D5DBFF, sb_thumb = 0x9CA3AFFF,
  },
  {
    name = "Mint & Cream",
    win_bg = 0xDCE8E2FF, popup_bg = 0xE7F0EBFF, text = 0x2F4039FF,
    btn = 0xCEDDD5FF, btn_hov = 0xBDE0D0FF, btn_act = 0x76B89CFF,
    frame = 0xE7F0EBFF, frame_hov = 0xD5E8DEFF, accent = 0x52997CFF,
    ruler_l = 0xE8E6D8FF, ruler_r = 0xF2F0E4FF, ruler_txt = 0x5C583DFF, ruler_ln = 0xD6D3C0FF,
    loop_bg = 0xCBDAD2FF, loop_fill = 0x76B89CCC, loop_rim = 0x458A6DFF,
    grid_w = 0xE7F0EBFF, grid_w2 = 0xE1EBE5FF, grid_b = 0xDAE5DFFF, grid_t = 0xE8EFE3FF,
    grid_ln_h = 0xC8D8CFFF, grid_ln_v = 0xB2C7BCFF, grid_ln_sub = 0xD4E2DAFF,
    key_w = 0xE2ECE6FF, key_b = 0xCEDDD5FF, key_t = 0xE4ECDFFF,
    note = 0x76B89C99, note_rim = 0x458A6DFF, note_sel = 0xD4B483AA, note_sel_rim = 0x9E7B46FF, note_txt = 0x24332DFF,
    sb_bg = 0xCBDAD2FF, sb_thumb = 0x8FA89BFF,
  },
  {
    name = "Lavender & Mist",
    win_bg = 0xE2E0ECFF, popup_bg = 0xECEAF4FF, text = 0x383647FF,
    btn = 0xD5D2E3FF, btn_hov = 0xCBC4E6FF, btn_act = 0x9689C9FF,
    frame = 0xECEAF4FF, frame_hov = 0xDFDBF0FF, accent = 0x7B6DB3FF,
    ruler_l = 0xE6DFECFF, ruler_r = 0xF0EAF5FF, ruler_txt = 0x524673FF, ruler_ln = 0xD4C8E0FF,
    loop_bg = 0xD2CFE0FF, loop_fill = 0x9689C9CC, loop_rim = 0x6B5CA6FF,
    grid_w = 0xECEAF4FF, grid_w2 = 0xE6E3F0FF, grid_b = 0xDFDCEBFF, grid_t = 0xF0E6F2FF,
    grid_ln_h = 0xCECADBFF, grid_ln_v = 0xB8B2C9FF, grid_ln_sub = 0xDAD6E6FF,
    key_w = 0xE8E5F2FF, key_b = 0xD5D2E3FF, key_t = 0xECE0EEFF,
    note = 0x9D91CC99, note_rim = 0x6B5CA6FF, note_sel = 0x82B8B0AA, note_sel_rim = 0x4A857CFF, note_txt = 0x2A2836FF,
    sb_bg = 0xD2CFE0FF, sb_thumb = 0x9A95ADFF,
  },
  {
    name = "Peach & Sand",
    win_bg = 0xECE0D8FF, popup_bg = 0xF5EBE4FF, text = 0x473832FF,
    btn = 0xE0D2C8FF, btn_hov = 0xEDD1C2FF, btn_act = 0xD99B7EFF,
    frame = 0xF5EBE4FF, frame_hov = 0xF0DDD2FF, accent = 0xC27858FF,
    ruler_l = 0xF0DCD0FF, ruler_r = 0xF7E8DEFF, ruler_txt = 0x7A4732FF, ruler_ln = 0xE0C6B6FF,
    loop_bg = 0xDDD0C7FF, loop_fill = 0xD99B7ECC, loop_rim = 0xB56E4FFF,
    grid_w = 0xF5EBE4FF, grid_w2 = 0xEFE4DCFF, grid_b = 0xE8DDD5FF, grid_t = 0xF5E3DCFF,
    grid_ln_h = 0xD9CBC2FF, grid_ln_v = 0xC4B2A7FF, grid_ln_sub = 0xE3D6CDFF,
    key_w = 0xF0E5DDFF, key_b = 0xE0D2C8FF, key_t = 0xF2DDD5FF,
    note = 0xD99B7E99, note_rim = 0xB56E4FFF, note_sel = 0x8FA8B8AA, note_sel_rim = 0x527185FF, note_txt = 0x362924FF,
    sb_bg = 0xDDD0C7FF, sb_thumb = 0xAD9C92FF,
  },
  {
    name = "Sage & Linen",
    win_bg = 0xE0E4DCFF, popup_bg = 0xEAECE6FF, text = 0x363D34FF,
    btn = 0xD2D8CCFF, btn_hov = 0xCAD9C3FF, btn_act = 0x84A87CFF,
    frame = 0xEAECE6FF, frame_hov = 0xDCE3D5FF, accent = 0x628A5AFF,
    ruler_l = 0xE6E4D8FF, ruler_r = 0xF0EEE4FF, ruler_txt = 0x52573EFF, ruler_ln = 0xD4D1C0FF,
    loop_bg = 0xCFD4CAFF, loop_fill = 0x84A87CCC, loop_rim = 0x587D50FF,
    grid_w = 0xEAECE6FF, grid_w2 = 0xE4E7E0FF, grid_b = 0xDDE0D8FF, grid_t = 0xEAECE0FF,
    grid_ln_h = 0xCDD2C7FF, grid_ln_v = 0xB7BEB0FF, grid_ln_sub = 0xD8DDD2FF,
    key_w = 0xE5E8E1FF, key_b = 0xD2D8CCFF, key_t = 0xE5E8DAFF,
    note = 0x84A87C99, note_rim = 0x587D50FF, note_sel = 0xC49A8AAA, note_sel_rim = 0x946553FF, note_txt = 0x293027FF,
    sb_bg =   {
    name = "Win11 Soft Dark",
    win_bg = 0x2C2E32FF, popup_bg = 0x33363BFF, text = 0xC8CCD2FF,
    btn = 0x36393EFF, btn_hov = 0x3E4248FF, btn_act = 0x7BA3C9FF,
    frame = 0x33363BFF, frame_hov = 0x3A3E44FF, accent = 0x7BA3C9FF,
    ruler_l = 0x2A2C30FF, ruler_r = 0x2E3035FF, ruler_txt = 0x9AA3AEFF, ruler_ln = 0x1E2024FF,
    loop_bg = 0x26282CFF, loop_fill = 0x7BA3C960, loop_rim = 0x9BB8D4FF,
    grid_w = 0x2F3237FF, grid_w2 = 0x2C2F34FF, grid_b = 0x282A2EFF, grid_t = 0x30343AFF,
    grid_ln_h = 0x222428FF, grid_ln_v = 0x1C1E22FF, grid_ln_sub = 0x26282CFF,
    key_w = 0x34373CFF, key_b = 0x282A2EFF, key_t = 0x32363EFF,
    note = 0x7BA3C960, note_rim = 0x9BB8D4FF, note_sel = 0x9BB0D068, note_sel_rim = 0xB0C4DCFF, note_txt = 0xD5DAE0FF,
    sb_bg = 0x26282CFF, sb_thumb = 0x4A4E56FF,
  },
  {
    name = "Neon Cyan Soft",
    win_bg = 0x2A3036FF, popup_bg = 0x323A41FF, text = 0xC5D0D6FF,
    btn = 0x364048FF, btn_hov = 0x3E4A53FF, btn_act = 0x6BB8C4FF,
    frame = 0x323A41FF, frame_hov = 0x3A444CFF, accent = 0x6BB8C4FF,
    ruler_l = 0x283036FF, ruler_r = 0x2C343AFF, ruler_txt = 0x8AADB6FF, ruler_ln = 0x1C2228FF,
    loop_bg = 0x242A30FF, loop_fill = 0x6BB8C460, loop_rim = 0x8EC8D2FF,
    grid_w = 0x2E363CFF, grid_w2 = 0x2A3238FF, grid_b = 0x262C32FF, grid_t = 0x2E3A40FF,
    grid_ln_h = 0x20262CFF, grid_ln_v = 0x1A2026FF, grid_ln_sub = 0x242A30FF,
    key_w = 0x343C44FF, key_b = 0x262C32FF, key_t = 0x2E3C44FF,
    note = 0x6BB8C45C, note_rim = 0x8EC8D2FF, note_sel = 0x7EC4CE68, note_sel_rim = 0xA4D4DCFF, note_txt = 0xD2E0E4FF,
    sb_bg = 0x242A30FF, sb_thumb = 0x465058FF,
  },
  {
    name = "Neon Violet Soft",
    win_bg = 0x2C2A32FF, popup_bg = 0x34323BFF, text = 0xCDC8D5FF,
    btn = 0x3A3644FF, btn_hov = 0x433E4EFF, btn_act = 0xA89BC8FF,
    frame = 0x34323BFF, frame_hov = 0x3C3846FF, accent = 0xA89BC8FF,
    ruler_l = 0x2A2830FF, ruler_r = 0x2E2C36FF, ruler_txt = 0xA89EBBFF, ruler_ln = 0x1E1C24FF,
    loop_bg = 0x26242CFF, loop_fill = 0xA89BC860, loop_rim = 0xBDB0D4FF,
    grid_w = 0x302E38FF, grid_w2 = 0x2C2A34FF, grid_b = 0x28262EFF, grid_t = 0x343040FF,
    grid_ln_h = 0x222028FF, grid_ln_v = 0x1C1A22FF, grid_ln_sub = 0x26242CFF,
    key_w = 0x383440FF, key_b = 0x28262EFF, key_t = 0x36324AFF,
    note = 0xA89BC85C, note_rim = 0xBDB0D4FF, note_sel = 0xB8AAD068, note_sel_rim = 0xCDC0E0FF, note_txt = 0xDED8E8FF,
    sb_bg = 0x26242CFF, sb_thumb = 0x4E4858FF,
  },
  {
    name = "Neon Pink Soft",
    win_bg = 0x302A2EFF, popup_bg = 0x383236FF, text = 0xD2C8CCFF,
    btn = 0x40383CFF, btn_hov = 0x4A4046FF, btn_act = 0xC998AEFF,
    frame = 0x383236FF, frame_hov = 0x403A40FF, accent = 0xC998AEFF,
    ruler_l = 0x2E282CFF, ruler_r = 0x322C30FF, ruler_txt = 0xB89AA8FF, ruler_ln = 0x221C20FF,
    loop_bg = 0x2A2428FF, loop_fill = 0xC998AE60, loop_rim = 0xD8B0C0FF,
    grid_w = 0x342E32FF, grid_w2 = 0x302A2EFF, grid_b = 0x2C262AFF, grid_t = 0x383034FF,
    grid_ln_h = 0x262022FF, grid_ln_v = 0x201A1CFF, grid_ln_sub = 0x2A2428FF,
    key_w = 0x3C3438FF, key_b = 0x2C262AFF, key_t = 0x3A3036FF,
    note = 0xC998AE5C, note_rim = 0xD8B0C0FF, note_sel = 0xD0A8B868, note_sel_rim = 0xE0C0CCFF, note_txt = 0xE8DCE0FF,
    sb_bg = 0x2A2428FF, sb_thumb = 0x524448FF,
  },
  {
    name = "Neon Green Soft",
    win_bg = 0x2A302CFF, popup_bg = 0x323A36FF, text = 0xC8D2CCFF,
    btn = 0x364038FF, btn_hov = 0x3E4A42FF, btn_act = 0x7BB896FF,
    frame = 0x323A36FF, frame_hov = 0x3A4440FF, accent = 0x7BB896FF,
    ruler_l = 0x282E2AFF, ruler_r = 0x2C3430FF, ruler_txt = 0x92B0A0FF, ruler_ln = 0x1C221EFF,
    loop_bg = 0x242A26FF, loop_fill = 0x7BB89660, loop_rim = 0x9AC8AEFF,
    grid_w = 0x2E3632FF, grid_w2 = 0x2A322EFF, grid_b = 0x262C28FF, grid_t = 0x2E3A34FF,
    grid_ln_h = 0x202620FF, grid_ln_v = 0x1A201AFF, grid_ln_sub = 0x242A26FF,
    key_w = 0x343C38FF, key_b = 0x262C28FF, key_t = 0x2E3C34FF,
    note = 0x7BB8965C, note_rim = 0x9AC8AEFF, note_sel = 0x8EC4A468, note_sel_rim = 0xB0D4C0FF, note_txt = 0xD4E0D8FF,
    sb_bg = 0x242A26FF, sb_thumb = 0x46504AFF,
  },
  {
    name = "Neon Blue Soft",
    win_bg = 0x2A2E36FF, popup_bg = 0x323640FF, text = 0xC6CDD6FF,
    btn = 0x363C48FF, btn_hov = 0x3E4652FF, btn_act = 0x7BA0C8FF,
    frame = 0x323640FF, frame_hov = 0x3A4050FF, accent = 0x7BA0C8FF,
    ruler_l = 0x282C34FF, ruler_r = 0x2C3038FF, ruler_txt = 0x96A8BCFF, ruler_ln = 0x1C2028FF,
    loop_bg = 0x242830FF, loop_fill = 0x7BA0C860, loop_rim = 0x9BB4D0FF,
    grid_w = 0x2E323CFF, grid_w2 = 0x2A2E38FF, grid_b = 0x262A32FF, grid_t = 0x2E3442FF,
    grid_ln_h = 0x20242CFF, grid_ln_v = 0x1A1E26FF, grid_ln_sub = 0x242830FF,
    key_w = 0x343A46FF, key_b = 0x262A32FF, key_t = 0x2E3648FF,
    note = 0x7BA0C85C, note_rim = 0x9BB4D0FF, note_sel = 0x8EACD068, note_sel_rim = 0xB0C4DCFF, note_txt = 0xD4DAE4FF,
    sb_bg = 0x242830FF, sb_thumb = 0x464E5CFF,
  }, 0x10141AFF, sb_thumb = 0x3A4660FF,
  },
}

local SCALES = {
  {id = "minor",     label = "Minor",       iv = {0,2,3,5,7,8,10}},
  {id = "major",     label = "Major",       iv = {0,2,4,5,7,9,11}},
  {id = "harm_min",  label = "Harm Minor",  iv = {0,2,3,5,7,8,11}},
  {id = "dorian",    label = "Dorian",      iv = {0,2,3,5,7,9,10}},
  {id = "phrygian",  label = "Phrygian",    iv = {0,1,3,5,7,8,10}},
  {id = "pent_min",  label = "Pent Minor",  iv = {0,3,5,7,10}},
  {id = "chromatic", label = "All (Chrom)", iv = {0,1,2,3,4,5,6,7,8,9,10,11}},
}

local SNAPS = {
  {label = "1/1", step = 16}, {label = "1/2", step = 8}, {label = "1/4", step = 4},
  {label = "1/8", step = 2},  {label = "1/16", step = 1}, {label = "1/32", step = 0.5},
  {label = "1/64", step = 0.25}, {label = "1/128", step = 0.125},
  {label = "1/4T", step = 8/3}, {label = "1/8T", step = 4/3}, {label = "1/16T", step = 2/3},
  {label = "1/4.", step = 6}, {label = "1/8.", step = 3}, {label = "1/16.", step = 1.5},
  {label = "Off", step = 0},
}

local CHORD_DB = {
  {name = "",           iv = {0, 4, 7}},
  {name = "m",          iv = {0, 3, 7}},
  {name = "dim",        iv = {0, 3, 6}},
  {name = "aug",        iv = {0, 4, 8}},
  {name = "sus2",       iv = {0, 2, 7}},
  {name = "sus4",       iv = {0, 5, 7}},
  {name = "sus2sus4",   iv = {0, 2, 5, 7}},
  {name = "5",          iv = {0, 7}},
  {name = "add2",       iv = {0, 2, 4, 7}},
  {name = "add9",       iv = {0, 4, 7, 14}},
  {name = "m(add9)",    iv = {0, 3, 7, 14}},
  {name = "add11",      iv = {0, 4, 7, 17}},
  {name = "m(add11)",   iv = {0, 3, 7, 17}},
  {name = "add13",      iv = {0, 4, 7, 21}},
  {name = "6",          iv = {0, 4, 7, 9}},
  {name = "m6",         iv = {0, 3, 7, 9}},
  {name = "6/9",        iv = {0, 4, 7, 9, 14}},
  {name = "m6/9",       iv = {0, 3, 7, 9, 14}},
  {name = "maj7",       iv = {0, 4, 7, 11}},
  {name = "7",          iv = {0, 4, 7, 10}},
  {name = "m7",         iv = {0, 3, 7, 10}},
  {name = "mMaj7",      iv = {0, 3, 7, 11}},
  {name = "dim7",       iv = {0, 3, 6, 9}},
  {name = "m7b5",       iv = {0, 3, 6, 10}},
  {name = "maj7#5",     iv = {0, 4, 8, 11}},
  {name = "7#5",        iv = {0, 4, 8, 10}},
  {name = "maj7b5",     iv = {0, 4, 6, 11}},
  {name = "7b5",        iv = {0, 4, 6, 10}},
  {name = "7sus4",      iv = {0, 5, 7, 10}},
  {name = "7sus2",      iv = {0, 2, 7, 10}},
  {name = "maj7sus4",   iv = {0, 5, 7, 11}},
  {name = "maj9",       iv = {0, 4, 7, 11, 14}},
  {name = "9",          iv = {0, 4, 7, 10, 14}},
  {name = "m9",         iv = {0, 3, 7, 10, 14}},
  {name = "mMaj9",      iv = {0, 3, 7, 11, 14}},
  {name = "7b9",        iv = {0, 4, 7, 10, 13}},
  {name = "7#9",        iv = {0, 4, 7, 10, 15}},
  {name = "7#11",       iv = {0, 4, 7, 10, 18}},
  {name = "7b13",       iv = {0, 4, 7, 10, 20}},
  {name = "9sus4",      iv = {0, 5, 7, 10, 14}},
  {name = "maj9sus4",   iv = {0, 5, 7, 11, 14}},
  {name = "maj9#11",    iv = {0, 4, 7, 11, 14, 18}},
  {name = "m9b5",       iv = {0, 3, 6, 10, 14}},
  {name = "7b9#5",      iv = {0, 4, 8, 10, 13}},
  {name = "7#9#5",      iv = {0, 4, 8, 10, 15}},
  {name = "7alt",       iv = {0, 4, 6, 8, 10, 13, 15, 20}},
  {name = "maj11",      iv = {0, 4, 7, 11, 14, 17}},
  {name = "11",         iv = {0, 4, 7, 10, 14, 17}},
  {name = "m11",        iv = {0, 3, 7, 10, 14, 17}},
  {name = "mMaj11",     iv = {0, 3, 7, 11, 14, 17}},
  {name = "11sus4",     iv = {0, 5, 7, 10, 14, 17}},
  {name = "maj13",      iv = {0, 4, 7, 11, 14, 17, 21}},
  {name = "13",         iv = {0, 4, 7, 10, 14, 17, 21}},
  {name = "m13",        iv = {0, 3, 7, 10, 14, 17, 21}},
  {name = "mMaj13",     iv = {0, 3, 7, 11, 14, 17, 21}},
  {name = "13sus4",     iv = {0, 5, 7, 10, 14, 17, 21}},
  {name = "13b9",       iv = {0, 4, 7, 10, 13, 17, 21}},
  {name = "13#11",      iv = {0, 4, 7, 10, 14, 18, 21}},
  {name = "maj7(add13)",iv = {0, 4, 7, 11, 21}},
  {name = "m7(add11)",  iv = {0, 3, 7, 10, 17}},
  {name = "7(add13)",   iv = {0, 4, 7, 10, 21}},
  {name = "7b9#11",     iv = {0, 4, 7, 10, 13, 18}},
  {name = "7#9b13",     iv = {0, 4, 7, 10, 15, 20}},
  {name = "quartal3",   iv = {0, 5, 10}},
  {name = "quartal4",   iv = {0, 5, 10, 15}},
  {name = "quintal3",   iv = {0, 7, 14}},
  {name = "cluster2",   iv = {0, 1, 2}},
  {name = "whole-tone", iv = {0, 2, 4}},
  {name = "M(addb3)",   iv = {0, 3, 4, 7}},
  {name = "m(#5)",      iv = {0, 3, 8}},
  {name = "(b5)",       iv = {0, 4, 6}},
  {name = "maj7(add11)",iv = {0, 4, 7, 11, 17}},
  {name = "m7(add13)",  iv = {0, 3, 7, 10, 21}},
}

local function make_set(arr) local t = {} for _, v in ipairs(arr) do t[v] = true end return t end
for _, sc in ipairs(SCALES) do sc.set = make_set(sc.iv) end
for _, ch in ipairs(CHORD_DB) do
  ch.mask = 0
  for _, v in ipairs(ch.iv) do ch.mask = ch.mask | (1 << (v % 12)) end
end

local function clamp(x, lo, hi) return x < lo and lo or (x > hi and hi or x) end
local function midi_name(m) return NOTE_NAMES[(m % 12) + 1] .. tostring(math.floor(m / 12) - 1) end
local function is_black(m) local p = m % 12 return p == 1 or p == 3 or p == 6 or p == 8 or p == 10 end

local notes = {}
local ghost_notes = {}
local selected_ids = {}
local selected_pts = {}
local next_id = 1
local theme_idx = 11
local scale_root = 0
local scale_idx = 7
local pitch_range = 64
local snap_idx = 5
local snap_place = true
local swing_pct = 0
local show_lines = false
local show_ghosts = true
local lane_mode = "velocity"
local fades_enabled = false
local fade_target = "pressure"
local lane_h = 128
local ruler_h = 30
local loop_bar_h = 16
local lane_ruler_h = 24
local fx_loop_h = 14
local step_px = 28
local row_h = 18
local scroll_x = 0
local scroll_y = 22 * 18
local last_roll_h = 400
local clip_len_steps = 16
local extend_clip = false
local item_start_step = 0
local last_dur = 2.0
local last_vel = 70 / 127
local auto_sync = true
local dirty = false
local status_msg = "Ready"

local key_names = {}
local rename_key_midi = nil
local rename_key_buf = ""
local rename_focus_next = false

local active_audition_midi = nil
local audition_off_time = nil

local fx_envs = {}
local active_fx_idx = 0
local fx_drag = nil
local fx_marquee = nil
local fx_group_move = false
local fx_loop_s, fx_loop_e = nil, nil
local fx_sel_s, fx_sel_e = nil, nil
local fx_edit_step = 0
local fx_clipboard = nil

local vel_marquee = nil

local function play_audition(midi, vel01, auto_off_sec)
  if active_audition_midi and active_audition_midi ~= midi then
    reaper.StuffMIDIMessage(0, 0x80, active_audition_midi, 0)
  end
  local v = clamp(math.floor((vel01 or last_vel) * 127 + 0.5), 1, 127)
  reaper.StuffMIDIMessage(0, 0x90, clamp(midi, 0, 127), v)
  active_audition_midi = midi
  audition_off_time = auto_off_sec and (reaper.time_precise() + auto_off_sec) or nil
end

local function stop_audition()
  if active_audition_midi then
    reaper.StuffMIDIMessage(0, 0x80, active_audition_midi, 0)
    active_audition_midi = nil
    audition_off_time = nil
  end
end

local function save_key_names()
  local parts = {}
  for m, nm in pairs(key_names) do
    if nm and nm ~= "" then
      parts[#parts + 1] = tostring(m) .. "=" .. nm:gsub("[|,]", " ")
    end
  end
  reaper.SetExtState("MPE_PIANO_ROLL", "key_names", table.concat(parts, "|"), true)
end

local function load_key_names()
  local raw = reaper.GetExtState("MPE_PIANO_ROLL", "key_names")
  if raw and raw ~= "" then
    for entry in raw:gmatch("[^|]+") do
      local m, nm = entry:match("^(%d+)=(.+)$")
      if m and nm then key_names[tonumber(m)] = nm end
    end
  end
end
load_key_names()

local function load_prefs()
  local raw = reaper.GetExtState("MPE_PIANO_ROLL", "view_prefs_v2")
  if raw and raw ~= "" then
    local spx, rh, sy, sni, spl, _, sr, sci, pr, thi =
      raw:match("([^,]+),([^,]+),([^,]+),([^,]+),([^,]+),([^,]+),([^,]+),([^,]+),([^,]+),?([^,]*)")
    if spx then
      step_px = clamp(tonumber(spx) or 28, 0.35, 360)
      row_h = clamp(tonumber(rh) or 18, 12, 48)
      scroll_y = math.max(0, tonumber(sy) or (22 * 18))
      snap_idx = clamp(tonumber(sni) or 5, 1, #SNAPS)
      snap_place = spl == "1"
      scale_root = clamp(tonumber(sr) or 0, 0, 11)
      scale_idx = clamp(tonumber(sci) or 7, 1, #SCALES)
      pitch_range = 64
      if thi and thi ~= "" then theme_idx = clamp(tonumber(thi) or 1, 1, #THEMES) end
    end
  end
  local sw = tonumber(reaper.GetExtState("MPE_PIANO_ROLL", "swing_pct"))
  if sw then swing_pct = clamp(sw, 0, 100) end
  local ld = tonumber(reaper.GetExtState("MPE_PIANO_ROLL", "last_dur"))
  if ld and ld >= 0.125 then last_dur = ld end
  local lv = tonumber(reaper.GetExtState("MPE_PIANO_ROLL", "last_vel"))
  if lv and lv >= 0.05 then last_vel = clamp(lv, 0.05, 1.0) end
  local lh = tonumber(reaper.GetExtState("MPE_PIANO_ROLL", "lane_h"))
  if lh and lh >= 56 then lane_h = lh end
  local rh2 = tonumber(reaper.GetExtState("MPE_PIANO_ROLL", "ruler_h"))
  if rh2 and rh2 >= 20 then ruler_h = rh2 end
  local lbh = tonumber(reaper.GetExtState("MPE_PIANO_ROLL", "loop_bar_h"))
  if lbh and lbh >= 12 then loop_bar_h = lbh end
  local lrh = tonumber(reaper.GetExtState("MPE_PIANO_ROLL", "lane_ruler_h"))
  if lrh and lrh >= 18 then lane_ruler_h = lrh end
  local flh = tonumber(reaper.GetExtState("MPE_PIANO_ROLL", "fx_loop_h"))
  if flh and flh >= 10 then fx_loop_h = flh end
  show_lines = reaper.GetExtState("MPE_PIANO_ROLL", "show_lines") == "1"
  fades_enabled = reaper.GetExtState("MPE_PIANO_ROLL", "fades_enabled") == "1"
end
load_prefs()

local function save_prefs()
  local str = string.format("%.2f,%.0f,%.1f,%d,%s,1,%d,%d,%.2f,%d",
    step_px, row_h, scroll_y, snap_idx, snap_place and "1" or "0", scale_root, scale_idx, pitch_range, theme_idx)
  reaper.SetExtState("MPE_PIANO_ROLL", "view_prefs_v2", str, true)
  reaper.SetExtState("MPE_PIANO_ROLL", "swing_pct", tostring(math.floor(swing_pct + 0.5)), true)
  reaper.SetExtState("MPE_PIANO_ROLL", "last_dur", tostring(last_dur), true)
  reaper.SetExtState("MPE_PIANO_ROLL", "last_vel", tostring(last_vel), true)
  reaper.SetExtState("MPE_PIANO_ROLL", "lane_h", tostring(math.floor(lane_h)), true)
  reaper.SetExtState("MPE_PIANO_ROLL", "ruler_h", tostring(math.floor(ruler_h)), true)
  reaper.SetExtState("MPE_PIANO_ROLL", "loop_bar_h", tostring(math.floor(loop_bar_h)), true)
  reaper.SetExtState("MPE_PIANO_ROLL", "lane_ruler_h", tostring(math.floor(lane_ruler_h)), true)
  reaper.SetExtState("MPE_PIANO_ROLL", "fx_loop_h", tostring(math.floor(fx_loop_h)), true)
  reaper.SetExtState("MPE_PIANO_ROLL", "show_lines", show_lines and "1" or "0", true)
  reaper.SetExtState("MPE_PIANO_ROLL", "fades_enabled", fades_enabled and "1" or "0", true)
  status_msg = "Saved Default!"
end

local drag = nil
local marquee = nil
local active_take_ptr = nil
local active_track_ptr = nil

local function cmp_notes(a, b)
  if a.start ~= b.start then return a.start < b.start end
  if a.midi ~= b.midi then return a.midi < b.midi end
  return tostring(a.id) < tostring(b.id)
end

local function clone_curve(c)
  local out = {}
  for _, p in ipairs(c or {}) do
    out[#out + 1] = {t = p.t, v = p.v, curve = p.curve, um = p.um}
  end
  return out
end

local function clone_lfos(lfos)
  local out = {}
  for _, s in ipairs(lfos or {}) do
    local nid = "lfo_" .. tostring(next_id); next_id = next_id + 1
    out[#out + 1] = {id = nid, startT = s.startT, endT = s.endT, shape = s.shape, cycles = s.cycles, depth = s.depth, depthTilt = s.depthTilt, pitchTilt = s.pitchTilt, flip = s.flip}
  end
  return out
end

local function is_sel(id)
  for _, v in ipairs(selected_ids) do if v == id then return true end end
  return false
end

local function eval_note_fade(n, tn)
  local fi = clamp(n.fadeIn or 0, 0, 1.0)
  local fo = clamp(n.fadeOut or 0, 0, 1.0)
  local g = 1.0
  if fi > 0.001 and tn < fi then
    local u = clamp(tn / fi, 0, 1)
    g = math.min(g, 0.5 - 0.5 * math.cos(u * math.pi))
  end
  if fo > 0.001 and tn > (1 - fo) then
    local u = clamp((1 - tn) / fo, 0, 1)
    g = math.min(g, 0.5 - 0.5 * math.cos(u * math.pi))
  end
  return clamp(g, 0, 1)
end

local function detect_selected_chord()
  if #selected_ids < 2 then return nil, nil end
  local pcs = {}
  local min_midi = 999
  for _, n in ipairs(notes) do
    if is_sel(n.id) then
      pcs[n.midi % 12] = true
      if n.midi < min_midi then min_midi = n.midi end
    end
  end
  if min_midi == 999 then return nil, nil end
  local bass_pc = min_midi % 12
  local bass_str = midi_name(min_midi)
  local mask = 0
  local pc_count = 0
  for pc = 0, 11 do
    if pcs[pc] then mask = mask | (1 << pc); pc_count = pc_count + 1 end
  end
  if pc_count < 2 then return nil, bass_str end

  local order = {bass_pc}
  for pc = 0, 11 do if pc ~= bass_pc and pcs[pc] then order[#order + 1] = pc end end

  local matches, seen = {}, {}
  for _, root in ipairs(order) do
    local r_mask = 0
    for pc = 0, 11 do
      if (mask & (1 << pc)) ~= 0 then
        r_mask = r_mask | (1 << ((pc - root) % 12))
      end
    end
    for _, ch in ipairs(CHORD_DB) do
      if ch.mask == r_mask then
        local cname = NOTE_NAMES[root + 1] .. ch.name
        if root ~= bass_pc then cname = cname .. "/" .. NOTE_NAMES[bass_pc + 1] end
        if not seen[cname] then
          seen[cname] = true
          matches[#matches + 1] = cname
          if #matches >= 2 then break end
        end
      end
    end
    if #matches >= 2 then break end
  end
  if #matches > 0 then
    return table.concat(matches, " | "), bass_str
  end
  return NOTE_NAMES[bass_pc + 1] .. "?", bass_str
end

local function in_scale(m)
  local sc = SCALES[scale_idx]
  if not sc or sc.id == "chromatic" then return true end
  return sc.set[(m - scale_root) % 12] == true
end

local function build_vis_rows()
  local vr = {}
  for m = MAX_MIDI, MIN_MIDI, -1 do
    if in_scale(m) then vr[#vr + 1] = m end
  end
  return vr
end

local function midi_to_row(vr, m)
  for i, v in ipairs(vr) do if v == m then return i - 1 end end
  local bi, bd = 0, 999
  for i, v in ipairs(vr) do
    local d = math.abs(v - m)
    if d < bd then bd = d; bi = i - 1 end
  end
  return bi
end

local function midi_float_to_y(vr, mf)
  if #vr == 0 then return 0 end
  if mf >= vr[1] then return math.max(2, (0.5 - (mf - vr[1])) * row_h) end
  if mf <= vr[#vr] then return math.min(#vr * row_h - 2, (#vr - 0.5 + (vr[#vr] - mf)) * row_h) end
  for i = 1, #vr - 1 do
    local hi, lo = vr[i], vr[i + 1]
    if mf <= hi and mf >= lo then
      return (i - 1 + (hi - mf) / math.max(0.001, hi - lo) + 0.5) * row_h
    end
  end
  return 0
end

local function y_to_midi(vr, y)
  if #vr == 0 then return 60 end
  return vr[clamp(math.floor(y / row_h) + 1, 1, #vr)]
end

local function y_to_midi_float(vr, y)
  if #vr == 0 then return 60 end
  local f_idx = y / row_h - 0.5
  if f_idx <= 0 then return vr[1] end
  if f_idx >= #vr - 1 then return vr[#vr] end
  local i = math.floor(f_idx) + 1
  local frac = f_idx - (i - 1)
  return vr[i] - frac * (vr[i] - vr[i + 1])
end

local function sample_curve(curve, t)
  if not curve or #curve == 0 then return 0 end
  if t <= curve[1].t then return curve[1].v end
  if t >= curve[#curve].t then return curve[#curve].v end
  for i = 1, #curve - 1 do
    local a, b = curve[i], curve[i + 1]
    if t >= a.t and t <= b.t then
      local sp = b.t - a.t
      if sp <= 0.0001 then return b.v end
      local u = (t - a.t) / sp
      local c = a.curve or 0
      if math.abs(c) < 0.001 then return a.v + (b.v - a.v) * u end
      local um = clamp(a.um or 0.5, 0.08, 0.92)
      local w = math.abs(um - 0.5) < 0.002 and u or (clamp(u, 0, 1) ^ (math.log(0.5) / math.log(um)))
      local ctrl = (a.v + b.v) * 0.5 + c
      local inv = 1 - w
      return inv * inv * a.v + 2 * inv * w * ctrl + w * w * b.v
    end
  end
  return curve[#curve].v
end

local function eval_lfo_wave(shape, phase01, flip)
  local p = phase01 % 1
  local v = 0
  if shape == "sine" then v = math.sin(p * math.pi * 2)
  elseif shape == "triangle" then v = p < 0.25 and (p * 4) or (p < 0.75 and (2 - p * 4) or (p * 4 - 4))
  elseif shape == "saw" then v = 1 - p * 2
  elseif shape == "square" then v = p < 0.5 and 1 or -1
  elseif shape == "ramp" then v = p * 2 - 1 end
  return flip and -v or v
end

local function eval_lfo_seg(seg, tNorm)
  local st = clamp(seg.startT or 0, 0, 0.99)
  local en = clamp(seg.endT or 1, st + 0.01, 1)
  if tNorm < st or tNorm > en then return 0 end
  local loc = (tNorm - st) / (en - st)
  local edge_win = math.min(1, loc / 0.06) * math.min(1, (1 - loc) / 0.06)
  local dt = clamp(seg.depthTilt or 0, -1, 1)
  local env = dt >= 0 and ((1 - dt * 0.78) + dt * 0.78 * loc) or (1 - math.abs(dt) * 0.78 * loc)
  local pt = clamp(seg.pitchTilt or 0, -1, 1)
  local p_center = pt * 2.0 * (loc - 0.5)
  return eval_lfo_wave(seg.shape or "sine", loc * (seg.cycles or 8), seg.flip) * (seg.depth or 0.75) * env * edge_win + p_center * edge_win
end

local function eval_pitch(n, tn)
  local total = sample_curve(n.pitchCurve, tn) * pitch_range
  if n.lfoSegments then
    for _, seg in ipairs(n.lfoSegments) do
      total = total + eval_lfo_seg(seg, tn)
    end
  end
  return total
end

local function get_selected_note()
  for _, n in ipairs(notes) do
    if is_sel(n.id) then return n end
  end
  return nil
end

local function get_active_take()
  local hwnd = reaper.MIDIEditor_GetActive()
  if hwnd then
    local tk = reaper.MIDIEditor_GetTake(hwnd)
    if tk and reaper.ValidatePtr2(0, tk, "MediaItem_Take*") then return tk end
  end
  local item = reaper.GetSelectedMediaItem(0, 0)
  if item then
    local tk = reaper.GetActiveTake(item)
    if tk and reaper.TakeIsMIDI(tk) then return tk end
  end
  return nil
end

local function get_take_timing(tk)
  if not tk then return 0, 240, 0 end
  local item = reaper.GetMediaItemTake_Item(tk)
  local item_pos = reaper.GetMediaItemInfo_Value(item, "D_POSITION")
  local ppq0 = reaper.MIDI_GetPPQPosFromProjTime(tk, item_pos)
  local qn0 = reaper.TimeMap2_timeToQN(0, item_pos)
  local ppq_per_step = (reaper.MIDI_GetPPQPosFromProjTime(tk, reaper.TimeMap2_QNToTime(0, qn0 + 1)) - ppq0) / 4
  if ppq_per_step <= 0 then ppq_per_step = 240 end
  return ppq0, ppq_per_step, item_pos
end

local function ensure_clip_len(tk, req_steps)
  if not extend_clip or req_steps <= clip_len_steps then return end
  clip_len_steps = math.ceil(req_steps / 4) * 4
  if tk then
    local item = reaper.GetMediaItemTake_Item(tk)
    local ppq0, ppq_per_step, item_pos = get_take_timing(tk)
    local new_end = reaper.MIDI_GetProjTimeFromPPQPos(tk, ppq0 + clip_len_steps * ppq_per_step)
    reaper.SetMediaItemInfo_Value(item, "D_LENGTH", math.max(0.1, new_end - item_pos))
  end
end

local function refresh_ghost_notes(cur_tk)
  ghost_notes = {}
  if not show_ghosts or not cur_tk then return end
  local cur_item = reaper.GetMediaItemTake_Item(cur_tk)
  local cur_ppq0, ppq_per_step = get_take_timing(cur_tk)
  local tr_cnt = reaper.CountTracks(0)
  for t = 0, tr_cnt - 1 do
    local tr = reaper.GetTrack(0, t)
    local nat_col = reaper.GetTrackColor(tr)
    local col = 0x3A8E6B1E
    if nat_col ~= 0 then
      local r, g, b = reaper.ColorFromNative(nat_col)
      col = (r << 24) | (g << 16) | (b << 8) | 0x1E
    end
    local it_cnt = reaper.CountTrackMediaItems(tr)
    for j = 0, it_cnt - 1 do
      local it = reaper.GetTrackMediaItem(tr, j)
      if it ~= cur_item then
        local tk = reaper.GetActiveTake(it)
        if tk and reaper.TakeIsMIDI(tk) then
          local _, nc = reaper.MIDI_CountEvts(tk)
          for k = 0, nc - 1 do
            local ok, _, muted, sp, ep, _, pitch = reaper.MIDI_GetNote(tk, k)
            if ok and not muted then
              local t_sp = reaper.MIDI_GetProjTimeFromPPQPos(tk, sp)
              local t_ep = reaper.MIDI_GetProjTimeFromPPQPos(tk, ep)
              local st = (reaper.MIDI_GetPPQPosFromProjTime(cur_tk, t_sp) - cur_ppq0) / ppq_per_step
              local en = (reaper.MIDI_GetPPQPosFromProjTime(cur_tk, t_ep) - cur_ppq0) / ppq_per_step
              ghost_notes[#ghost_notes + 1] = {midi = pitch, start = st, duration = math.max(0.125, en - st), col = col}
            end
          end
        end
      end
    end
  end
end

local function create_mini_clip_on_track(tr)
  if not tr then return nil end
  local cur_pos = reaper.GetCursorPosition()
  local qn = reaper.TimeMap2_timeToQN(0, cur_pos)
  local bar_qn = math.floor(qn / 4) * 4
  local t0 = reaper.TimeMap2_QNToTime(0, bar_qn)
  local t1 = reaper.TimeMap2_QNToTime(0, bar_qn + 1)
  local item = reaper.CreateNewMIDIItemInProj(tr, t0, t1, false)
  if item then
    reaper.SetMediaItemSelected(item, true)
    return reaper.GetActiveTake(item)
  end
  return nil
end

local function save_take_state(tk)
  if not tk or not reaper.ValidatePtr2(0, tk, "MediaItem_Take*") then return end
  local st = string.format("%d,%.2f,%.4f,%.3f,%.1f,%.2f,%.2f,%d",
    snap_idx, swing_pct, last_dur, step_px, row_h, scroll_x, scroll_y, extend_clip and 1 or 0)
  reaper.GetSetMediaItemTakeInfo_String(tk, "P_EXT:MPE_PR_STATE", st, true)
end

local function load_take_state(tk)
  if not tk or not reaper.ValidatePtr2(0, tk, "MediaItem_Take*") then return false end
  local ok, raw = reaper.GetSetMediaItemTakeInfo_String(tk, "P_EXT:MPE_PR_STATE", "", false)
  if not ok or raw == "" then extend_clip = false; return false end
  local sni, _, ld, spx, rh, sx, sy, ext = raw:match("^([^,]+),([^,]+),([^,]+),([^,]+),([^,]+),([^,]+),([^,]+),?(.*)$")
  if sni then
    snap_idx = clamp(tonumber(sni) or snap_idx, 1, #SNAPS)
    last_dur = math.max(0.125, tonumber(ld) or last_dur)
    step_px = clamp(tonumber(spx) or step_px, 0.35, 360)
    row_h = clamp(tonumber(rh) or row_h, 12, 48)
    scroll_x = math.max(0, tonumber(sx) or 0)
    scroll_y = math.max(0, tonumber(sy) or scroll_y)
    extend_clip = (ext == "1")
    return true
  end
  extend_clip = false
  return false
end

local function save_mpe_ext(tk)
  if not tk then return end
  local out = {}
  for _, n in ipairs(notes) do
    local pts = {}
    for _, p in ipairs(n.pitchCurve or {}) do
      pts[#pts + 1] = string.format("%.4f:%.4f:%.4f:%.4f", p.t, p.v, p.curve or 0, p.um or 0.5)
    end
    local lfos = {}
    for _, s in ipairs(n.lfoSegments or {}) do
      lfos[#lfos + 1] = string.format("%.4f:%.4f:%s:%.2f:%.2f:%.2f:%.2f:%s",
        s.startT, s.endT, s.shape or "sine", s.cycles or 8, s.depth or 0.75, s.depthTilt or 0, s.pitchTilt or 0, s.flip and "1" or "0")
    end
    out[#out + 1] = string.format("%d,%.4f,%.4f,%.4f,%s,%s",
      n.midi, n.start, n.fadeIn or 0, n.fadeOut or 0, table.concat(pts, ";"), table.concat(lfos, ";"))
  end
  reaper.GetSetMediaItemTakeInfo_String(tk, "P_EXT:MPE_PR_DATA", table.concat(out, "\n"), true)
  save_take_state(tk)
end

local function load_mpe_ext(tk)
  if not tk then return end
  local ok, raw = reaper.GetSetMediaItemTakeInfo_String(tk, "P_EXT:MPE_PR_DATA", "", false)
  if not ok or raw == "" then return end
  local saved = {}
  for line in raw:gmatch("[^\n]+") do
    local m, st, fi, fo, pts_s, lfos_s = line:match("^([^,]+),([^,]+),([^,]+),([^,]+),([^,]*),(.*)$")
    if m then
      local pc = {}
      for p in pts_s:gmatch("[^;]+") do
        local t, v, c, um = p:match("^([^:]+):([^:]+):([^:]+):([^:]+)$")
        if t then pc[#pc + 1] = {t = tonumber(t), v = tonumber(v), curve = tonumber(c), um = tonumber(um)} end
      end
      local ls = {}
      for s in lfos_s:gmatch("[^;]+") do
        local stT, enT, sh, cyc, dp, dt, pt, fl = s:match("^([^:]+):([^:]+):([^:]+):([^:]+):([^:]+):([^:]+):([^:]+):([^:]+)$")
        if stT then
          local lid = "lfo_" .. tostring(next_id); next_id = next_id + 1
          ls[#ls + 1] = {id = lid, startT = tonumber(stT), endT = tonumber(enT), shape = sh, cycles = tonumber(cyc), depth = tonumber(dp), depthTilt = tonumber(dt), pitchTilt = tonumber(pt), flip = (fl == "1")}
        end
      end
      saved[#saved + 1] = {midi = tonumber(m), start = tonumber(st), fadeIn = tonumber(fi), fadeOut = tonumber(fo), pitchCurve = pc, lfoSegments = ls}
    end
  end
  for _, n in ipairs(notes) do
    for _, sv in ipairs(saved) do
      if sv.midi == n.midi and math.abs(sv.start - n.start) < 0.01 then
        if #sv.pitchCurve >= 2 then n.pitchCurve = sv.pitchCurve end
        n.lfoSegments = sv.lfoSegments
        n.fadeIn = sv.fadeIn
        n.fadeOut = sv.fadeOut
        break
      end
    end
  end
end

local function pull_from_take(tk)
  if not tk then return end
  notes = {}; selected_ids = {}; selected_pts = {}
  local item = reaper.GetMediaItemTake_Item(tk)
  active_track_ptr = reaper.GetMediaItem_Track(item)
  local item_ppq0, ppq_per_step, item_pos = get_take_timing(tk)
  local item_len = reaper.GetMediaItemInfo_Value(item, "D_LENGTH")
  clip_len_steps = math.max(4, math.floor((reaper.MIDI_GetPPQPosFromProjTime(tk, item_pos + item_len) - item_ppq0) / ppq_per_step + 0.5))
  item_start_step = reaper.TimeMap2_timeToQN(0, item_pos) * 4

  local _, nc = reaper.MIDI_CountEvts(tk)
  for i = 0, nc - 1 do
    local ok, sel, muted, sp, ep, _, pitch, vel = reaper.MIDI_GetNote(tk, i)
    if ok and not muted then
      local st = math.max(0, (sp - item_ppq0) / ppq_per_step)
      local dur = math.max(0.125, (ep - sp) / ppq_per_step)
      local id = "n_" .. tostring(next_id); next_id = next_id + 1
      notes[#notes + 1] = {
        id = id, midi = clamp(pitch, MIN_MIDI, MAX_MIDI), start = st, duration = dur,
        velocity = clamp(vel / 127, 0.05, 1.0),
        fadeIn = 0.0, fadeOut = 0.0,
        pitchCurve = {{t = 0, v = 0, curve = 0, um = 0.5}, {t = 1, v = 0, curve = 0, um = 0.5}},
        slideCurve = {{t = 0, v = 0.5}, {t = 1, v = 0.5}},
        pressureCurve = {{t = 0, v = 0.75}, {t = 1, v = 0.75}},
        modCurve = {{t = 0, v = 0.0}, {t = 1, v = 0.0}},
        lfoSegments = {},
      }
      if sel then selected_ids[#selected_ids + 1] = id end
    end
  end
  load_mpe_ext(tk)
  if not load_take_state(tk) then
    scroll_x = 0
  end
  dirty = false
  refresh_ghost_notes(tk)
  status_msg = "Loaded " .. #notes .. " notes"
end

local function push_to_take(tk)
  if not tk then return end
  reaper.Undo_BeginBlock()
  reaper.MIDI_DisableSort(tk)

  local _, nc, ccc = reaper.MIDI_CountEvts(tk)
  for i = nc - 1, 0, -1 do reaper.MIDI_DeleteNote(tk, i) end
  for i = ccc - 1, 0, -1 do reaper.MIDI_DeleteCC(tk, i) end

  local item = reaper.GetMediaItemTake_Item(tk)
  local ppq0, ppq_per_step = get_take_timing(tk)
  local mpe_range = 64

  local sorted = {}
  for _, n in ipairs(notes) do
    if n.start < clip_len_steps then
      if n.start + n.duration > clip_len_steps then
        n.duration = math.max(0.0625, clip_len_steps - n.start)
      end
      sorted[#sorted + 1] = n
    end
  end
  table.sort(sorted, cmp_notes)

  local ch_free = {}
  for c = 1, 15 do ch_free[c] = -1 end

  for _, n in ipairs(sorted) do
    local ch = 1
    for c = 2, 15 do if ch_free[c] < ch_free[ch] then ch = c end end
    local sp = ppq0 + n.start * ppq_per_step
    local ep = sp + math.max(8, n.duration * ppq_per_step)
    ch_free[ch] = ep

    local has_mod = (n.lfoSegments and #n.lfoSegments > 0) or false
    if not has_mod then
      for _, p in ipairs(n.pitchCurve) do
        if math.abs(p.v) > 0.002 or math.abs(p.curve or 0) > 0.002 then has_mod = true break end
      end
    end
    local has_fade = (n.fadeIn or 0) > 0.002 or (n.fadeOut or 0) > 0.002
    local has_mpe_cc = (#(n.pressureCurve or {}) > 2) or (#(n.slideCurve or {}) > 2) or (#(n.modCurve or {}) > 2)
    local steps = (has_mod or has_fade or has_mpe_cc) and clamp(math.floor((ep - sp) / 16), 12, 120) or 1
    for s = 0, steps do
      local tn = s / steps
      local ppq = sp + tn * (ep - sp)
      if has_mod or s == 0 then
        local semis = has_mod and eval_pitch(n, tn) or 0
        local raw14 = clamp(math.floor((clamp(semis / mpe_range, -1, 1) + 1) * 8191.5 + 0.5), 0, 16383)
        reaper.MIDI_InsertCC(tk, false, false, ppq, 0xE0, ch, raw14 & 0x7F, (raw14 >> 7) & 0x7F)
      end
      reaper.MIDI_InsertCC(tk, false, false, ppq, 0xB0, ch, 74, clamp(math.floor(sample_curve(n.slideCurve, tn) * 127 + 0.5), 0, 127))
      local fg = eval_note_fade(n, tn)
      local press_v = sample_curve(n.pressureCurve, tn) * (fade_target == "pressure" and fg or 1.0)
      reaper.MIDI_InsertCC(tk, false, false, ppq, 0xD0, ch, clamp(math.floor(press_v * 127 + 0.5), 0, 127), 0)
      if n.modCurve and #n.modCurve >= 2 then
        reaper.MIDI_InsertCC(tk, false, false, ppq, 0xB0, ch, 1, clamp(math.floor(sample_curve(n.modCurve, tn) * 127 + 0.5), 0, 127))
      end
      if has_fade and fade_target == "cc11" then
        reaper.MIDI_InsertCC(tk, false, false, ppq, 0xB0, ch, 11, clamp(math.floor(fg * 127 + 0.5), 0, 127))
      end
    end

    local vel = clamp(math.floor((n.velocity or 0.8) * 127 + 0.5), 1, 127)
    reaper.MIDI_InsertNote(tk, false, false, sp, ep, ch, n.midi, vel, true)
    reaper.MIDI_InsertCC(tk, false, false, ep + 1, 0xE0, ch, 0x00, 0x40)
  end

  reaper.MIDI_Sort(tk)
  save_mpe_ext(tk)
  reaper.UpdateItemInProject(item)
  reaper.Undo_EndBlock("MPE Piano Roll Sync", -1)
  dirty = false
  refresh_ghost_notes(tk)
  status_msg = "Synced " .. #notes .. " notes"
end

local function mark_dirty(tk)
  dirty = true
  if auto_sync and tk then push_to_take(tk) end
end

local function import_midi_file(filepath, tk)
  local f = io.open(filepath, "rb")
  if not f then status_msg = "Cannot open MIDI file"; return end
  local data = f:read("*all"); f:close()
  if #data < 14 or data:sub(1, 4) ~= "MThd" then status_msg = "Invalid MIDI file"; return end
  local pos = 1
  local function u16() local a, b = data:byte(pos, pos + 1); pos = pos + 2; return (a << 8) | b end
  local function u32() local a, b, c, d = data:byte(pos, pos + 3); pos = pos + 4; return (a << 24) | (b << 16) | (c << 8) | d end
  local function vlq()
    local v = 0
    while pos <= #data do
      local b = data:byte(pos); pos = pos + 1
      v = (v << 7) | (b & 0x7F)
      if (b & 0x80) == 0 then break end
    end
    return v
  end
  pos = 9
  local ntrks = u16()
  local div = u16()
  if (div & 0x8000) ~= 0 then div = 480 end
  local ticks_per_step = div / 4

  local imported = {}
  local max_end = clip_len_steps
  for _ = 1, ntrks do
    if pos + 8 > #data then break end
    local cid = data:sub(pos, pos + 3); pos = pos + 4
    local clen = u32()
    local tend = pos + clen
    if cid == "MTrk" then
      local tick, run_st = 0, 0
      local active = {}
      while pos < tend and pos <= #data do
        tick = tick + vlq()
        local b = data:byte(pos)
        local st
        if (b & 0x80) ~= 0 then st = b; pos = pos + 1; if st < 0xF0 then run_st = st end
        else st = run_st end
        local et = st & 0xF0
        if et == 0x90 or et == 0x80 then
          local ch = st & 0x0F
          local pitch = data:byte(pos) or 60
          local vel = data:byte(pos + 1) or 0
          pos = pos + 2
          local key = ch * 128 + pitch
          if et == 0x90 and vel > 0 then
            active[key] = {tick = tick, vel = vel}
          elseif active[key] then
            local a = active[key]; active[key] = nil
            local st_step = a.tick / ticks_per_step
            local dur = math.max(0.125, (tick - a.tick) / ticks_per_step)
            local nid = "n_" .. tostring(next_id); next_id = next_id + 1
            imported[#imported + 1] = {
              id = nid, midi = clamp(pitch, MIN_MIDI, MAX_MIDI), start = st_step, duration = dur,
              velocity = clamp(a.vel / 127, 0.05, 1.0),
              fadeIn = 0.0, fadeOut = 0.0,
              pitchCurve = {{t=0,v=0,curve=0,um=0.5},{t=1,v=0,curve=0,um=0.5}},
              slideCurve = {{t=0,v=0.5},{t=1,v=0.5}},
              pressureCurve = {{t=0,v=0.75},{t=1,v=0.75}},
              modCurve = {{t=0,v=0.0},{t=1,v=0.0}},
              lfoSegments = {},
            }
            if st_step + dur > max_end then max_end = st_step + dur end
          end
        elseif et == 0xA0 or et == 0xB0 or et == 0xE0 then pos = pos + 2
        elseif et == 0xC0 or et == 0xD0 then pos = pos + 1
        elseif st == 0xFF then pos = pos + 1; local l = vlq(); pos = pos + l
        elseif st == 0xF0 or st == 0xF7 then local l = vlq(); pos = pos + l
        else break end
      end
    end
    pos = tend
  end

  if #imported > 0 then
    if not tk and active_track_ptr then tk = create_mini_clip_on_track(active_track_ptr); active_take_ptr = tk end
    selected_ids = {}
    for _, n in ipairs(imported) do
      notes[#notes + 1] = n
      selected_ids[#selected_ids + 1] = n.id
    end
    ensure_clip_len(tk, max_end)
    mark_dirty(tk)
    status_msg = "Imported " .. #imported .. " notes"
  else
    status_msg = "No notes in MIDI file"
  end
end

local function export_midi_file(filepath)
  if not filepath:lower():match("%.midi?$") then filepath = filepath .. ".mid" end
  local ppq = 480
  local ticks_per_step = ppq / 4
  local evts = {}
  for _, n in ipairs(notes) do
    local t_on = math.max(0, math.floor(n.start * ticks_per_step + 0.5))
    local t_off = math.max(t_on + 12, math.floor((n.start + n.duration) * ticks_per_step + 0.5))
    local vel = clamp(math.floor((n.velocity or 0.8) * 127 + 0.5), 1, 127)
    evts[#evts + 1] = {t = t_on,  st = 0x90, d1 = n.midi, d2 = vel}
    evts[#evts + 1] = {t = t_off, st = 0x80, d1 = n.midi, d2 = 0}
  end
  table.sort(evts, function(a, b)
    if a.t ~= b.t then return a.t < b.t end
    return a.st < b.st
  end)

  local function w_u32(v) return string.char((v >> 24) & 0xFF, (v >> 16) & 0xFF, (v >> 8) & 0xFF, v & 0xFF) end
  local function w_u16(v) return string.char((v >> 8) & 0xFF, v & 0xFF) end
  local function w_vlq(v)
    local buf = {v & 0x7F}
    v = v >> 7
    while v > 0 do
      buf[#buf + 1] = (v & 0x7F) | 0x80
      v = v >> 7
    end
    local out = {}
    for i = #buf, 1, -1 do out[#out + 1] = string.char(buf[i]) end
    return table.concat(out)
  end

  local trk = {}
  local last_t = 0
  for _, e in ipairs(evts) do
    trk[#trk + 1] = w_vlq(e.t - last_t)
    trk[#trk + 1] = string.char(e.st, e.d1, e.d2)
    last_t = e.t
  end
  trk[#trk + 1] = w_vlq(0) .. string.char(0xFF, 0x2F, 0x00)
  local trk_data = table.concat(trk)

  local f = io.open(filepath, "wb")
  if not f then status_msg = "Cannot write MIDI file"; return end
  f:write("MThd" .. w_u32(6) .. w_u16(0) .. w_u16(1) .. w_u16(ppq))
  f:write("MTrk" .. w_u32(#trk_data) .. trk_data)
  f:close()
  status_msg = "Exported " .. #notes .. " notes"
end

local function eff_snap() return snap_place and SNAPS[snap_idx].step or 0 end

local function swing_offset_for_k(k, st)
  if swing_pct <= 0 or st <= 0 or st >= 8 then return 0 end
  if (k % 2) == 1 then
    return (swing_pct / 100) * 0.5 * st
  end
  return 0
end

local function apply_swing_delta(old_pct, new_pct, tk)
  local st = eff_snap()
  if st <= 0 or st >= 8 then return end
  local d_pct = new_pct - old_pct
  if math.abs(d_pct) < 0.01 then return end
  local changed = false
  for _, n in ipairs(notes) do
    local k = math.floor(n.start / st + 0.001)
    local expected_old = k * st + ((k % 2 == 1) and ((old_pct / 100) * 0.5 * st) or 0)
    if (k % 2) == 1 and math.abs(n.start - expected_old) < 0.08 then
      n.start = math.max(0, k * st + (new_pct / 100) * 0.5 * st)
      changed = true
    end
  end
  if changed then mark_dirty(tk) end
end

local function snap_step(raw, force_free)
  local st = force_free and 0 or eff_snap()
  if st <= 0 then return math.max(0, math.floor(raw * 64 + 0.5) / 64) end
  local k = math.floor(raw / st + 0.5)
  return math.max(0, k * st + swing_offset_for_k(k, st))
end

local function floor_snap_step(raw)
  local st = eff_snap()
  if st <= 0 then return math.max(0, math.floor(raw * 64 + 0.5) / 64) end
  local k = math.floor(raw / st + 1e-6)
  return math.max(0, k * st + swing_offset_for_k(k, st))
end

local function is_pt_sel(nid, idx)
  for _, sp in ipairs(selected_pts) do
    if sp.note_id == nid and sp.idx == idx then return true end
  end
  return false
end

local function duplicate_selected(tk)
  if #selected_ids == 0 then status_msg = "Select notes to duplicate"; return end
  local min_st, max_end = 999999, 0
  local sel_list = {}
  for _, n in ipairs(notes) do
    if is_sel(n.id) then
      sel_list[#sel_list + 1] = n
      if n.start < min_st then min_st = n.start end
      if n.start + n.duration > max_end then max_end = n.start + n.duration end
    end
  end
  local span = max_end - min_st
  if span <= 0 then return end
  local new_ids = {}
  for _, n in ipairs(sel_list) do
    local nid = "n_" .. tostring(next_id); next_id = next_id + 1
    local clone = {
      id = nid,
      midi = n.midi,
      start = n.start + span,
      duration = n.duration,
      velocity = n.velocity,
      fadeIn = n.fadeIn or 0.0,
      fadeOut = n.fadeOut or 0.0,
      pitchCurve = clone_curve(n.pitchCurve),
      slideCurve = clone_curve(n.slideCurve),
      pressureCurve = clone_curve(n.pressureCurve),
      modCurve = clone_curve(n.modCurve),
      lfoSegments = clone_lfos(n.lfoSegments),
    }
    notes[#notes + 1] = clone
    new_ids[#new_ids + 1] = nid
  end
  selected_ids = new_ids
  ensure_clip_len(tk, max_end + span)
  mark_dirty(tk)
  status_msg = "Duplicated " .. #new_ids .. " notes"
end

local function delete_selected(tk)
  if show_lines and #selected_pts > 0 then
    for _, n in ipairs(notes) do
      local out = {}
      for idx, pt in ipairs(n.pitchCurve) do
        if is_pt_sel(n.id, idx) then
          if idx == 1 or idx == #n.pitchCurve then
            pt.v = 0; pt.curve = 0; pt.um = 0.5
            out[#out + 1] = pt
          end
        else
          out[#out + 1] = pt
        end
      end
      n.pitchCurve = out
    end
    selected_pts = {}
    mark_dirty(tk)
  elseif #selected_ids > 0 then
    local rem = {}
    for _, n in ipairs(notes) do if not is_sel(n.id) then rem[#rem + 1] = n end end
    notes = rem; selected_ids = {}; mark_dirty(tk)
  end
end

local function transpose_selected(tk, semis)
  if #selected_ids == 0 then return end
  for _, n in ipairs(notes) do
    if is_sel(n.id) then n.midi = clamp(n.midi + semis, MIN_MIDI, MAX_MIDI) end
  end
  mark_dirty(tk)
end

local function grab_last_touched_fx()
  local ok, tr_idx, fx_idx, param_idx = reaper.GetLastTouchedFX()
  if not ok then status_msg = "Touch a synth knob first"; return end
  local tr = tr_idx == 0 and reaper.GetMasterTrack(0) or reaper.GetTrack(0, tr_idx - 1)
  if not tr then return end
  local env = reaper.GetFXEnvelope(tr, fx_idx, param_idx, true)
  if env then
    for i, item in ipairs(fx_envs) do
      if item.env == env then active_fx_idx = i; lane_mode = "fx"; return end
    end
    local _, pname = reaper.TrackFX_GetParamName(tr, fx_idx, param_idx, "")
    local label = (pname and pname ~= "") and pname or ("Param " .. param_idx)
    fx_envs[#fx_envs + 1] = {env = env, name = label}
    active_fx_idx = #fx_envs
    lane_mode = "fx"
    status_msg = "Added FX: " .. label
  end
end

local function eval_env_seg(v1, v2, shape, tension, u)
  if shape == 1 then return u < 1 and v1 or v2 end
  if shape == 5 and math.abs(tension or 0) > 0.001 then
    local ctrl = (v1 + v2) * 0.5 + tension * 0.5
    local inv = 1 - u
    return clamp(inv * inv * v1 + 2 * inv * u * ctrl + u * u * v2, 0, 1)
  end
  return v1 + (v2 - v1) * u
end

local function copy_fx_to_clipboard(fx_env, tk, src_s, src_e)
  if not fx_env or not tk or not src_s or not src_e or src_e <= src_s then return 0 end
  local ppq0, ppq_per_step = get_take_timing(tk)
  local cnt = reaper.CountEnvelopePoints(fx_env)
  local copied = {}
  for i = 0, cnt - 1 do
    local ok, ptime, pval, pshape, ptens = reaper.GetEnvelopePoint(fx_env, i)
    if ok then
      local pstep = (reaper.MIDI_GetPPQPosFromProjTime(tk, ptime) - ppq0) / ppq_per_step
      if pstep >= src_s - 0.001 and pstep <= src_e + 0.001 then
        copied[#copied + 1] = {off = pstep - src_s, val = pval, shape = pshape, tens = ptens}
      end
    end
  end
  fx_clipboard = {span = src_e - src_s, pts = copied}
  return #copied
end

local function paste_fx_from_clipboard(fx_env, tk, dst_s)
  if not fx_env or not tk or not fx_clipboard or #fx_clipboard.pts == 0 then return 0 end
  local ppq0, ppq_per_step = get_take_timing(tk)
  local dst_t0 = reaper.MIDI_GetProjTimeFromPPQPos(tk, ppq0 + dst_s * ppq_per_step)
  local dst_t1 = reaper.MIDI_GetProjTimeFromPPQPos(tk, ppq0 + (dst_s + fx_clipboard.span) * ppq_per_step)
  reaper.DeleteEnvelopePointRange(fx_env, dst_t0 - 0.001, dst_t1 + 0.001)
  for _, p in ipairs(fx_clipboard.pts) do
    local pt = reaper.MIDI_GetProjTimeFromPPQPos(tk, ppq0 + (dst_s + p.off) * ppq_per_step)
    reaper.InsertEnvelopePoint(fx_env, pt, p.val, p.shape, p.tens, true, true)
  end
  reaper.Envelope_SortPoints(fx_env)
  fx_loop_s, fx_loop_e = dst_s, dst_s + fx_clipboard.span
  fx_sel_s, fx_sel_e = dst_s, dst_s + fx_clipboard.span
  return #fx_clipboard.pts
end

local function draw_lane_grid(dl, lx, ly, key_w, roll_w, lane_h, th, skip_labels)
  local gx = lx + key_w
  local gw = roll_w - key_w
  for i = 1, 9 do
    local frac = i * 0.1
    local hy = ly + frac * (lane_h - 6) + 3
    local is_major = (i % 2 == 0)
    local col = is_major and ((th.grid_ln_v & 0xFFFFFF00) | 0xCC) or ((th.grid_ln_h & 0xFFFFFF00) | 0x99)
    ImGui.ImGui_DrawList_AddLine(dl, gx, hy, lx + roll_w, hy, col, 1)
  end

  local snap_s = SNAPS[snap_idx].step > 0 and SNAPS[snap_idx].step or 4
  local base_s = (snap_s >= 8) and snap_s or 4
  local vis_sub = snap_s
  while vis_sub * step_px < 6 and vis_sub < 16 do vis_sub = vis_sub * 2 end
  local bar_step = step_px >= 1.5 and 16 or 64
  local first_s = math.floor(scroll_x / step_px / base_s) * base_s
  local last_s = math.ceil((scroll_x + gw) / step_px)
  for s = first_s, last_s, base_s do
    if s >= 0 then
      local vx = gx + s * step_px - scroll_x
      if vx >= gx and vx <= lx + roll_w then
        if s % bar_step == 0 then
          ImGui.ImGui_DrawList_AddLine(dl, vx, ly, vx, ly + lane_h, th.grid_ln_v, 1.2)
        elseif step_px >= 3 then
          ImGui.ImGui_DrawList_AddLine(dl, vx, ly, vx, ly + lane_h, th.grid_ln_h, 1)
        end
      end
    end
  end
  if vis_sub * step_px >= 6 and snap_s < 8 then
    local k0 = math.floor((scroll_x / step_px) / vis_sub)
    local k1 = math.ceil(((scroll_x + gw) / step_px) / vis_sub)
    for k = k0, k1 do
      local st = k * vis_sub + swing_offset_for_k(k, vis_sub)
      if st >= 0 and math.abs(st % 4) > 0.01 then
        local vx = gx + st * step_px - scroll_x
        if vx >= gx and vx <= lx + roll_w then
          ImGui.ImGui_DrawList_AddLine(dl, vx, ly, vx, ly + lane_h, th.grid_ln_sub, 1)
        end
      end
    end
  end
end

local function push_theme(th)
  ImGui.ImGui_PushStyleColor(ctx, ImGui.ImGui_Col_WindowBg(),       th.win_bg)
  ImGui.ImGui_PushStyleColor(ctx, ImGui.ImGui_Col_PopupBg(),        th.popup_bg)
  ImGui.ImGui_PushStyleColor(ctx, ImGui.ImGui_Col_Text(),           th.text)
  ImGui.ImGui_PushStyleColor(ctx, ImGui.ImGui_Col_Button(),         th.btn)
  ImGui.ImGui_PushStyleColor(ctx, ImGui.ImGui_Col_ButtonHovered(),  th.btn_hov)
  ImGui.ImGui_PushStyleColor(ctx, ImGui.ImGui_Col_ButtonActive(),   th.btn_act)
  ImGui.ImGui_PushStyleColor(ctx, ImGui.ImGui_Col_FrameBg(),        th.frame)
  ImGui.ImGui_PushStyleColor(ctx, ImGui.ImGui_Col_FrameBgHovered(), th.frame_hov)
  ImGui.ImGui_PushStyleColor(ctx, ImGui.ImGui_Col_CheckMark(),      th.note_rim)
  ImGui.ImGui_PushStyleColor(ctx, ImGui.ImGui_Col_SliderGrab(),     th.accent)
  ImGui.ImGui_PushStyleColor(ctx, ImGui.ImGui_Col_Header(),         th.btn_hov)
  ImGui.ImGui_PushStyleColor(ctx, ImGui.ImGui_Col_HeaderHovered(),  th.btn_act)
end

local function loop()
  if audition_off_time and reaper.time_precise() >= audition_off_time then
    stop_audition()
  end

  local ext_sw = tonumber(reaper.GetExtState("MPE_PIANO_ROLL", "swing_pct"))
  if ext_sw and math.abs(ext_sw - swing_pct) >= 0.5 then
    local old_sw = swing_pct
    swing_pct = clamp(ext_sw, 0, 100)
    if active_take_ptr then apply_swing_delta(old_sw, swing_pct, active_take_ptr) end
  end

  local tk = get_active_take()
  if tk and tk ~= active_take_ptr then
    if active_take_ptr then save_take_state(active_take_ptr) end
    active_take_ptr = tk
    pull_from_take(tk)
  end

  local th = THEMES[theme_idx] or THEMES[1]
  push_theme(th)
  ImGui.ImGui_SetNextWindowSize(ctx, 1220, 720, ImGui.ImGui_Cond_FirstUseEver())
  if ImGui.ImGui_IsWindowFocused(ctx, ImGui.ImGui_FocusedFlags_RootAndChildWindows()) then
    ImGui.ImGui_SetNextFrameWantCaptureKeyboard(ctx, true)
  end
  local visible, open = ImGui.ImGui_Begin(ctx, "MPE Piano Roll (REAPER)", true, ImGui.ImGui_WindowFlags_NoScrollbar())
  if visible then
    local vr = build_vis_rows()
    local mods = ImGui.ImGui_GetKeyMods(ctx)
    local mod_shift = (mods & ImGui.ImGui_Mod_Shift()) ~= 0
    local mod_ctrl  = (mods & ImGui.ImGui_Mod_Ctrl())  ~= 0
    local mod_alt   = (mods & ImGui.ImGui_Mod_Alt())   ~= 0

    if ImGui.ImGui_IsWindowFocused(ctx, ImGui.ImGui_FocusedFlags_RootAndChildWindows()) and not rename_key_midi then
      if ImGui.ImGui_IsKeyPressed(ctx, ImGui.ImGui_Key_Space()) then
        if (reaper.GetPlayState() & 1) == 1 then reaper.OnStopButton() else reaper.OnPlayButton() end
      end
      if mod_ctrl and ImGui.ImGui_IsKeyPressed(ctx, ImGui.ImGui_Key_D()) then
        duplicate_selected(tk)
      end
      if ImGui.ImGui_IsKeyPressed(ctx, ImGui.ImGui_Key_Delete()) or ImGui.ImGui_IsKeyPressed(ctx, ImGui.ImGui_Key_Backspace()) then
        delete_selected(tk)
      end
      if #selected_ids > 0 then
        local st_mv = eff_snap() > 0 and eff_snap() or 1
        local step_semi = (mod_ctrl or mod_shift or mod_alt) and 1 or 12
        if ImGui.ImGui_IsKeyPressed(ctx, ImGui.ImGui_Key_UpArrow()) then transpose_selected(tk, step_semi)
        elseif ImGui.ImGui_IsKeyPressed(ctx, ImGui.ImGui_Key_DownArrow()) then transpose_selected(tk, -step_semi)
        elseif ImGui.ImGui_IsKeyPressed(ctx, ImGui.ImGui_Key_RightArrow()) then
          for _, n in ipairs(notes) do if is_sel(n.id) then n.start = n.start + st_mv end end
          mark_dirty(tk)
        elseif ImGui.ImGui_IsKeyPressed(ctx, ImGui.ImGui_Key_LeftArrow()) then
          local min_st = 999999
          for _, n in ipairs(notes) do if is_sel(n.id) and n.start < min_st then min_st = n.start end end
          local move_l = math.min(st_mv, min_st)
          if move_l > 0 then
            for _, n in ipairs(notes) do if is_sel(n.id) then n.start = n.start - move_l end end
            mark_dirty(tk)
          end
        end
      end
    end

    -- Top Toolbar
    local play_st = reaper.GetPlayState()
    if ImGui.ImGui_Button(ctx, (play_st & 1) == 1 and "Stop" or "Play") then
      if (play_st & 1) == 1 then reaper.OnStopButton() else reaper.OnPlayButton() end
    end
    ImGui.ImGui_SameLine(ctx)
    if ImGui.ImGui_Button(ctx, "|◀") then
      if tk then
        local _, _, item_pos = get_take_timing(tk)
        reaper.SetEditCurPos(item_pos, true, (play_st & 1) == 1)
      end
    end
    ImGui.ImGui_SameLine(ctx)
    if ImGui.ImGui_Button(ctx, "👁 Tracks") then ImGui.ImGui_OpenPopup(ctx, "tracks_popup") end
    if ImGui.ImGui_BeginPopup(ctx, "tracks_popup") then
      local tr_cnt = reaper.CountTracks(0)
      for t = 0, tr_cnt - 1 do
        local tr = reaper.GetTrack(0, t)
        local _, tname = reaper.GetTrackName(tr)
        if ImGui.ImGui_Selectable(ctx, (t + 1) .. ": " .. tname, tr == active_track_ptr) then
          active_track_ptr = tr
          local it_cnt = reaper.CountTrackMediaItems(tr)
          local found_tk = nil
          for j = 0, it_cnt - 1 do
            local it = reaper.GetTrackMediaItem(tr, j)
            local ttk = reaper.GetActiveTake(it)
            if ttk and reaper.TakeIsMIDI(ttk) then found_tk = ttk; break end
          end
          if not found_tk then found_tk = create_mini_clip_on_track(tr) end
          if found_tk then
            if active_take_ptr then save_take_state(active_take_ptr) end
            active_take_ptr = found_tk
            pull_from_take(found_tk)
          end
        end
      end
      ImGui.ImGui_EndPopup(ctx)
    end
    ImGui.ImGui_SameLine(ctx)
    if ImGui.ImGui_Button(ctx, "Import .mid") then
      local ok, fname = reaper.GetUserFileNameForRead("", "Import MIDI", ".mid")
      if ok and fname and fname ~= "" then import_midi_file(fname, tk) end
    end
    ImGui.ImGui_SameLine(ctx)
    if ImGui.ImGui_Button(ctx, "Export .mid") then
      if #notes == 0 then
        status_msg = "No notes to export"
      else
        local ok, fname = false, ""
        if reaper.JS_Dialog_BrowseForSaveFile then
          ok, fname = reaper.JS_Dialog_BrowseForSaveFile("Export MIDI", "", "export.mid", "MIDI files (*.mid)\0*.mid\0")
        else
          ok, fname = reaper.GetUserFileNameForRead("", "Export MIDI (type name)", ".mid")
        end
        if ok and fname and fname ~= "" then export_midi_file(fname) end
      end
    end
    ImGui.ImGui_SameLine(ctx)
    if ImGui.ImGui_Button(ctx, show_ghosts and "[Ghosts]" or "Ghosts") then show_ghosts = not show_ghosts; refresh_ghost_notes(tk) end
    ImGui.ImGui_SameLine(ctx)
    if ImGui.ImGui_Button(ctx, show_lines and "[Lines ON]" or "Lines") then
      show_lines = not show_lines
      reaper.SetExtState("MPE_PIANO_ROLL", "show_lines", show_lines and "1" or "0", true)
    end
    ImGui.ImGui_SameLine(ctx)
    if ImGui.ImGui_Button(ctx, fades_enabled and "[Fades ON]" or "Fades") then
      fades_enabled = not fades_enabled
      reaper.SetExtState("MPE_PIANO_ROLL", "fades_enabled", fades_enabled and "1" or "0", true)
    end
    ImGui.ImGui_SameLine(ctx)
    ImGui.ImGui_PushStyleColor(ctx, ImGui.ImGui_Col_Button(), extend_clip and 0x3A8E6BFF or th.btn)
    ImGui.ImGui_PushStyleColor(ctx, ImGui.ImGui_Col_Text(), extend_clip and 0xFFFFFFFF or th.text)
    if ImGui.ImGui_Button(ctx, extend_clip and "Clip: Auto+" or "Clip: Wall") then
      extend_clip = not extend_clip
      save_take_state(tk)
      status_msg = extend_clip and "Notes extend clip" or "Clip end is a wall"
    end
    ImGui.ImGui_PopStyleColor(ctx, 2)
    if ImGui.ImGui_IsItemHovered(ctx) then
      ImGui.ImGui_SetTooltip(ctx, extend_clip and "ON: Moving/resizing notes extends clip length" or "OFF (Wall): Notes cannot pass clip end")
    end
    ImGui.ImGui_SameLine(ctx)
    if ImGui.ImGui_Button(ctx, "-12") then transpose_selected(tk, -12) end
    ImGui.ImGui_SameLine(ctx)
    if ImGui.ImGui_Button(ctx, "-1") then transpose_selected(tk, -1) end
    ImGui.ImGui_SameLine(ctx)
    if ImGui.ImGui_Button(ctx, "+1") then transpose_selected(tk, 1) end
    ImGui.ImGui_SameLine(ctx)
    if ImGui.ImGui_Button(ctx, "+12") then transpose_selected(tk, 12) end
    ImGui.ImGui_SameLine(ctx)
    if ImGui.ImGui_Button(ctx, "Dup") then duplicate_selected(tk) end
    ImGui.ImGui_SameLine(ctx)
    if ImGui.ImGui_Button(ctx, "Del") then delete_selected(tk) end

    ImGui.ImGui_SameLine(ctx, 0, 8)
    ImGui.ImGui_SetNextItemWidth(ctx, 46)
    if ImGui.ImGui_BeginCombo(ctx, "##root", NOTE_NAMES[scale_root + 1]) then
      for i = 0, 11 do
        if ImGui.ImGui_Selectable(ctx, NOTE_NAMES[i + 1], scale_root == i) then
          local center_m = y_to_midi_float(vr, scroll_y + last_roll_h * 0.5)
          scale_root = i
          vr = build_vis_rows()
          scroll_y = clamp(midi_float_to_y(vr, center_m) - last_roll_h * 0.5, 0, math.max(0, #vr * row_h - last_roll_h))
        end
      end
      ImGui.ImGui_EndCombo(ctx)
    end
    ImGui.ImGui_SameLine(ctx)
    ImGui.ImGui_SetNextItemWidth(ctx, 84)
    if ImGui.ImGui_BeginCombo(ctx, "##scale", SCALES[scale_idx].label) then
      for i, sc in ipairs(SCALES) do
        if ImGui.ImGui_Selectable(ctx, sc.label, scale_idx == i) then
          local center_m = y_to_midi_float(vr, scroll_y + last_roll_h * 0.5)
          scale_idx = i
          vr = build_vis_rows()
          scroll_y = clamp(midi_float_to_y(vr, center_m) - last_roll_h * 0.5, 0, math.max(0, #vr * row_h - last_roll_h))
        end
      end
      ImGui.ImGui_EndCombo(ctx)
    end
    ImGui.ImGui_SameLine(ctx)
    ImGui.ImGui_SetNextItemWidth(ctx, 56)
    if ImGui.ImGui_BeginCombo(ctx, "##snap", SNAPS[snap_idx].label) then
      for i, snp in ipairs(SNAPS) do
        if ImGui.ImGui_Selectable(ctx, snp.label, snap_idx == i) then
          snap_idx = i
          if SNAPS[snap_idx].step > 0 then snap_place = true end
          save_take_state(tk)
        end
      end
      ImGui.ImGui_EndCombo(ctx)
    end
    ImGui.ImGui_SameLine(ctx)
    ImGui.ImGui_SetNextItemWidth(ctx, 82)
    local sw_ch, new_sw = ImGui.ImGui_SliderInt(ctx, "##swing", math.floor(swing_pct + 0.5), 0, 100, "Swg %d%%")
    if sw_ch then
      local old_sw = swing_pct
      swing_pct = new_sw
      reaper.SetExtState("MPE_PIANO_ROLL", "swing_pct", tostring(swing_pct), true)
      apply_swing_delta(old_sw, swing_pct, tk)
    end
    ImGui.ImGui_SameLine(ctx)
    ImGui.ImGui_SetNextItemWidth(ctx, 110)
    if ImGui.ImGui_BeginCombo(ctx, "##theme", th.name) then
      for i, t_item in ipairs(THEMES) do
        if ImGui.ImGui_Selectable(ctx, t_item.name, theme_idx == i) then theme_idx = i end
      end
      ImGui.ImGui_EndCombo(ctx)
    end
    ImGui.ImGui_SameLine(ctx)
    if ImGui.ImGui_Button(ctx, "Save Default") then save_prefs() end
    ImGui.ImGui_SameLine(ctx, 0, 10)
    ImGui.ImGui_TextColored(ctx, th.text, status_msg)

    local win_w = ImGui.ImGui_GetWindowWidth(ctx)
    ImGui.ImGui_SameLine(ctx, math.max(10, win_w - 34))
    ImGui.ImGui_PushStyleColor(ctx, ImGui.ImGui_Col_Button(), 0xC83C3CFF)
    ImGui.ImGui_PushStyleColor(ctx, ImGui.ImGui_Col_ButtonHovered(), 0xE04848FF)
    ImGui.ImGui_PushStyleColor(ctx, ImGui.ImGui_Col_Text(), 0xFFFFFFFF)
    if ImGui.ImGui_Button(ctx, "X##close_pr", 22) then open = false end
    ImGui.ImGui_PopStyleColor(ctx, 3)

    local avail_w, avail_h = ImGui.ImGui_GetContentRegionAvail(ctx)
    local sb_size = 14
    local split_h = 6
    lane_h = clamp(lane_h, 56, math.max(80, avail_h - 180))
    local key_w = 56
    local roll_w = math.max(200, avail_w - sb_size - 4)
    local grid_w = math.max(140, roll_w - key_w)
    local roll_h = math.max(120, avail_h - ruler_h - loop_bar_h - sb_size - split_h - lane_h - 38)
    last_roll_h = roll_h

    local dl = ImGui.ImGui_GetWindowDrawList(ctx)
    local mx, my = ImGui.ImGui_GetMousePos(ctx)
    local chord_name, chord_bass = detect_selected_chord()

    -- 1) TOP RULER
    ImGui.ImGui_InvisibleButton(ctx, "##ruler_bar", roll_w, ruler_h,
      ImGui.ImGui_ButtonFlags_MouseButtonLeft() | ImGui.ImGui_ButtonFlags_MouseButtonRight())
    local rlx, rly = ImGui.ImGui_GetItemRectMin(ctx)
    local r_hov = ImGui.ImGui_IsItemHovered(ctx)
    local gx = rlx + key_w

    ImGui.ImGui_DrawList_PushClipRect(dl, rlx, rly, rlx + roll_w, rly + ruler_h, true)
    ImGui.ImGui_DrawList_AddRectFilled(dl, rlx, rly, gx, rly + ruler_h, th.ruler_l)
    ImGui.ImGui_DrawList_AddText(dl, rlx + 4, rly + math.max(2, (ruler_h - 13) * 0.5), chord_name and th.accent or th.ruler_txt,
      chord_name or string.format("%d%%", math.floor((step_px / 28) * 100 + 0.5)))
    ImGui.ImGui_DrawList_AddRectFilled(dl, gx, rly, rlx + roll_w, rly + ruler_h, th.ruler_r)
    ImGui.ImGui_DrawList_AddLine(dl, gx, rly + ruler_h - 1, rlx + roll_w, rly + ruler_h - 1, th.ruler_ln, 1)

    local r_mul = step_px >= 12 and 4 or (step_px >= 3 and 16 or (step_px >= 1.2 and 64 or 128))
    local first_rs = math.floor(scroll_x / step_px / r_mul) * r_mul
    local last_rs = math.ceil((scroll_x + grid_w) / step_px)
    for st = first_rs, last_rs, r_mul do
      if st >= 0 then
        local lx = gx + st * step_px - scroll_x
        if lx >= gx - 2 and lx <= rlx + roll_w then
          local proj_st = item_start_step + st
          local is_bar = (proj_st % 16) == 0
          ImGui.ImGui_DrawList_AddLine(dl, lx, rly, lx, rly + ruler_h, th.ruler_ln, is_bar and 1.5 or 1)
          local bar_num = math.floor(proj_st / 16) + 1
          local beat_num = math.floor((proj_st % 16) / 4) + 1
          local lbl = is_bar and tostring(bar_num) or (tostring(bar_num) .. "." .. tostring(beat_num))
          ImGui.ImGui_DrawList_AddText(dl, lx + 4, rly + math.max(2, (ruler_h - 13) * 0.5), th.ruler_txt, lbl)
        end
      end
    end

    if tk then
      local ppq0, ppq_per_step = get_take_timing(tk)
      if (play_st & 1) == 1 then
        local phx = gx + ((reaper.MIDI_GetPPQPosFromProjTime(tk, reaper.GetPlayPosition()) - ppq0) / ppq_per_step) * step_px - scroll_x
        if phx >= gx and phx <= rlx + roll_w then
          ImGui.ImGui_DrawList_AddLine(dl, phx, rly, phx, rly + ruler_h, 0x7C3AED38, 4)
          ImGui.ImGui_DrawList_AddLine(dl, phx, rly, phx, rly + ruler_h, 0x5B21B688, 1.5)
        end
      end
    end
    if drag and drag.kind == "ruler-scrub" then
      local sx = clamp(mx, gx, rlx + roll_w)
      ImGui.ImGui_DrawList_AddLine(dl, sx, rly, sx, rly + ruler_h, 0xA855F788, 2.5)
    end
    ImGui.ImGui_DrawList_PopClipRect(dl)

    if r_hov and mod_shift then
      ImGui.ImGui_SetMouseCursor(ctx, ImGui.ImGui_MouseCursor_ResizeNS())
      if ImGui.ImGui_IsMouseClicked(ctx, 0) then
        drag = {kind = "h-ruler-resize", sy = my, oh = ruler_h}
      end
    elseif r_hov and mx >= gx then
      ImGui.ImGui_SetMouseCursor(ctx, ImGui.ImGui_MouseCursor_Hand())
      if ImGui.ImGui_IsMouseClicked(ctx, 0) then
        if mod_ctrl then
          drag = {kind = "ruler-zoom", sx = mx, sy = my, opx = step_px, anchor = (mx - gx + scroll_x) / step_px, coff = mx - gx}
        elseif mod_alt then
          local st = snap_step(math.max(0, (mx - gx + scroll_x) / step_px), mod_shift)
          if tk then
            local ppq0, ppq_per_step = get_take_timing(tk)
            reaper.SetEditCurPos(reaper.MIDI_GetProjTimeFromPPQPos(tk, ppq0 + st * ppq_per_step), false, (play_st & 1) == 1)
          end
        else
          drag = {kind = "ruler-pan", sx = mx, sy = my, osx = scroll_x}
        end
      elseif ImGui.ImGui_IsMouseClicked(ctx, 1) then
        local st = math.max(0, (mx - gx + scroll_x) / step_px)
        if tk then
          local ppq0, ppq_per_step = get_take_timing(tk)
          reaper.SetEditCurPos(reaper.MIDI_GetProjTimeFromPPQPos(tk, ppq0 + st * ppq_per_step), false, true)
        end
        if (reaper.GetPlayState() & 1) == 0 then reaper.OnPlayButton() end
        drag = {kind = "ruler-scrub", last_x = mx}
      end
    end

    -- 2) DEDICATED LOOP BAR
    ImGui.ImGui_InvisibleButton(ctx, "##loop_bar", roll_w, loop_bar_h,
      ImGui.ImGui_ButtonFlags_MouseButtonLeft() | ImGui.ImGui_ButtonFlags_MouseButtonRight())
    local lbx, lby = ImGui.ImGui_GetItemRectMin(ctx)
    local lb_hov = ImGui.ImGui_IsItemHovered(ctx)

    ImGui.ImGui_DrawList_PushClipRect(dl, lbx, lby, lbx + roll_w, lby + loop_bar_h, true)
    ImGui.ImGui_DrawList_AddRectFilled(dl, lbx, lby, gx, lby + loop_bar_h, th.loop_bg)
    ImGui.ImGui_DrawList_AddText(dl, lbx + 4, lby + math.max(1, (loop_bar_h - 13) * 0.5), chord_bass and th.note_rim or th.text,
      chord_bass and ("B: " .. chord_bass) or "LOOP")
    ImGui.ImGui_DrawList_AddRectFilled(dl, gx, lby, lbx + roll_w, lby + loop_bar_h, th.loop_bg)
    ImGui.ImGui_DrawList_AddLine(dl, gx, lby + loop_bar_h - 1, lbx + roll_w, lby + loop_bar_h - 1, th.ruler_ln, 1)

    if lb_hov and mod_shift then
      ImGui.ImGui_SetMouseCursor(ctx, ImGui.ImGui_MouseCursor_ResizeNS())
      if ImGui.ImGui_IsMouseClicked(ctx, 0) then
        drag = {kind = "h-loop-resize", sy = my, oh = loop_bar_h}
      end
    elseif tk then
      local ppq0, ppq_per_step = get_take_timing(tk)
      local ls, le = reaper.GetSet_LoopTimeRange(false, true, 0, 0, false)
      if le > ls then
        local lx1 = gx + ((reaper.MIDI_GetPPQPosFromProjTime(tk, ls) - ppq0) / ppq_per_step) * step_px - scroll_x
        local lx2 = gx + ((reaper.MIDI_GetPPQPosFromProjTime(tk, le) - ppq0) / ppq_per_step) * step_px - scroll_x
        local dx1, dx2 = math.max(gx, lx1), math.min(lbx + roll_w, lx2)
        if dx2 > dx1 then
          ImGui.ImGui_DrawList_AddRectFilled(dl, dx1, lby + 2, dx2, lby + loop_bar_h - 2, th.loop_fill, 2)
          ImGui.ImGui_DrawList_AddRect(dl, dx1, lby + 2, dx2, lby + loop_bar_h - 2, th.loop_rim, 2, 0, 1.5)
          local mid_x = (dx1 + dx2) * 0.5
          local hw = math.min(18, math.max(6, (dx2 - dx1) * 0.25))
          ImGui.ImGui_DrawList_AddRectFilled(dl, mid_x - hw, lby + 3, mid_x + hw, lby + loop_bar_h - 3, 0xE8C84BFF, 2)
        end
        if lb_hov and mx >= gx then
          if math.abs(mx - lx1) <= 8 or math.abs(mx - lx2) <= 8 then
            ImGui.ImGui_SetMouseCursor(ctx, ImGui.ImGui_MouseCursor_ResizeEW())
          elseif mx > lx1 + 8 and mx < lx2 - 8 then
            ImGui.ImGui_SetMouseCursor(ctx, ImGui.ImGui_MouseCursor_Hand())
          end
        end
        if lb_hov and mx >= gx and ImGui.ImGui_IsMouseClicked(ctx, 0) then
          if math.abs(mx - lx1) <= 8 then drag = {kind = "loop-left", ls = ls, le = le}
          elseif math.abs(mx - lx2) <= 8 then drag = {kind = "loop-right", ls = ls, le = le}
          elseif mx > lx1 + 8 and mx < lx2 - 8 then drag = {kind = "loop-move", sx = mx, ls = ls, le = le}
          else
            local st = snap_step(math.max(0, (mx - gx + scroll_x) / step_px), mod_alt)
            local t0 = reaper.MIDI_GetProjTimeFromPPQPos(tk, ppq0 + st * ppq_per_step)
            drag = {kind = "loop-draw", anchor_t = t0}
          end
        end
      elseif lb_hov and mx >= gx and ImGui.ImGui_IsMouseClicked(ctx, 0) then
        local st = snap_step(math.max(0, (mx - gx + scroll_x) / step_px), mod_alt)
        local t0 = reaper.MIDI_GetProjTimeFromPPQPos(tk, ppq0 + st * ppq_per_step)
        drag = {kind = "loop-draw", anchor_t = t0}
      end
      if lb_hov and ImGui.ImGui_IsMouseClicked(ctx, 1) then
        reaper.GetSet_LoopTimeRange(true, true, 0, 0, false)
      end
    end
    ImGui.ImGui_DrawList_PopClipRect(dl)

    -- 3) MAIN PIANO ROLL CANVAS + VERTICAL SCROLLBAR
    ImGui.ImGui_InvisibleButton(ctx, "##roll_canvas", roll_w, roll_h,
      ImGui.ImGui_ButtonFlags_MouseButtonLeft() | ImGui.ImGui_ButtonFlags_MouseButtonRight())
    local cx, cy = ImGui.ImGui_GetItemRectMin(ctx)
    local hovered = ImGui.ImGui_IsItemHovered(ctx)
    local gy = cy

    if hovered and ImGui.ImGui_IsMouseClicked(ctx, 2) then
      drag = {kind = "hand-pan", sx = mx, sy = my, osx = scroll_x, osy = scroll_y}
    end

    if hovered then
      local wv, wh = ImGui.ImGui_GetMouseWheel(ctx)
      if wv ~= 0 then
        if mod_ctrl then
          local anchor = (mx - gx + scroll_x) / step_px
          step_px = clamp(step_px * (wv > 0 and 1.35 or 0.74), 0.35, 360)
          scroll_x = math.max(0, anchor * step_px - (mx - gx))
        elseif mod_alt then
          local anchor_row = (my - gy + scroll_y) / row_h
          row_h = clamp(row_h + (wv > 0 and 2 or -2), 12, 48)
          scroll_y = clamp(anchor_row * row_h - (my - gy), 0, math.max(0, #vr * row_h - roll_h))
        else
          scroll_y = clamp(scroll_y - wv * 52, 0, math.max(0, #vr * row_h - roll_h))
        end
      end
      if wh ~= 0 then scroll_x = math.max(0, scroll_x - wh * 64) end
    end

    local max_sy = math.max(0, #vr * row_h - roll_h)
    scroll_y = clamp(scroll_y, 0, max_sy)

    ImGui.ImGui_DrawList_PushClipRect(dl, cx, cy, cx + roll_w, cy + roll_h, true)
    ImGui.ImGui_DrawList_AddRectFilled(dl, cx, cy, cx + roll_w, cy + roll_h, th.grid_w)

    for idx, m in ipairs(vr) do
      local ry = gy + (idx - 1) * row_h - scroll_y
      if ry + row_h >= gy and ry <= gy + roll_h then
        local blk = is_black(m)
        local is_tonic = ((m - scale_root) % 12) == 0
        local kcol = blk and th.key_b or th.key_w
        if is_tonic then kcol = th.key_t end
        if active_audition_midi == m then kcol = th.btn_act end
        ImGui.ImGui_DrawList_AddRectFilled(dl, cx, ry, cx + key_w - 1, ry + row_h - 1, kcol)
        if is_tonic then
          ImGui.ImGui_DrawList_AddCircleFilled(dl, cx + 6, ry + row_h * 0.5, 2.8, th.accent)
        end
        local klbl = key_names[m] or midi_name(m)
        ImGui.ImGui_DrawList_AddText(dl, cx + (is_tonic and 13 or 6), ry + math.max(1, (row_h - 13) * 0.5), th.text, klbl)
        local row_bg = is_tonic and th.grid_t or (blk and th.grid_b or ((idx % 2 == 0) and th.grid_w2 or th.grid_w))
        ImGui.ImGui_DrawList_AddRectFilled(dl, gx, ry, gx + grid_w, ry + row_h, row_bg)
        ImGui.ImGui_DrawList_AddLine(dl, gx, ry + row_h - 1, gx + grid_w, ry + row_h - 1, is_tonic and 0xE0525245 or th.grid_ln_h, 1)
      end
    end

    local snap_s = SNAPS[snap_idx].step > 0 and SNAPS[snap_idx].step or 4
    local base_s = (snap_s >= 8) and snap_s or 4
    local vis_sub = snap_s
    while vis_sub * step_px < 6 and vis_sub < 16 do vis_sub = vis_sub * 2 end
    local bar_step = step_px >= 1.5 and 16 or 64
    local first_s = math.floor(scroll_x / step_px / base_s) * base_s
    local last_s = math.ceil((scroll_x + grid_w) / step_px)
    for s = first_s, last_s, base_s do
      if s >= 0 then
        local lx = gx + s * step_px - scroll_x
        if s % bar_step == 0 then
          ImGui.ImGui_DrawList_AddLine(dl, lx, gy, lx, gy + roll_h, th.grid_ln_v, 1)
        elseif step_px >= 3 then
          ImGui.ImGui_DrawList_AddLine(dl, lx, gy, lx, gy + roll_h, th.grid_ln_h, 1)
        end
      end
    end
    if vis_sub * step_px >= 6 and snap_s < 8 then
      local k0 = math.floor((scroll_x / step_px) / vis_sub)
      local k1 = math.ceil(((scroll_x + grid_w) / step_px) / vis_sub)
      for k = k0, k1 do
        local st = k * vis_sub + swing_offset_for_k(k, vis_sub)
        if st >= 0 and math.abs(st % 4) > 0.01 then
          local lx = gx + st * step_px - scroll_x
          ImGui.ImGui_DrawList_AddLine(dl, lx, gy, lx, gy + roll_h, th.grid_ln_sub, 1)
        end
      end
    end

    local clip_end_x = gx + clip_len_steps * step_px - scroll_x
    if clip_end_x < gx + grid_w then
      ImGui.ImGui_DrawList_AddRectFilled(dl, math.max(gx, clip_end_x), gy, gx + grid_w, gy + roll_h, 0x333A4528)
      if clip_end_x >= gx then
        ImGui.ImGui_DrawList_AddLine(dl, clip_end_x, gy, clip_end_x, gy + roll_h, th.accent, 2)
      end
    end
    if not show_lines and hovered and math.abs(mx - clip_end_x) <= 6 then
      ImGui.ImGui_SetMouseCursor(ctx, ImGui.ImGui_MouseCursor_ResizeEW())
      if ImGui.ImGui_IsMouseClicked(ctx, 0) then
        drag = {kind = "clip-resize", sx = mx, olen = clip_len_steps}
      end
    end

    if show_ghosts then
      for _, gn in ipairs(ghost_notes) do
        local ri = midi_to_row(vr, gn.midi)
        local nx1 = gx + gn.start * step_px - scroll_x
        local nx2 = gx + (gn.start + gn.duration) * step_px - scroll_x
        local ny1 = gy + ri * row_h - scroll_y + 2
        if nx2 >= gx and nx1 <= gx + grid_w and ny1 + row_h >= gy and ny1 <= gy + roll_h then
          ImGui.ImGui_DrawList_AddRectFilled(dl, nx1, ny1, math.max(nx1 + 3, nx2), ny1 + row_h - 4, gn.col, 2)
        end
      end
    end

    for _, n in ipairs(notes) do
      local ri = midi_to_row(vr, n.midi)
      local nx1 = gx + n.start * step_px - scroll_x
      local nx2 = gx + (n.start + n.duration) * step_px - scroll_x
      local ny1 = gy + ri * row_h - scroll_y + 1
      local ny2 = ny1 + row_h - 2
      if nx2 >= gx and nx1 <= gx + grid_w and ny2 >= gy and ny1 <= gy + roll_h then
        local sel = is_sel(n.id)
        ImGui.ImGui_DrawList_AddRectFilled(dl, nx1, ny1, math.max(nx1 + 4, nx2), ny2, sel and th.note_sel or th.note, 3)
        ImGui.ImGui_DrawList_AddRect(dl, nx1, ny1, math.max(nx1 + 4, nx2), ny2, sel and th.note_sel_rim or th.note_rim, 3, 0, sel and 2 or 1)
        if fades_enabled then
          local nw = math.max(4, nx2 - nx1)
          local fi_x = nx1 + (n.fadeIn or 0) * nw
          local fo_x = nx2 - (n.fadeOut or 0) * nw
          if (n.fadeIn or 0) > 0.005 then
            local prevx, prevy = nx1, ny2
            for s = 1, 12 do
              local u = s / 12
              local sx = nx1 + u * (fi_x - nx1)
              local sy = ny2 - (0.5 - 0.5 * math.cos(u * math.pi)) * (ny2 - ny1)
              ImGui.ImGui_DrawList_AddLine(dl, prevx, prevy, sx, sy, 0xFCD34DFF, 2.0)
              prevx, prevy = sx, sy
            end
          end
          if (n.fadeOut or 0) > 0.005 then
            local prevx, prevy = fo_x, ny1
            for s = 1, 12 do
              local u = s / 12
              local sx = fo_x + u * (nx2 - fo_x)
              local sy = ny1 + (0.5 - 0.5 * math.cos(u * math.pi)) * (ny2 - ny1)
              ImGui.ImGui_DrawList_AddLine(dl, prevx, prevy, sx, sy, 0x34D399FF, 2.0)
              prevx, prevy = sx, sy
            end
          end
          ImGui.ImGui_DrawList_AddCircleFilled(dl, fi_x, ny1 + 2, 4.0, 0xFCD34DFF)
          ImGui.ImGui_DrawList_AddCircleFilled(dl, fo_x, ny1 + 2, 4.0, 0x34D399FF)
          if hovered and my >= ny1 and my <= ny2 and (math.abs(mx - fi_x) <= 7 or math.abs(mx - fo_x) <= 7) then
            ImGui.ImGui_SetMouseCursor(ctx, ImGui.ImGui_MouseCursor_ResizeEW())
          end
        elseif not show_lines and hovered and my >= ny1 and my <= ny2 and (math.abs(mx - nx1) <= 7 or math.abs(mx - nx2) <= 7) then
          ImGui.ImGui_SetMouseCursor(ctx, ImGui.ImGui_MouseCursor_ResizeEW())
        end
        if nx2 - nx1 >= 18 then
          ImGui.ImGui_DrawList_AddText(dl, nx1 + 4, ny1 + math.max(0, (row_h - 14) * 0.5), th.note_txt, key_names[n.midi] or midi_name(n.midi))
        end
      end
    end

    local del_bx1, del_by1, del_bx2, del_by2 = nil, nil, nil, nil
    if not show_lines and #selected_ids > 0 then
      local top_ny1, min_nx1, max_nx2 = 999999, 999999, -999999
      for _, n in ipairs(notes) do
        if is_sel(n.id) then
          local ri = midi_to_row(vr, n.midi)
          local ny1 = gy + ri * row_h - scroll_y + 1
          local nx1 = gx + n.start * step_px - scroll_x
          local nx2 = gx + (n.start + n.duration) * step_px - scroll_x
          if ny1 < top_ny1 then top_ny1 = ny1 end
          if nx1 < min_nx1 then min_nx1 = nx1 end
          if nx2 > max_nx2 then max_nx2 = nx2 end
        end
      end
      if top_ny1 < 999999 then
        local bw, bh = 28, 15
        local mid_x = (min_nx1 + max_nx2) * 0.5
        del_bx1 = clamp(mid_x - bw * 0.5, gx + 2, gx + grid_w - bw - 2)
        del_by1 = (top_ny1 - bh - 3 >= gy) and (top_ny1 - bh - 3) or (top_ny1 + row_h + 2)
        del_bx2, del_by2 = del_bx1 + bw, del_by1 + bh
        local del_hov = hovered and mx >= del_bx1 and mx <= del_bx2 and my >= del_by1 and my <= del_by2
        ImGui.ImGui_DrawList_AddRectFilled(dl, del_bx1, del_by1, del_bx2, del_by2, del_hov and 0xE04848FF or 0xC83C3CFF, 3)
        ImGui.ImGui_DrawList_AddText(dl, del_bx1 + 4, del_by1 + 1, 0xFFFFFFFF, "del")
        if del_hov then ImGui.ImGui_SetMouseCursor(ctx, ImGui.ImGui_MouseCursor_Hand()) end
      end
    end

    if show_lines then
      for _, n in ipairs(notes) do
        local sel = is_sel(n.id)
        local cnt = (n.lfoSegments and #n.lfoSegments > 0) and 80 or 32
        local prevx, prevy = nil, nil
        for i = 0, cnt do
          local tn = i / cnt
          local px = gx + (n.start + tn * n.duration) * step_px - scroll_x
          local py = gy + midi_float_to_y(vr, n.midi + eval_pitch(n, tn)) - scroll_y
          if prevx then
            ImGui.ImGui_DrawList_AddLine(dl, prevx, prevy, px, py, 0xFFFFFFCC, sel and 4.2 or 3.2)
            ImGui.ImGui_DrawList_AddLine(dl, prevx, prevy, px, py, sel and 0x0284C7FF or 0x0284C7AA, sel and 2.4 or 1.7)
          end
          prevx, prevy = px, py
        end
        for idx, pt in ipairs(n.pitchCurve) do
          local px = gx + (n.start + pt.t * n.duration) * step_px - scroll_x
          local py = gy + midi_float_to_y(vr, n.midi + pt.v * pitch_range) - scroll_y
          local pt_sel = is_pt_sel(n.id, idx)
          local r = pt_sel and 6.0 or (sel and 5.0 or 4.0)
          local fill = pt_sel and 0xFCD34DFF or (sel and 0xFFFFFFFF or 0xBAE6FDFF)
          local rim  = pt_sel and 0xFFFFFFFF or (sel and 0x0284C7FF or 0x0284C7CC)
          ImGui.ImGui_DrawList_AddCircleFilled(dl, px, py, r, fill)
          ImGui.ImGui_DrawList_AddCircle(dl, px, py, r, rim, 0, 1.5)
        end
        for s_idx = 1, #n.pitchCurve - 1 do
          local a, b = n.pitchCurve[s_idx], n.pitchCurve[s_idx + 1]
          if b.t - a.t >= 0.04 then
            local um = clamp(a.um or 0.5, 0.08, 0.92)
            local tH = a.t + (b.t - a.t) * um
            local vH = sample_curve({a, b}, tH)
            local dx = gx + (n.start + tH * n.duration) * step_px - scroll_x
            local dy = gy + midi_float_to_y(vr, n.midi + vH * pitch_range) - scroll_y
            local act = math.abs(a.curve or 0) > 0.02
            local d_rad = act and 5.0 or 4.0
            local d_fill = act and 0x34D399FF or 0x18181BFF
            local d_rim  = act and 0xFFFFFFFF or 0xFCD34DFF
            ImGui.ImGui_DrawList_AddQuadFilled(dl, dx, dy - d_rad, dx + d_rad, dy, dx, dy + d_rad, dx - d_rad, dy, d_fill)
            ImGui.ImGui_DrawList_AddQuad(dl, dx, dy - d_rad, dx + d_rad, dy, dx, dy + d_rad, dx - d_rad, dy, d_rim, 1.2)
          end
        end
      end
    end

    local pt_del_x1, pt_del_y1, pt_del_x2, pt_del_y2 = nil, nil, nil, nil
    if show_lines and #selected_pts > 0 then
      local top_px, top_py = 0, 999999
      for _, sp in ipairs(selected_pts) do
        for _, n in ipairs(notes) do
          if n.id == sp.note_id and n.pitchCurve[sp.idx] then
            local pt = n.pitchCurve[sp.idx]
            local px = gx + (n.start + pt.t * n.duration) * step_px - scroll_x
            local py = gy + midi_float_to_y(vr, n.midi + pt.v * pitch_range) - scroll_y
            if py < top_py then top_py = py; top_px = px end
          end
        end
      end
      if top_py < 999999 then
        local lbl = #selected_pts > 1 and ("Del (" .. #selected_pts .. ")") or "Del"
        local bw, bh = #selected_pts > 1 and 46 or 28, 16
        pt_del_x1 = clamp(top_px + 12, gx + 2, gx + grid_w - bw - 2)
        pt_del_y1 = (top_py - bh - 6 >= gy) and (top_py - bh - 6) or (top_py + 10)
        pt_del_x2, pt_del_y2 = pt_del_x1 + bw, pt_del_y1 + bh
        local hov = hovered and mx >= pt_del_x1 and mx <= pt_del_x2 and my >= pt_del_y1 and my <= pt_del_y2
        ImGui.ImGui_DrawList_AddRectFilled(dl, pt_del_x1, pt_del_y1, pt_del_x2, pt_del_y2, hov and 0xF43F5EFF or 0xE11D48FF, 3)
        ImGui.ImGui_DrawList_AddText(dl, pt_del_x1 + 4, pt_del_y1 + 1, 0xFFFFFFFF, lbl)
        if hov then ImGui.ImGui_SetMouseCursor(ctx, ImGui.ImGui_MouseCursor_Hand()) end
      end
    end

    if marquee then
      ImGui.ImGui_DrawList_AddRectFilled(dl, math.min(marquee.x1, marquee.x2), math.min(marquee.y1, marquee.y2), math.max(marquee.x1, marquee.x2), math.max(marquee.y1, marquee.y2), 0x7E6BB826)
      ImGui.ImGui_DrawList_AddRect(dl, math.min(marquee.x1, marquee.x2), math.min(marquee.y1, marquee.y2), math.max(marquee.x1, marquee.x2), math.max(marquee.y1, marquee.y2), th.accent, 0, 0, 1)
    end

    if tk then
      local ppq0, ppq_per_step = get_take_timing(tk)
      local ex = gx + ((reaper.MIDI_GetPPQPosFromProjTime(tk, reaper.GetCursorPosition()) - ppq0) / ppq_per_step) * step_px - scroll_x
      if ex >= gx and ex <= gx + grid_w then
        for dy = gy, gy + roll_h - 4, 12 do
          ImGui.ImGui_DrawList_AddLine(dl, ex, dy, ex, math.min(gy + roll_h, dy + 4), 0x8A909938, 1)
        end
      end
      if (play_st & 1) == 1 then
        local phx = gx + ((reaper.MIDI_GetPPQPosFromProjTime(tk, reaper.GetPlayPosition()) - ppq0) / ppq_per_step) * step_px - scroll_x
        if phx >= gx and phx <= gx + grid_w then
          ImGui.ImGui_DrawList_AddLine(dl, phx, gy, phx, gy + roll_h, 0x7C3AED38, 4)
          ImGui.ImGui_DrawList_AddLine(dl, phx, gy, phx, gy + roll_h, 0x5B21B688, 1.5)
        end
      end
    end
    if drag and drag.kind == "ruler-scrub" then
      local sx = clamp(mx, gx, gx + grid_w)
      ImGui.ImGui_DrawList_AddLine(dl, sx, gy, sx, gy + roll_h, 0xA855F788, 2.5)
    end
    ImGui.ImGui_DrawList_PopClipRect(dl)

    -- Vertical Scrollbar
    ImGui.ImGui_SameLine(ctx, 0, 2)
    ImGui.ImGui_InvisibleButton(ctx, "##v_scroll", sb_size, roll_h)
    local vsx, vsy = ImGui.ImGui_GetItemRectMin(ctx)
    local v_hov = ImGui.ImGui_IsItemHovered(ctx)
    local total_h = math.max(roll_h, #vr * row_h)
    local v_thumb_h = math.min(roll_h * 0.65, clamp((roll_h / total_h) * roll_h, 32, roll_h))
    local v_thumb_y = vsy + (max_sy > 0 and (scroll_y / max_sy) * (roll_h - v_thumb_h) or 0)
    ImGui.ImGui_DrawList_AddRectFilled(dl, vsx, vsy, vsx + sb_size, vsy + roll_h, th.sb_bg, 4)
    ImGui.ImGui_DrawList_AddRectFilled(dl, vsx + 2, v_thumb_y, vsx + sb_size - 2, v_thumb_y + v_thumb_h, v_hov and th.accent or th.sb_thumb, 4)
    ImGui.ImGui_DrawList_AddLine(dl, vsx + 4, v_thumb_y + 4, vsx + sb_size - 4, v_thumb_y + 4, 0xFFFFFFFF, 1.5)
    ImGui.ImGui_DrawList_AddLine(dl, vsx + 4, v_thumb_y + v_thumb_h - 4, vsx + sb_size - 4, v_thumb_y + v_thumb_h - 4, 0xFFFFFFFF, 1.5)
    if v_hov then
      local v_edge = (math.abs(my - v_thumb_y) <= 8) or (math.abs(my - (v_thumb_y + v_thumb_h)) <= 8)
      ImGui.ImGui_SetMouseCursor(ctx, v_edge and ImGui.ImGui_MouseCursor_ResizeNS() or ImGui.ImGui_MouseCursor_Hand())
      if ImGui.ImGui_IsMouseClicked(ctx, 0) then
        if math.abs(my - v_thumb_y) <= 8 or math.abs(my - (v_thumb_y + v_thumb_h)) <= 8 then
          drag = {kind = "v-zoom", sy = my, orh = row_h, dir = -1}
        else
          drag = {kind = "v-scroll", sy = my, osy = scroll_y, track = math.max(1, roll_h - v_thumb_h)}
        end
      end
    end

    -- Horizontal Scrollbar
    ImGui.ImGui_InvisibleButton(ctx, "##h_scroll", roll_w, sb_size)
    local hsx, hsy = ImGui.ImGui_GetItemRectMin(ctx)
    local h_hov = ImGui.ImGui_IsItemHovered(ctx)
    local max_sx = math.max(grid_w + 400, math.max(clip_len_steps + 32, 64) * step_px)
    local h_thumb_w = math.min(grid_w * 0.65, clamp((grid_w / max_sx) * grid_w, 36, grid_w))
    local h_thumb_x = hsx + key_w + (max_sx > grid_w and clamp(scroll_x / (max_sx - grid_w), 0, 1) * (grid_w - h_thumb_w) or 0)
    ImGui.ImGui_DrawList_AddRectFilled(dl, hsx + key_w, hsy, hsx + roll_w, hsy + sb_size, th.sb_bg, 4)
    ImGui.ImGui_DrawList_AddRectFilled(dl, h_thumb_x, hsy + 2, h_thumb_x + h_thumb_w, hsy + sb_size - 2, h_hov and th.accent or th.sb_thumb, 4)
    ImGui.ImGui_DrawList_AddLine(dl, h_thumb_x + 4, hsy + 4, h_thumb_x + 4, hsy + sb_size - 4, 0xFFFFFFFF, 1.5)
    ImGui.ImGui_DrawList_AddLine(dl, h_thumb_x + h_thumb_w - 4, hsy + 4, h_thumb_x + h_thumb_w - 4, hsy + sb_size - 4, 0xFFFFFFFF, 1.5)
    if h_hov and mx >= hsx + key_w then
      local h_edge = (math.abs(mx - h_thumb_x) <= 8) or (math.abs(mx - (h_thumb_x + h_thumb_w)) <= 8)
      ImGui.ImGui_SetMouseCursor(ctx, h_edge and ImGui.ImGui_MouseCursor_ResizeEW() or ImGui.ImGui_MouseCursor_Hand())
      if ImGui.ImGui_IsMouseClicked(ctx, 0) then
        if math.abs(mx - h_thumb_x) <= 8 or math.abs(mx - (h_thumb_x + h_thumb_w)) <= 8 then
          drag = {kind = "h-zoom", sx = mx, opx = step_px, dir = -1}
        else
          drag = {kind = "h-scroll", sx = mx, osx = scroll_x, track = math.max(1, grid_w - h_thumb_w), max_sx = math.max(1, max_sx - grid_w)}
        end
      end
    end

    if hovered and mx >= gx and ImGui.ImGui_IsMouseClicked(ctx, 1) then
      marquee = {x1 = mx, y1 = my, x2 = mx, y2 = my}
    end
    if marquee then
      if mx > gx + grid_w - 20 then
        local ds = math.max(6, (mx - (gx + grid_w - 20)) * 0.35)
        scroll_x = scroll_x + ds
        marquee.x1 = marquee.x1 - ds
      elseif mx < gx + 20 and scroll_x > 0 then
        local ds = math.min(scroll_x, math.max(6, (gx + 20 - mx) * 0.35))
        scroll_x = scroll_x - ds
        marquee.x1 = marquee.x1 + ds
      end
      if my > gy + roll_h - 20 and scroll_y < max_sy then
        local ds = math.min(max_sy - scroll_y, math.max(4, (my - (gy + roll_h - 20)) * 0.35))
        scroll_y = scroll_y + ds
        marquee.y1 = marquee.y1 - ds
      elseif my < gy + 20 and scroll_y > 0 then
        local ds = math.min(scroll_y, math.max(4, (gy + 20 - my) * 0.35))
        scroll_y = scroll_y - ds
        marquee.y1 = marquee.y1 + ds
      end
      marquee.x2, marquee.y2 = mx, my
      local minx, maxx = math.min(marquee.x1, marquee.x2), math.max(marquee.x1, marquee.x2)
      local miny, maxy = math.min(marquee.y1, marquee.y2), math.max(marquee.y1, marquee.y2)
      selected_ids = {}
      selected_pts = {}
      for _, n in ipairs(notes) do
        local ri = midi_to_row(vr, n.midi)
        local nx1 = gx + n.start * step_px - scroll_x
        local nx2 = gx + (n.start + n.duration) * step_px - scroll_x
        local ny1 = gy + ri * row_h - scroll_y
        if nx2 >= minx and nx1 <= maxx and ny1 + row_h >= miny and ny1 <= maxy then
          selected_ids[#selected_ids + 1] = n.id
        end
        if show_lines then
          for idx, pt in ipairs(n.pitchCurve) do
            local px = gx + (n.start + pt.t * n.duration) * step_px - scroll_x
            local py = gy + midi_float_to_y(vr, n.midi + pt.v * pitch_range) - scroll_y
            if px >= minx and px <= maxx and py >= miny and py <= maxy then
              selected_pts[#selected_pts + 1] = {note_id = n.id, idx = idx}
              if not is_sel(n.id) then selected_ids[#selected_ids + 1] = n.id end
            end
          end
        end
      end
      if not ImGui.ImGui_IsMouseDown(ctx, 1) then marquee = nil end
    end

    if hovered and del_bx1 and ImGui.ImGui_IsMouseClicked(ctx, 0) and mx >= del_bx1 and mx <= del_bx2 and my >= del_by1 and my <= del_by2 then
      delete_selected(tk)
    elseif hovered and pt_del_x1 and ImGui.ImGui_IsMouseClicked(ctx, 0) and mx >= pt_del_x1 and mx <= pt_del_x2 and my >= pt_del_y1 and my <= pt_del_y2 then
      delete_selected(tk)
    elseif hovered and ImGui.ImGui_IsMouseClicked(ctx, 0) and not drag then
      if mx < gx then
        local km = y_to_midi(vr, my - gy + scroll_y)
        if ImGui.ImGui_IsMouseDoubleClicked(ctx, 0) then
          stop_audition()
          rename_key_midi = km
          rename_key_buf = key_names[km] or ""
          rename_focus_next = true
          ImGui.ImGui_OpenPopup(ctx, "rename_key_popup")
        else
          play_audition(km, last_vel, nil)
          drag = {kind = "piano-key", last_m = km}
        end
      else
        local rx, ry = mx - gx + scroll_x, my - gy + scroll_y
        local raw_step = math.max(0, rx / step_px)
        local dbl = ImGui.ImGui_IsMouseDoubleClicked(ctx, 0)

        if show_lines then
          local handled_line = false
          for i = #notes, 1, -1 do
            local n = notes[i]
            for idx, pt in ipairs(n.pitchCurve) do
              local px = gx + (n.start + pt.t * n.duration) * step_px - scroll_x
              local py = gy + midi_float_to_y(vr, n.midi + pt.v * pitch_range) - scroll_y
              if math.abs(mx - px) <= 8 and math.abs(my - py) <= 8 then
                handled_line = true
                if not is_sel(n.id) then selected_ids = {n.id} end
                if dbl then
                  if idx == 1 or idx == #n.pitchCurve then
                    pt.v = 0; pt.curve = 0; pt.um = 0.5
                  else
                    table.remove(n.pitchCurve, idx)
                  end
                  selected_pts = {}; mark_dirty(tk)
                else
                  if not mod_ctrl and not is_pt_sel(n.id, idx) then
                    selected_pts = {{note_id = n.id, idx = idx}}
                  elseif mod_ctrl and not is_pt_sel(n.id, idx) then
                    selected_pts[#selected_pts + 1] = {note_id = n.id, idx = idx}
                  end
                  local group_items = {}
                  if #selected_pts > 1 then
                    for _, sp in ipairs(selected_pts) do
                      for _, sn in ipairs(notes) do
                        if sn.id == sp.note_id and sn.pitchCurve[sp.idx] then
                          group_items[#group_items + 1] = {note = sn, idx = sp.idx, ov = sn.pitchCurve[sp.idx].v, ot = sn.pitchCurve[sp.idx].t}
                        end
                      end
                    end
                  elseif #selected_ids > 1 then
                    for _, sn in ipairs(notes) do
                      if is_sel(sn.id) then
                        local p_i = clamp(idx, 1, #sn.pitchCurve)
                        group_items[#group_items + 1] = {note = sn, idx = p_i, ov = sn.pitchCurve[p_i].v, ot = sn.pitchCurve[p_i].t}
                      end
                    end
                  end
                  drag = {kind = "pitch-pt", note = n, idx = idx, sy = my, ov = pt.v, ot = pt.t, group = group_items}
                end
                break
              end
            end
            if handled_line then break end
            for s_idx = 1, #n.pitchCurve - 1 do
              local a, b = n.pitchCurve[s_idx], n.pitchCurve[s_idx + 1]
              if b.t - a.t >= 0.04 then
                local um = clamp(a.um or 0.5, 0.08, 0.92)
                local tH = a.t + (b.t - a.t) * um
                local vH = sample_curve({a, b}, tH)
                local dx = gx + (n.start + tH * n.duration) * step_px - scroll_x
                local dy = gy + midi_float_to_y(vr, n.midi + vH * pitch_range) - scroll_y
                if math.abs(mx - dx) <= 8 and math.abs(my - dy) <= 8 then
                  handled_line = true
                  if not is_sel(n.id) then selected_ids = {n.id} end
                  if dbl then
                    a.curve = 0; a.um = 0.5; mark_dirty(tk)
                  else
                    drag = {kind = "pitch-bend", note = n, idx = s_idx}
                  end
                  break
                end
              end
            end
            if handled_line then break end
            if raw_step >= n.start and raw_step <= n.start + n.duration then
              local tn = clamp((raw_step - n.start) / math.max(0.01, n.duration), 0.002, 0.998)
              local curve_y = gy + midi_float_to_y(vr, n.midi + sample_curve(n.pitchCurve, tn) * pitch_range) - scroll_y
              local ri = midi_to_row(vr, n.midi)
              local in_note_row = ry >= ri * row_h and ry <= (ri + 1) * row_h
              if math.abs(my - curve_y) <= 10 or in_note_row then
                handled_line = true
                if not is_sel(n.id) then selected_ids = {n.id} end
                local mf = y_to_midi_float(vr, ry)
                local val = clamp((mf - n.midi) / math.max(1, pitch_range), -1, 1)
                local new_pt = {t = tn, v = val, curve = 0, um = 0.5}
                table.insert(n.pitchCurve, new_pt)
                table.sort(n.pitchCurve, function(a, b) return a.t < b.t end)
                local p_idx = 1
                for idx, pt in ipairs(n.pitchCurve) do if pt == new_pt then p_idx = idx; break end end
                selected_pts = {{note_id = n.id, idx = p_idx}}
                drag = {kind = "pitch-pt", note = n, idx = p_idx, sy = my, ov = val, ot = tn, group = {}}
                break
              end
            end
          end
          if handled_line then goto skip_note_click end
        end

        local hit_note = nil
        for pass = 1, 2 do
          for i = #notes, 1, -1 do
            local n = notes[i]
            if (pass == 1 and is_sel(n.id)) or (pass == 2 and not is_sel(n.id)) then
              local ri = midi_to_row(vr, n.midi)
              local nx1 = gx + n.start * step_px - scroll_x
              local nx2 = gx + (n.start + n.duration) * step_px - scroll_x
              if ry >= ri * row_h and ry <= (ri + 1) * row_h and ((raw_step >= n.start and raw_step <= n.start + n.duration) or math.abs(mx - nx1) <= 7 or math.abs(mx - nx2) <= 7) then
                hit_note = n; break
              end
            end
          end
          if hit_note then break end
        end
        if hit_note then
          if dbl then
            for i, n in ipairs(notes) do if n.id == hit_note.id then table.remove(notes, i) break end end
            selected_ids = {}; mark_dirty(tk)
          else
            if not mod_ctrl and not is_sel(hit_note.id) then selected_ids = {hit_note.id}
            elseif mod_ctrl and not is_sel(hit_note.id) then selected_ids[#selected_ids + 1] = hit_note.id end
            local nx1 = gx + hit_note.start * step_px - scroll_x
            local nx2 = gx + (hit_note.start + hit_note.duration) * step_px - scroll_x
            local nw = math.max(4, nx2 - nx1)
            local fi_x = nx1 + (hit_note.fadeIn or 0) * nw
            local fo_x = nx2 - (hit_note.fadeOut or 0) * nw
            if fades_enabled and math.abs(mx - fi_x) <= 7 then
              local items = {}
              for _, n in ipairs(notes) do if is_sel(n.id) then items[#items + 1] = n end end
              drag = {kind = "fade-in", note = hit_note, lx = cx, items = items}
            elseif fades_enabled and math.abs(mx - fo_x) <= 7 then
              local items = {}
              for _, n in ipairs(notes) do if is_sel(n.id) then items[#items + 1] = n end end
              drag = {kind = "fade-out", note = hit_note, lx = cx, items = items}
            elseif not fades_enabled and math.abs(mx - nx1) <= 7 then
              local items = {}
              for _, n in ipairs(notes) do if is_sel(n.id) then items[#items + 1] = {note = n, os = n.start, odur = n.duration} end end
              drag = {kind = "resize-left", note = hit_note, sx = mx, osx = scroll_x, os = hit_note.start, odur = hit_note.duration, items = items}
            elseif not fades_enabled and math.abs(mx - nx2) <= 7 then
              local items, min_st, max_end = {}, 999999, 0
              for _, n in ipairs(notes) do
                if is_sel(n.id) then
                  items[#items + 1] = {note = n, os = n.start, odur = n.duration}
                  if n.start < min_st then min_st = n.start end
                  if n.start + n.duration > max_end then max_end = n.start + n.duration end
                end
              end
              drag = {kind = mod_alt and "stretch-right" or "resize-right", note = hit_note, sx = mx, osx = scroll_x, odur = hit_note.duration, items = items, min_st = min_st, orig_span = math.max(0.125, max_end - min_st)}
            else
              local snap_notes, min_os = {}, 999999
              if mod_ctrl then
                local new_ids = {}
                for _, n in ipairs(notes) do
                  if is_sel(n.id) then
                    local nid = "n_" .. tostring(next_id); next_id = next_id + 1
                    local clone = {id = nid, midi = n.midi, start = n.start, duration = n.duration, velocity = n.velocity, fadeIn = n.fadeIn or 0, fadeOut = n.fadeOut or 0, pitchCurve = clone_curve(n.pitchCurve), slideCurve = clone_curve(n.slideCurve), pressureCurve = clone_curve(n.pressureCurve), modCurve = clone_curve(n.modCurve), lfoSegments = clone_lfos(n.lfoSegments)}
                    notes[#notes + 1] = clone; new_ids[#new_ids + 1] = nid
                    snap_notes[#snap_notes + 1] = {note = clone, os = clone.start, om = clone.midi}
                    if clone.start < min_os then min_os = clone.start end
                  end
                end
                selected_ids = new_ids
              else
                for _, n in ipairs(notes) do
                  if is_sel(n.id) then
                    snap_notes[#snap_notes + 1] = {note = n, os = n.start, om = n.midi}
                    if n.start < min_os then min_os = n.start end
                  end
                end
              end
              drag = {kind = "move", sx = mx, sy = my, osx = scroll_x, osy = scroll_y, items = snap_notes, min_os = min_os}
            end
          end
        elseif not show_lines then
          if not tk and active_track_ptr then tk = create_mini_clip_on_track(active_track_ptr); active_take_ptr = tk end
          local m = y_to_midi(vr, ry)
          local st = floor_snap_step(raw_step)
          if st < clip_len_steps then
            local dur = math.min(last_dur, clip_len_steps - st)
            local nid = "n_" .. tostring(next_id); next_id = next_id + 1
            notes[#notes + 1] = {id = nid, midi = m, start = st, duration = dur, velocity = last_vel, fadeIn = 0.0, fadeOut = 0.0, pitchCurve = {{t=0,v=0,curve=0,um=0.5},{t=1,v=0,curve=0,um=0.5}}, slideCurve = {{t=0,v=0.5},{t=1,v=0.5}}, pressureCurve = {{t=0,v=0.75},{t=1,v=0.75}}, modCurve = {{t=0,v=0.0},{t=1,v=0.0}}, lfoSegments = {}}
            selected_ids = {nid}
            play_audition(m, last_vel, 0.25)
            mark_dirty(tk)
          end
        end
        ::skip_note_click::
      end
    end

    if ImGui.ImGui_BeginPopup(ctx, "rename_key_popup") then
      ImGui.ImGui_Text(ctx, "Key Name (" .. midi_name(rename_key_midi or 60) .. "):")
      if rename_focus_next then ImGui.ImGui_SetKeyboardFocusHere(ctx); rename_focus_next = false end
      local enter_hit, new_txt = ImGui.ImGui_InputText(ctx, "##key_ren", rename_key_buf, ImGui.ImGui_InputTextFlags_EnterReturnsTrue())
      rename_key_buf = new_txt
      if enter_hit or ImGui.ImGui_Button(ctx, "OK") then
        if rename_key_midi then
          key_names[rename_key_midi] = (rename_key_buf ~= "") and rename_key_buf or nil
          save_key_names()
        end
        rename_key_midi = nil
        ImGui.ImGui_CloseCurrentPopup(ctx)
      end
      ImGui.ImGui_SameLine(ctx)
      if ImGui.ImGui_Button(ctx, "Reset") then
        if rename_key_midi then key_names[rename_key_midi] = nil; save_key_names() end
        rename_key_midi = nil
        ImGui.ImGui_CloseCurrentPopup(ctx)
      end
      ImGui.ImGui_EndPopup(ctx)
    elseif rename_key_midi then
      rename_key_midi = nil
    end

    if drag then
      if drag.kind == "move" or drag.kind == "resize-right" or drag.kind == "stretch-right" or drag.kind == "resize-left" then
        if mx > gx + grid_w - 20 then
          scroll_x = scroll_x + math.max(6, (mx - (gx + grid_w - 20)) * 0.35)
        elseif mx < gx + 20 and scroll_x > 0 then
          scroll_x = math.max(0, scroll_x - math.max(6, (gx + 20 - mx) * 0.35))
        end
      end
      if drag.kind == "move" then
        if my > gy + roll_h - 20 and scroll_y < max_sy then
          scroll_y = math.min(max_sy, scroll_y + math.max(4, (my - (gy + roll_h - 20)) * 0.35))
        elseif my < gy + 20 and scroll_y > 0 then
          scroll_y = math.max(0, scroll_y - math.max(4, (gy + 20 - my) * 0.35))
        end
      end

      if drag.kind == "piano-key" then
        local km = y_to_midi(vr, my - gy + scroll_y)
        if km ~= drag.last_m then
          drag.last_m = km
          play_audition(km, last_vel, nil)
        end
      elseif drag.kind == "lane-resize" then
        ImGui.ImGui_SetMouseCursor(ctx, ImGui.ImGui_MouseCursor_ResizeNS())
        lane_h = clamp(drag.olh + (drag.sy - my), 56, math.max(80, avail_h - 180))
      elseif drag.kind == "h-ruler-resize" then
        ImGui.ImGui_SetMouseCursor(ctx, ImGui.ImGui_MouseCursor_ResizeNS())
        ruler_h = clamp(drag.oh + (my - drag.sy), 20, 64)
      elseif drag.kind == "h-loop-resize" then
        ImGui.ImGui_SetMouseCursor(ctx, ImGui.ImGui_MouseCursor_ResizeNS())
        loop_bar_h = clamp(drag.oh + (my - drag.sy), 12, 48)
      elseif drag.kind == "lane-ruler-resize" then
        ImGui.ImGui_SetMouseCursor(ctx, ImGui.ImGui_MouseCursor_ResizeNS())
        lane_ruler_h = clamp(drag.oh + (my - drag.sy), 18, 56)
      elseif drag.kind == "fx-loop-resize" then
        ImGui.ImGui_SetMouseCursor(ctx, ImGui.ImGui_MouseCursor_ResizeNS())
        fx_loop_h = clamp(drag.oh + (my - drag.sy), 10, 42)
      elseif drag.kind == "v-scroll" and drag.track > 0 then
        ImGui.ImGui_SetMouseCursor(ctx, ImGui.ImGui_MouseCursor_ResizeNS())
        scroll_y = clamp(drag.osy + ((my - drag.sy) / drag.track) * max_sy, 0, max_sy)
      elseif drag.kind == "v-zoom" then
        ImGui.ImGui_SetMouseCursor(ctx, ImGui.ImGui_MouseCursor_ResizeNS())
        row_h = clamp(math.floor(drag.orh + (my - drag.sy) * 0.08 * drag.dir + 0.5), 12, 48)
      elseif drag.kind == "h-scroll" then
        ImGui.ImGui_SetMouseCursor(ctx, ImGui.ImGui_MouseCursor_Hand())
        scroll_x = math.max(0, drag.osx + ((mx - drag.sx) / drag.track) * drag.max_sx)
      elseif drag.kind == "h-zoom" then
        ImGui.ImGui_SetMouseCursor(ctx, ImGui.ImGui_MouseCursor_ResizeEW())
        step_px = clamp(drag.opx * (1.006 ^ ((mx - drag.sx) * drag.dir)), 0.35, 360)
      elseif drag.kind == "clip-resize" and tk then
        ImGui.ImGui_SetMouseCursor(ctx, ImGui.ImGui_MouseCursor_ResizeEW())
        clip_len_steps = math.max(4, snap_step(drag.olen + (mx - drag.sx) / step_px, mod_alt))
        local item = reaper.GetMediaItemTake_Item(tk)
        local ppq0, ppq_per_step, item_pos = get_take_timing(tk)
        local new_end = reaper.MIDI_GetProjTimeFromPPQPos(tk, ppq0 + clip_len_steps * ppq_per_step)
        reaper.SetMediaItemInfo_Value(item, "D_LENGTH", math.max(0.1, new_end - item_pos))
      elseif drag.kind == "loop-left" and tk then
        ImGui.ImGui_SetMouseCursor(ctx, ImGui.ImGui_MouseCursor_ResizeEW())
        local ppq0, ppq_per_step = get_take_timing(tk)
        local st = snap_step(math.max(0, (mx - gx + scroll_x) / step_px), mod_alt)
        local new_ls = reaper.MIDI_GetProjTimeFromPPQPos(tk, ppq0 + st * ppq_per_step)
        if new_ls < drag.le - 0.05 then reaper.GetSet_LoopTimeRange(true, true, new_ls, drag.le, false) end
      elseif drag.kind == "loop-right" and tk then
        ImGui.ImGui_SetMouseCursor(ctx, ImGui.ImGui_MouseCursor_ResizeEW())
        local ppq0, ppq_per_step = get_take_timing(tk)
        local st = snap_step(math.max(0, (mx - gx + scroll_x) / step_px), mod_alt)
        local new_le = reaper.MIDI_GetProjTimeFromPPQPos(tk, ppq0 + st * ppq_per_step)
        if new_le > drag.ls + 0.05 then reaper.GetSet_LoopTimeRange(true, true, drag.ls, new_le, false) end
      elseif drag.kind == "loop-move" and tk then
        ImGui.ImGui_SetMouseCursor(ctx, ImGui.ImGui_MouseCursor_Hand())
        local ppq0, ppq_per_step = get_take_timing(tk)
        local st0 = (reaper.MIDI_GetPPQPosFromProjTime(tk, drag.ls) - ppq0) / ppq_per_step
        local new_st0 = snap_step(math.max(0, st0 + (mx - drag.sx) / step_px), mod_alt)
        local new_ls = reaper.MIDI_GetProjTimeFromPPQPos(tk, ppq0 + new_st0 * ppq_per_step)
        local len_t = drag.le - drag.ls
        reaper.GetSet_LoopTimeRange(true, true, new_ls, new_ls + len_t, false)
      elseif drag.kind == "loop-draw" and tk then
        local ppq0, ppq_per_step = get_take_timing(tk)
        local st = snap_step(math.max(0, (mx - gx + scroll_x) / step_px), mod_alt)
        local t1 = reaper.MIDI_GetProjTimeFromPPQPos(tk, ppq0 + st * ppq_per_step)
        local ls, le = math.min(drag.anchor_t, t1), math.max(drag.anchor_t, t1)
        if le - ls >= 0.05 then reaper.GetSet_LoopTimeRange(true, true, ls, le, false) end
      elseif drag.kind == "ruler-pan" then
        ImGui.ImGui_SetMouseCursor(ctx, ImGui.ImGui_MouseCursor_Hand())
        scroll_x = math.max(0, drag.osx - (mx - drag.sx))
      elseif drag.kind == "ruler-scrub" then
        if math.abs(mx - drag.last_x) >= 4 then
          drag.last_x = mx
          local st = math.max(0, (mx - gx + scroll_x) / step_px)
          if tk then
            local ppq0, ppq_per_step = get_take_timing(tk)
            reaper.SetEditCurPos(reaper.MIDI_GetProjTimeFromPPQPos(tk, ppq0 + st * ppq_per_step), false, true)
          end
        end
      elseif drag.kind == "ruler-zoom" then
        step_px = clamp(drag.opx * (1.012 ^ (my - drag.sy)), 0.35, 360)
        scroll_x = math.max(0, drag.anchor * step_px - drag.coff)
      elseif drag.kind == "hand-pan" then
        ImGui.ImGui_SetMouseCursor(ctx, ImGui.ImGui_MouseCursor_Hand())
        scroll_x = math.max(0, drag.osx - (mx - drag.sx))
        scroll_y = clamp(drag.osy - (my - drag.sy), 0, max_sy)
      elseif drag.kind == "pitch-pt" then
        local pt = drag.note.pitchCurve[drag.idx]
        if pt then
          local new_t = pt.t
          if drag.idx > 1 and drag.idx < #drag.note.pitchCurve then
            local raw_st = math.max(0, (mx - gx + scroll_x) / step_px)
            local sn_st = mod_shift and raw_st or math.floor(raw_st / 0.125 + 0.5) * 0.125
            local lo = drag.note.pitchCurve[drag.idx - 1].t + 0.002
            local hi = drag.note.pitchCurve[drag.idx + 1].t - 0.002
            new_t = clamp((sn_st - drag.note.start) / math.max(0.01, drag.note.duration), lo, hi)
          end
          local mf = y_to_midi_float(vr, my - gy + scroll_y)
          local new_v = clamp((mf - drag.note.midi) / math.max(1, pitch_range), -1, 1)
          local dv = new_v - drag.ov
          local dt = new_t - drag.ot
          if drag.group and #drag.group > 0 then
            for _, gi in ipairs(drag.group) do
              local gpt = gi.note.pitchCurve[gi.idx]
              if gpt then
                gpt.v = clamp(gi.ov + dv, -1, 1)
                if gi.idx > 1 and gi.idx < #gi.note.pitchCurve then
                  local glo = gi.note.pitchCurve[gi.idx - 1].t + 0.002
                  local ghi = gi.note.pitchCurve[gi.idx + 1].t - 0.002
                  gpt.t = clamp(gi.ot + dt, glo, ghi)
                end
              end
            end
          else
            pt.t = new_t
            pt.v = new_v
          end
          dirty = true
        end
      elseif drag.kind == "pitch-bend" then
        local a = drag.note.pitchCurve[drag.idx]
        local b = drag.note.pitchCurve[drag.idx + 1]
        if a and b then
          local raw_st = math.max(0, (mx - gx + scroll_x) / step_px)
          local sn_st = mod_shift and raw_st or math.floor(raw_st / 0.125 + 0.5) * 0.125
          local tc = (sn_st - drag.note.start) / math.max(0.05, drag.note.duration)
          a.um = clamp((tc - a.t) / math.max(0.01, b.t - a.t), 0.08, 0.92)
          local mf = y_to_midi_float(vr, my - gy + scroll_y)
          local p_val = clamp((mf - drag.note.midi) / math.max(1, pitch_range), -1, 1)
          a.curve = clamp(2 * (p_val - (a.v + b.v) * 0.5), -2.5, 2.5)
          dirty = true
        end
      elseif drag.kind == "move" then
        local dx = ((mx - drag.sx) + (scroll_x - (drag.osx or scroll_x))) / step_px
        local clamped_dx = math.max(dx, -(drag.min_os or 0))
        if not extend_clip then
          local max_dx = 999999
          for _, it in ipairs(drag.items) do
            max_dx = math.min(max_dx, math.max(0, clip_len_steps - it.note.duration) - it.os)
          end
          clamped_dx = math.min(clamped_dx, max_dx)
        end
        local dy_rows = math.floor(((my - drag.sy) + (scroll_y - (drag.osy or scroll_y))) / row_h + 0.5)
        local max_end = clip_len_steps
        for _, it in ipairs(drag.items) do
          local new_st = math.max(0, snap_step(it.os + clamped_dx, mod_alt))
          if not extend_clip then
            new_st = math.min(new_st, math.max(0, clip_len_steps - it.note.duration))
          end
          it.note.start = new_st
          it.note.midi = vr[clamp(midi_to_row(vr, it.om) + dy_rows + 1, 1, #vr)]
          if new_st + it.note.duration > max_end then max_end = new_st + it.note.duration end
        end
        if extend_clip and max_end > clip_len_steps then ensure_clip_len(tk, max_end) end
        dirty = true
      elseif drag.kind == "resize-right" then
        ImGui.ImGui_SetMouseCursor(ctx, ImGui.ImGui_MouseCursor_ResizeEW())
        local dx = ((mx - drag.sx) + (scroll_x - (drag.osx or scroll_x))) / step_px
        local raw_d = math.max(0.125, drag.odur + dx)
        local new_d = snap_step(raw_d, mod_alt)
        local delta = new_d - drag.odur
        local max_end = clip_len_steps
        for _, it in ipairs(drag.items) do
          local nd = math.max(0.125, it.odur + delta)
          if not extend_clip then
            nd = math.min(nd, math.max(0.125, clip_len_steps - it.note.start))
          end
          it.note.duration = nd
          if it.note.start + it.note.duration > max_end then max_end = it.note.start + it.note.duration end
        end
        if extend_clip and max_end > clip_len_steps then ensure_clip_len(tk, max_end) end
        last_dur = drag.note.duration
        reaper.SetExtState("MPE_PIANO_ROLL", "last_dur", tostring(last_dur), true)
        dirty = true
      elseif drag.kind == "stretch-right" then
        ImGui.ImGui_SetMouseCursor(ctx, ImGui.ImGui_MouseCursor_ResizeEW())
        local dx = ((mx - drag.sx) + (scroll_x - (drag.osx or scroll_x))) / step_px
        local ratio = clamp((drag.orig_span + dx) / drag.orig_span, 0.15, 6.0)
        if not extend_clip then
          local max_ratio = (clip_len_steps - drag.min_st) / drag.orig_span
          ratio = math.min(ratio, math.max(0.15, max_ratio))
        end
        local max_end = clip_len_steps
        for _, it in ipairs(drag.items) do
          local rel_st = (it.os - drag.min_st) * ratio
          it.note.start = math.max(0, drag.min_st + rel_st)
          it.note.duration = math.max(0.125, it.odur * ratio)
          if it.note.start + it.note.duration > max_end then max_end = it.note.start + it.note.duration end
        end
        if extend_clip and max_end > clip_len_steps then ensure_clip_len(tk, max_end) end
        dirty = true
      elseif drag.kind == "resize-left" then
        ImGui.ImGui_SetMouseCursor(ctx, ImGui.ImGui_MouseCursor_ResizeEW())
        local dx = ((mx - drag.sx) + (scroll_x - (drag.osx or scroll_x))) / step_px
        local end_st = drag.os + drag.odur
        local new_st = clamp(snap_step(drag.os + dx, mod_alt), 0, end_st - 0.125)
        local delta = new_st - drag.os
        for _, it in ipairs(drag.items) do
          local i_end = it.os + it.odur
          local ns = clamp(it.os + delta, 0, i_end - 0.125)
          it.note.start = ns
          it.note.duration = i_end - ns
        end
        last_dur = drag.note.duration
        reaper.SetExtState("MPE_PIANO_ROLL", "last_dur", tostring(last_dur), true)
        dirty = true
      elseif drag.kind == "fade-in" then
        ImGui.ImGui_SetMouseCursor(ctx, ImGui.ImGui_MouseCursor_ResizeEW())
        local st_cur = math.max(0, (mx - (drag.lx + key_w) + scroll_x) / step_px)
        local val = clamp((st_cur - drag.note.start) / math.max(0.05, drag.note.duration), 0, 1.0)
        for _, n in ipairs(drag.items) do n.fadeIn = clamp(val, 0, 1.0 - (n.fadeOut or 0)) end
        dirty = true
      elseif drag.kind == "fade-out" then
        ImGui.ImGui_SetMouseCursor(ctx, ImGui.ImGui_MouseCursor_ResizeEW())
        local st_cur = math.max(0, (mx - (drag.lx + key_w) + scroll_x) / step_px)
        local val = clamp((drag.note.start + drag.note.duration - st_cur) / math.max(0.05, drag.note.duration), 0, 1.0)
        for _, n in ipairs(drag.items) do n.fadeOut = clamp(val, 0, 1.0 - (n.fadeIn or 0)) end
        dirty = true
      end
      if not ImGui.ImGui_IsMouseDown(ctx, 0) and not ImGui.ImGui_IsMouseDown(ctx, 1) and not ImGui.ImGui_IsMouseDown(ctx, 2) then
        if drag.kind == "piano-key" then
          stop_audition()
        elseif drag.kind == "ruler-pan" and math.abs(mx - drag.sx) < 4 and math.abs(my - drag.sy) < 4 then
          local st = math.max(0, (mx - gx + scroll_x) / step_px)
          if tk then
            local ppq0, ppq_per_step = get_take_timing(tk)
            local ptime = reaper.MIDI_GetProjTimeFromPPQPos(tk, ppq0 + st * ppq_per_step)
            reaper.SetEditCurPos(ptime, true, (reaper.GetPlayState() & 1) == 1)
          end
        elseif drag.kind == "ruler-scrub" then
          if (reaper.GetPlayState() & 1) == 1 then reaper.OnStopButton() end
        end
        if dirty then mark_dirty(tk) end
        drag = nil
      end
    end

    -- ADAPTIVE SPLITTER ABOVE BOTTOM LANE
    ImGui.ImGui_InvisibleButton(ctx, "##lane_split", roll_w, split_h)
    local spx, spy = ImGui.ImGui_GetItemRectMin(ctx)
    local sp_hov = ImGui.ImGui_IsItemHovered(ctx)
    ImGui.ImGui_DrawList_AddRectFilled(dl, spx, spy + 2, spx + roll_w, spy + split_h - 2, sp_hov and th.accent or th.sb_thumb, 2)
    if sp_hov then
      ImGui.ImGui_SetMouseCursor(ctx, ImGui.ImGui_MouseCursor_ResizeNS())
      if ImGui.ImGui_IsMouseClicked(ctx, 0) then
        drag = {kind = "lane-resize", sy = my, olh = lane_h}
      end
    end

    -- 4) BOTTOM LANE TOOLBAR
    for _, lm in ipairs({{"velocity", "Velocity"}, {"pitch", "Pitch"}, {"slide", "Slide"}, {"pressure", "Pressure"}, {"lfo", "LFO"}}) do
      if ImGui.ImGui_Button(ctx, lane_mode == lm[1] and ("[" .. lm[2] .. "]") or lm[2]) then
        lane_mode = lm[1]
      end
      ImGui.ImGui_SameLine(ctx)
    end
    if fades_enabled then
      if ImGui.ImGui_Button(ctx, fade_target == "pressure" and "Fade: Pressure" or "Fade: CC11") then
        fade_target = (fade_target == "pressure") and "cc11" or "pressure"
        mark_dirty(tk)
      end
      ImGui.ImGui_SameLine(ctx)
    end
    for i, item in ipairs(fx_envs) do
      local act = (lane_mode == "fx" and active_fx_idx == i)
      if ImGui.ImGui_Button(ctx, (act and ("[" .. item.name .. "]") or item.name) .. "##fx_" .. i) then
        lane_mode = "fx"; active_fx_idx = i
      end
      ImGui.ImGui_SameLine(ctx)
    end
    if ImGui.ImGui_Button(ctx, "+ Last Touched") then grab_last_touched_fx() end
    ImGui.ImGui_SameLine(ctx)
    if ImGui.ImGui_Button(ctx, "VST") then
      local tr = active_track_ptr or reaper.GetSelectedTrack(0, 0)
      if tr and reaper.TrackFX_GetCount(tr) > 0 then
        local fx_idx = reaper.TrackFX_GetInstrument(tr)
        if fx_idx < 0 then fx_idx = 0 end
        local is_open = reaper.TrackFX_GetOpen(tr, fx_idx)
        reaper.TrackFX_Show(tr, fx_idx, is_open and 2 or 3)
      else
        status_msg = "No FX on track"
      end
    end

    ImGui.ImGui_SameLine(ctx, math.max(10, roll_w - 38))
    local cur_fx = fx_envs[active_fx_idx]
    local fx_env = cur_fx and cur_fx.env or nil
    ImGui.ImGui_PushStyleColor(ctx, ImGui.ImGui_Col_Button(),        fx_group_move and 0x3A8E6BFF or 0xC83C3CFF)
    ImGui.ImGui_PushStyleColor(ctx, ImGui.ImGui_Col_ButtonHovered(), fx_group_move and 0x4DA882FF or 0xE04848FF)
    ImGui.ImGui_PushStyleColor(ctx, ImGui.ImGui_Col_ButtonActive(),  fx_group_move and 0x2E7557FF or 0xA82828FF)
    ImGui.ImGui_PushStyleColor(ctx, ImGui.ImGui_Col_Text(),          0xFFFFFFFF)
    if ImGui.ImGui_Button(ctx, fx_group_move and "Grp" or "Grp##off", 34) then
      fx_group_move = not fx_group_move
      fx_drag = nil
    end
    ImGui.ImGui_PopStyleColor(ctx, 4)

    -- BOTTOM LANE CONTENT
    if lane_mode == "lfo" then
      local sel_n = get_selected_note()
      if not sel_n then
        ImGui.ImGui_Text(ctx, "Select a note to enable/edit LFO")
      elseif not sel_n.lfoSegments or #sel_n.lfoSegments == 0 then
        ImGui.ImGui_Text(ctx, "Selected note: " .. midi_name(sel_n.midi))
        ImGui.ImGui_SameLine(ctx, 0, 12)
        if ImGui.ImGui_Button(ctx, "LFO: OFF (Click to Enable)") then
          local lid = "lfo_" .. tostring(next_id); next_id = next_id + 1
          sel_n.lfoSegments = {{
            id = lid, startT = 0.25, endT = 0.90, shape = "sine",
            cycles = 8.0, depth = 0.75, depthTilt = 0.5, pitchTilt = 0.0, flip = false
          }}
          mark_dirty(tk)
        end
      else
        local s = sel_n.lfoSegments[#sel_n.lfoSegments]
        local pw = 220
        local ph = math.max(48, lane_h - 10)
        ImGui.ImGui_InvisibleButton(ctx, "##lfo_prev", pw, ph)
        local px, py = ImGui.ImGui_GetItemRectMin(ctx)
        ImGui.ImGui_DrawList_AddRectFilled(dl, px, py, px + pw, py + ph, th.popup_bg, 6)
        ImGui.ImGui_DrawList_AddRect(dl, px, py, px + pw, py + ph, th.sb_thumb, 6)
        ImGui.ImGui_DrawList_AddLine(dl, px, py + ph * 0.5, px + pw, py + ph * 0.5, th.sb_bg, 1)
        local prevx, prevy = nil, nil
        for i = 0, 80 do
          local u = i / 80
          local t = s.startT + u * (s.endT - s.startT)
          local norm = clamp(eval_lfo_seg(s, t) / math.max(1, s.depth * 1.4), -1, 1)
          local wx, wy = px + u * pw, py + ph * 0.5 - norm * (ph * 0.42)
          if prevx then ImGui.ImGui_DrawList_AddLine(dl, prevx, prevy, wx, wy, 0x10B981FF, 2.2) end
          prevx, prevy = wx, wy
        end

        ImGui.ImGui_SameLine(ctx, 0, 10)
        ImGui.ImGui_BeginGroup(ctx)
        ImGui.ImGui_PushStyleColor(ctx, ImGui.ImGui_Col_Button(), 0x3A8E6BFF)
        ImGui.ImGui_PushStyleColor(ctx, ImGui.ImGui_Col_Text(), 0xFFFFFFFF)
        if ImGui.ImGui_Button(ctx, "LFO: ON") then
          sel_n.lfoSegments = {}
          mark_dirty(tk)
        end
        ImGui.ImGui_PopStyleColor(ctx, 2)
        ImGui.ImGui_SameLine(ctx)
        for _, sh in ipairs({{"sine", "Sine"}, {"triangle", "Tri"}, {"saw", "Saw"}, {"square", "Sq"}, {"ramp", "Ramp"}}) do
          if ImGui.ImGui_Button(ctx, s.shape == sh[1] and ("[" .. sh[2] .. "]") or sh[2]) then s.shape = sh[1]; mark_dirty(tk) end
          ImGui.ImGui_SameLine(ctx)
        end
        if ImGui.ImGui_Button(ctx, s.flip and "[Flip]" or "Flip") then s.flip = not s.flip; mark_dirty(tk) end
        ImGui.ImGui_SameLine(ctx, 0, 10)
        if ImGui.ImGui_Button(ctx, "Bake") then
          local cnt = math.max(12, math.floor(s.cycles * 4 + 0.5))
          local baked = {}
          for i = 0, cnt do
            local t = s.startT + (i / cnt) * (s.endT - s.startT)
            local v = clamp(sample_curve(sel_n.pitchCurve, t) + eval_lfo_seg(s, t) / math.max(1, pitch_range), -1, 1)
            baked[#baked + 1] = {t = t, v = v, curve = 0, um = 0.5}
          end
          local out = {}
          for _, p in ipairs(sel_n.pitchCurve) do
            if p.t < s.startT - 0.005 or p.t > s.endT + 0.005 then out[#out + 1] = p end
          end
          for _, p in ipairs(baked) do out[#out + 1] = p end
          table.sort(out, function(a, b) return a.t < b.t end)
          sel_n.pitchCurve = out
          sel_n.lfoSegments = {}
          mark_dirty(tk)
        end
        ImGui.ImGui_SameLine(ctx)
        if ImGui.ImGui_Button(ctx, "Remove LFO") then
          sel_n.lfoSegments = {}
          mark_dirty(tk)
        end

        ImGui.ImGui_SetNextItemWidth(ctx, 130)
        local ch1, v1 = ImGui.ImGui_SliderDouble(ctx, "Cycles", s.cycles, 1.0, 24.0, "%.1f")
        if ch1 then s.cycles = v1; dirty = true end
        ImGui.ImGui_SameLine(ctx, 0, 10)
        ImGui.ImGui_SetNextItemWidth(ctx, 130)
        local ch2, v2 = ImGui.ImGui_SliderDouble(ctx, "Depth", s.depth, 0.1, 4.0, "%.2f")
        if ch2 then s.depth = v2; dirty = true end
        ImGui.ImGui_SameLine(ctx, 0, 10)
        ImGui.ImGui_SetNextItemWidth(ctx, 130)
        local ch3, v3 = ImGui.ImGui_SliderDouble(ctx, "Swell", s.depthTilt, -1.0, 1.0, "%.2f")
        if ch3 then s.depthTilt = v3; dirty = true end

        ImGui.ImGui_SetNextItemWidth(ctx, 130)
        local ch4, v4 = ImGui.ImGui_SliderDouble(ctx, "Tilt", s.pitchTilt, -1.0, 1.0, "%.2f")
        if ch4 then s.pitchTilt = v4; dirty = true end
        ImGui.ImGui_SameLine(ctx, 0, 10)
        ImGui.ImGui_SetNextItemWidth(ctx, 130)
        local ch5, v5 = ImGui.ImGui_SliderDouble(ctx, "From", s.startT, 0.0, 0.95, "%.2f")
        if ch5 then s.startT = math.min(v5, s.endT - 0.04); dirty = true end
        ImGui.ImGui_SameLine(ctx, 0, 10)
        ImGui.ImGui_SetNextItemWidth(ctx, 130)
        local ch6, v6 = ImGui.ImGui_SliderDouble(ctx, "To", s.endT, 0.05, 1.0, "%.2f")
        if ch6 then s.endT = math.max(v6, s.startT + 0.04); dirty = true end
        ImGui.ImGui_EndGroup(ctx)
        if not ImGui.ImGui_IsMouseDown(ctx, 0) and dirty then mark_dirty(tk) end
      end
    else
      ImGui.ImGui_InvisibleButton(ctx, "##lane_canvas", roll_w, lane_h,
        ImGui.ImGui_ButtonFlags_MouseButtonLeft() | ImGui.ImGui_ButtonFlags_MouseButtonRight())
      local lx, ly = ImGui.ImGui_GetItemRectMin(ctx)
      local lhov = ImGui.ImGui_IsItemHovered(ctx)
      if lhov then
        local wv, wh = ImGui.ImGui_GetMouseWheel(ctx)
        if wv ~= 0 and mod_ctrl then
          local anchor = (mx - (lx + key_w) + scroll_x) / step_px
          step_px = clamp(step_px * (wv > 0 and 1.35 or 0.74), 0.35, 360)
          scroll_x = math.max(0, anchor * step_px - (mx - (lx + key_w)))
        elseif wh ~= 0 then
          scroll_x = math.max(0, scroll_x - wh * 64)
        end
      end
      ImGui.ImGui_DrawList_PushClipRect(dl, lx, ly, lx + roll_w, ly + lane_h, true)
      ImGui.ImGui_DrawList_AddRectFilled(dl, lx, ly, lx + roll_w, ly + lane_h, th.win_bg)

      if lane_mode == "velocity" then
        local vel_y = ly + lane_ruler_h
        local vel_h = math.max(24, lane_h - lane_ruler_h)

        draw_lane_grid(dl, lx, vel_y, key_w, roll_w, vel_h, th, true)

        ImGui.ImGui_DrawList_AddRectFilled(dl, lx, ly, lx + key_w - 1, vel_y, th.ruler_l)
        ImGui.ImGui_DrawList_AddText(dl, lx + 6, ly + math.max(2, (lane_ruler_h - 13) * 0.5), th.ruler_txt, "BAR")
        ImGui.ImGui_DrawList_AddRectFilled(dl, lx + key_w, ly, lx + roll_w, vel_y, th.ruler_r)
        ImGui.ImGui_DrawList_AddLine(dl, lx + key_w, vel_y - 1, lx + roll_w, vel_y - 1, th.ruler_ln, 1)
        local r_mul_v = step_px >= 12 and 4 or (step_px >= 3 and 16 or (step_px >= 1.2 and 64 or 128))
        local first_rs_v = math.floor(scroll_x / step_px / r_mul_v) * r_mul_v
        local last_rs_v = math.ceil((scroll_x + roll_w - key_w) / step_px)
        for st = first_rs_v, last_rs_v, r_mul_v do
          if st >= 0 then
            local vx = lx + key_w + st * step_px - scroll_x
            if vx >= lx + key_w - 2 and vx <= lx + roll_w then
              local proj_st = item_start_step + st
              local is_bar = (proj_st % 16) == 0
              ImGui.ImGui_DrawList_AddLine(dl, vx, ly, vx, vel_y, th.ruler_ln, is_bar and 1.5 or 1)
              local bar_num = math.floor(proj_st / 16) + 1
              local beat_num = math.floor((proj_st % 16) / 4) + 1
              local lbl = is_bar and tostring(bar_num) or (tostring(bar_num) .. "." .. tostring(beat_num))
              ImGui.ImGui_DrawList_AddText(dl, vx + 3, ly + math.max(2, (lane_ruler_h - 13) * 0.5), th.ruler_txt, lbl)
            end
          end
        end

        ImGui.ImGui_DrawList_AddRectFilled(dl, lx, vel_y, lx + key_w - 1, ly + lane_h, th.key_w)
        for v = 0, 120, 10 do
          local vy = vel_y + (1 - v / 127) * (vel_h - 6) + 3
          ImGui.ImGui_DrawList_AddLine(dl, lx + key_w - 6, vy, lx + key_w - 1, vy, th.grid_ln_v, 1)
          if v % 20 == 0 then
            ImGui.ImGui_DrawList_AddText(dl, lx + 8, clamp(vy - 6, vel_y, ly + lane_h - 13), th.text, tostring(v))
          end
        end

        for _, n in ipairs(notes) do
          local bx = lx + key_w + n.start * step_px - scroll_x
          local bh = (n.velocity or 0.8) * (vel_h - 6)
          local by = ly + lane_h - bh
          if bx + 12 >= lx + key_w and bx <= lx + roll_w then
            ImGui.ImGui_DrawList_AddRectFilled(dl, bx, by, bx + 10, ly + lane_h, is_sel(n.id) and th.accent or th.note_rim, 2)
            local vnum = tostring(clamp(math.floor((n.velocity or 0.8) * 127 + 0.5), 1, 127))
            local ty = math.max(vel_y + 1, by - 12)
            ImGui.ImGui_DrawList_AddText(dl, bx - 1, ty, th.text, vnum)
          end
        end

        if vel_marquee then
          ImGui.ImGui_DrawList_AddRectFilled(dl, math.min(vel_marquee.x1, vel_marquee.x2), math.min(vel_marquee.y1, vel_marquee.y2), math.max(vel_marquee.x1, vel_marquee.x2), math.max(vel_marquee.y1, vel_marquee.y2), 0x7E6BB826)
          ImGui.ImGui_DrawList_AddRect(dl, math.min(vel_marquee.x1, vel_marquee.x2), math.min(vel_marquee.y1, vel_marquee.y2), math.max(vel_marquee.x1, vel_marquee.x2), math.max(vel_marquee.y1, vel_marquee.y2), th.accent, 0, 0, 1)
          vel_marquee.x2, vel_marquee.y2 = mx, my
          local minx, maxx = math.min(vel_marquee.x1, vel_marquee.x2), math.max(vel_marquee.x1, vel_marquee.x2)
          local miny, maxy = math.min(vel_marquee.y1, vel_marquee.y2), math.max(vel_marquee.y1, vel_marquee.y2)
          selected_ids = {}
          for _, n in ipairs(notes) do
            local bx = lx + key_w + n.start * step_px - scroll_x
            local bh = (n.velocity or 0.8) * (vel_h - 6)
            local by = ly + lane_h - bh
            if bx + 10 >= minx and bx <= maxx and ly + lane_h >= miny and by <= maxy then
              selected_ids[#selected_ids + 1] = n.id
            end
          end
          if not ImGui.ImGui_IsMouseDown(ctx, 1) then vel_marquee = nil end
        end

        if lhov and my < vel_y and mod_shift then
          ImGui.ImGui_SetMouseCursor(ctx, ImGui.ImGui_MouseCursor_ResizeNS())
          if ImGui.ImGui_IsMouseClicked(ctx, 0) then
            drag = {kind = "lane-ruler-resize", sy = my, oh = lane_ruler_h}
          end
        elseif lhov and mx >= lx + key_w and my < vel_y then
          ImGui.ImGui_SetMouseCursor(ctx, ImGui.ImGui_MouseCursor_Hand())
          if ImGui.ImGui_IsMouseClicked(ctx, 0) then
            if mod_ctrl then
              drag = {kind = "ruler-zoom", sx = mx, sy = my, opx = step_px, anchor = (mx - (lx + key_w) + scroll_x) / step_px, coff = mx - (lx + key_w)}
            else
              drag = {kind = "ruler-pan", sx = mx, sy = my, osx = scroll_x}
            end
          end
        elseif lhov and mx >= lx + key_w and my >= vel_y and ImGui.ImGui_IsMouseClicked(ctx, 1) then
          vel_marquee = {x1 = mx, y1 = my, x2 = mx, y2 = my}
        elseif lhov and ImGui.ImGui_IsMouseClicked(ctx, 0) and mx >= lx + key_w and my >= vel_y and #selected_ids > 0 then
          local st = (mx - (lx + key_w) + scroll_x) / step_px
          local hit_sel = false
          for _, n in ipairs(notes) do
            if is_sel(n.id) and math.abs(n.start - st) <= 0.4 then hit_sel = true; break end
          end
          if hit_sel or #selected_ids > 1 then
            local items = {}
            for _, n in ipairs(notes) do if is_sel(n.id) then items[#items + 1] = {note = n, ov = n.velocity or 0.8} end end
            drag = {kind = "vel-group", sy = my, vh = vel_h, items = items}
          end
        elseif lhov and ImGui.ImGui_IsMouseDown(ctx, 0) and mx >= lx + key_w and my >= vel_y and not drag then
          local st = (mx - (lx + key_w) + scroll_x) / step_px
          local v = clamp(1 - (my - vel_y) / vel_h, 0.05, 1.0)
          for _, n in ipairs(notes) do
            if math.abs(n.start - st) <= 0.4 then
              n.velocity = v; last_vel = v; dirty = true
              reaper.SetExtState("MPE_PIANO_ROLL", "last_vel", tostring(last_vel), true)
            end
          end
        end
        if drag and drag.kind == "vel-group" then
          local dv = (drag.sy - my) / math.max(24, drag.vh)
          for _, it in ipairs(drag.items) do
            it.note.velocity = clamp(it.ov + dv, 0.05, 1.0)
            last_vel = it.note.velocity
          end
          dirty = true
          if not ImGui.ImGui_IsMouseDown(ctx, 0) then
            reaper.SetExtState("MPE_PIANO_ROLL", "last_vel", tostring(last_vel), true)
            mark_dirty(tk)
            drag = nil
          end
        elseif lhov and not ImGui.ImGui_IsMouseDown(ctx, 0) and dirty then
          mark_dirty(tk)
        end

      elseif lane_mode == "pressure" or lane_mode == "slide" or lane_mode == "pitch" then
        local c_key = (lane_mode == "pressure" and "pressureCurve") or (lane_mode == "slide" and "slideCurve") or "modCurve"
        local def_v = (lane_mode == "pressure") and 0.75 or ((lane_mode == "slide") and 0.5 or 0.0)
        draw_lane_grid(dl, lx, ly, key_w, roll_w, lane_h, th, true)
        ImGui.ImGui_DrawList_AddRectFilled(dl, lx, ly, lx + key_w - 1, ly + lane_h, th.key_w)
        for p = 0, 100, 25 do
          local py = ly + (1 - p / 100) * (lane_h - 6) + 3
          ImGui.ImGui_DrawList_AddText(dl, lx + 8, clamp(py - 6, ly, ly + lane_h - 13), th.text, p .. "%")
        end

        for _, n in ipairs(notes) do
          if not n[c_key] then n[c_key] = {{t = 0, v = def_v}, {t = 1, v = def_v}} end
          local curve = n[c_key]
          local sel = is_sel(n.id)
          local col = sel and th.accent or th.note_rim
          for i = 1, #curve - 1 do
            local a, b = curve[i], curve[i + 1]
            local x1 = lx + key_w + (n.start + a.t * n.duration) * step_px - scroll_x
            local y1 = ly + (1 - clamp(a.v, 0, 1)) * (lane_h - 6) + 3
            local x2 = lx + key_w + (n.start + b.t * n.duration) * step_px - scroll_x
            local y2 = ly + (1 - clamp(b.v, 0, 1)) * (lane_h - 6) + 3
            ImGui.ImGui_DrawList_AddLine(dl, x1, y1, x2, y2, col, sel and 2.4 or 1.6)
          end
          for idx, pt in ipairs(curve) do
            local px = lx + key_w + (n.start + pt.t * n.duration) * step_px - scroll_x
            local py = ly + (1 - clamp(pt.v, 0, 1)) * (lane_h - 6) + 3
            if px >= lx + key_w and px <= lx + roll_w then
              ImGui.ImGui_DrawList_AddCircleFilled(dl, px, py, sel and 4.5 or 3.5, sel and 0xFCD34DFF or col)
            end
          end
        end

        if lhov and mx >= lx + key_w and ImGui.ImGui_IsMouseClicked(ctx, 0) then
          local dbl = ImGui.ImGui_IsMouseDoubleClicked(ctx, 0)
          local hit_n, hit_i = nil, nil
          for _, n in ipairs(notes) do
            for idx, pt in ipairs(n[c_key]) do
              local px = lx + key_w + (n.start + pt.t * n.duration) * step_px - scroll_x
              local py = ly + (1 - clamp(pt.v, 0, 1)) * (lane_h - 6) + 3
              if math.abs(mx - px) <= 7 and math.abs(my - py) <= 7 then hit_n = n; hit_i = idx; break end
            end
            if hit_n then break end
          end
          if dbl and hit_n then
            if hit_i > 1 and hit_i < #hit_n[c_key] then table.remove(hit_n[c_key], hit_i)
            else hit_n[c_key][hit_i].v = def_v end
            mark_dirty(tk)
          elseif hit_n then
            drag = {kind = "mpe-pt", note = hit_n, c_key = c_key, idx = hit_i, ly = ly, lh = lane_h}
          else
            local st_c = math.max(0, (mx - (lx + key_w) + scroll_x) / step_px)
            local val = clamp(1 - (my - ly - 3) / (lane_h - 6), 0, 1)
            for _, n in ipairs(notes) do
              if st_c >= n.start and st_c <= n.start + n.duration then
                local tn = clamp((st_c - n.start) / math.max(0.01, n.duration), 0.002, 0.998)
                local np = {t = tn, v = val}
                table.insert(n[c_key], np)
                table.sort(n[c_key], function(a, b) return a.t < b.t end)
                local ni = 1
                for idx, pt in ipairs(n[c_key]) do if pt == np then ni = idx; break end end
                drag = {kind = "mpe-pt", note = n, c_key = c_key, idx = ni, ly = ly, lh = lane_h}
                break
              end
            end
          end
        end
        if drag and drag.kind == "mpe-pt" then
          local pt = drag.note[drag.c_key][drag.idx]
          if pt then
            pt.v = clamp(1 - (my - drag.ly - 3) / (drag.lh - 6), 0, 1)
            if drag.idx > 1 and drag.idx < #drag.note[drag.c_key] then
              local st_c = math.max(0, (mx - (lx + key_w) + scroll_x) / step_px)
              local lo = drag.note[drag.c_key][drag.idx - 1].t + 0.002
              local hi = drag.note[drag.c_key][drag.idx + 1].t - 0.002
              pt.t = clamp((st_c - drag.note.start) / math.max(0.01, drag.note.duration), lo, hi)
            end
            dirty = true
          end
          if not ImGui.ImGui_IsMouseDown(ctx, 0) then mark_dirty(tk); drag = nil end
        end

      elseif lane_mode == "fx" and fx_env and reaper.ValidatePtr2(0, fx_env, "TrackEnvelope*") and tk then
        local fx_sel_h = 10
        local loop_y = ly + lane_ruler_h
        local env_y = loop_y + fx_loop_h
        local env_h = math.max(24, lane_h - lane_ruler_h - fx_loop_h - fx_sel_h)
        local bot_y = env_y + env_h

        draw_lane_grid(dl, lx, env_y, key_w, roll_w, env_h, th, true)

        ImGui.ImGui_DrawList_AddRectFilled(dl, lx, ly, lx + key_w - 1, loop_y, th.ruler_l)
        ImGui.ImGui_DrawList_AddText(dl, lx + 6, ly + math.max(2, (lane_ruler_h - 13) * 0.5), th.ruler_txt, "BAR")
        ImGui.ImGui_DrawList_AddRectFilled(dl, lx + key_w, ly, lx + roll_w, loop_y, th.ruler_r)
        ImGui.ImGui_DrawList_AddLine(dl, lx + key_w, loop_y - 1, lx + roll_w, loop_y - 1, th.ruler_ln, 1)
        local r_mul_fx = step_px >= 12 and 4 or (step_px >= 3 and 16 or (step_px >= 1.2 and 64 or 128))
        local first_rs_fx = math.floor(scroll_x / step_px / r_mul_fx) * r_mul_fx
        local last_rs_fx = math.ceil((scroll_x + roll_w - key_w) / step_px)
        for st = first_rs_fx, last_rs_fx, r_mul_fx do
          if st >= 0 then
            local vx = lx + key_w + st * step_px - scroll_x
            if vx >= lx + key_w - 2 and vx <= lx + roll_w then
              local proj_st = item_start_step + st
              local is_bar = (proj_st % 16) == 0
              ImGui.ImGui_DrawList_AddLine(dl, vx, ly, vx, loop_y, th.ruler_ln, is_bar and 1.5 or 1)
              local bar_num = math.floor(proj_st / 16) + 1
              local beat_num = math.floor((proj_st % 16) / 4) + 1
              local lbl = is_bar and tostring(bar_num) or (tostring(bar_num) .. "." .. tostring(beat_num))
              ImGui.ImGui_DrawList_AddText(dl, vx + 3, ly + math.max(2, (lane_ruler_h - 13) * 0.5), th.ruler_txt, lbl)
            end
          end
        end

        ImGui.ImGui_DrawList_AddRectFilled(dl, lx, loop_y, lx + key_w - 1, env_y, th.loop_bg)
        ImGui.ImGui_DrawList_AddText(dl, lx + 6, loop_y + math.max(0, (fx_loop_h - 13) * 0.5), th.text, "LOOP")
        ImGui.ImGui_DrawList_AddRectFilled(dl, lx + key_w, loop_y, lx + roll_w, env_y, th.loop_bg)
        ImGui.ImGui_DrawList_AddLine(dl, lx + key_w, env_y - 1, lx + roll_w, env_y - 1, th.ruler_ln, 1)

        if fx_loop_s and fx_loop_e and fx_loop_e > fx_loop_s then
          local flx1 = lx + key_w + fx_loop_s * step_px - scroll_x
          local flx2 = lx + key_w + fx_loop_e * step_px - scroll_x
          local dx1, dx2 = math.max(lx + key_w, flx1), math.min(lx + roll_w, flx2)
          if dx2 > dx1 then
            ImGui.ImGui_DrawList_AddRectFilled(dl, dx1, loop_y + 2, dx2, env_y - 2, th.loop_fill, 2)
            ImGui.ImGui_DrawList_AddRect(dl, dx1, loop_y + 2, dx2, env_y - 2, th.loop_rim, 2, 0, 1.2)
            local mid_x = (dx1 + dx2) * 0.5
            local hw = math.min(18, math.max(6, (dx2 - dx1) * 0.25))
            ImGui.ImGui_DrawList_AddRectFilled(dl, mid_x - hw, loop_y + 3, mid_x + hw, env_y - 3, 0xE8C84BFF, 2)
          end
        end

        ImGui.ImGui_DrawList_AddRectFilled(dl, lx, bot_y, lx + key_w - 1, ly + lane_h, th.key_b)
        ImGui.ImGui_DrawList_AddRectFilled(dl, lx + key_w, bot_y, lx + roll_w, ly + lane_h, (th.win_bg & 0xFFFFFF00) | 0xDD)
        ImGui.ImGui_DrawList_AddLine(dl, lx + key_w, bot_y, lx + roll_w, bot_y, th.grid_ln_h, 1)
        if fx_sel_s and fx_sel_e and fx_sel_e > fx_sel_s then
          local sx1 = math.max(lx + key_w, lx + key_w + fx_sel_s * step_px - scroll_x)
          local sx2 = math.min(lx + roll_w, lx + key_w + fx_sel_e * step_px - scroll_x)
          if sx2 > sx1 then
            ImGui.ImGui_DrawList_AddRectFilled(dl, sx1, env_y, sx2, bot_y, 0xE11D481A)
            ImGui.ImGui_DrawList_AddLine(dl, sx1, bot_y + 5, sx2, bot_y + 5, 0xE11D48FF, 3.5)
          end
        end

        ImGui.ImGui_DrawList_AddRectFilled(dl, lx, env_y, lx + key_w - 1, bot_y, th.key_w)
        for p = 0, 100, 10 do
          local py = env_y + (1 - p / 100) * (env_h - 6) + 3
          ImGui.ImGui_DrawList_AddLine(dl, lx + key_w - 6, py, lx + key_w - 1, py, th.grid_ln_v, 1)
          if p % 20 == 0 then
            ImGui.ImGui_DrawList_AddText(dl, lx + 6, clamp(py - 6, env_y, bot_y - 13), th.text, p .. "%")
          end
        end

        local ecur_x = lx + key_w + fx_edit_step * step_px - scroll_x
        if ecur_x >= lx + key_w and ecur_x <= lx + roll_w then
          for dy = ly, ly + lane_h - 4, 7 do
            ImGui.ImGui_DrawList_AddLine(dl, ecur_x, dy, ecur_x, math.min(ly + lane_h, dy + 4), 0x6B7280EE, 2.0)
          end
          ImGui.ImGui_DrawList_AddTriangleFilled(dl, ecur_x - 5, ly, ecur_x + 5, ly, ecur_x, ly + 7, 0x6B7280FF)
        end

        local ppq0, ppq_per_step = get_take_timing(tk)
        local pts_cnt = reaper.CountEnvelopePoints(fx_env)
        local pts = {}
        local sel_count = 0
        for i = 0, pts_cnt - 1 do
          local ok, ptime, pval, pshape, ptens, psel = reaper.GetEnvelopePoint(fx_env, i)
          if ok then
            local pstep = (reaper.MIDI_GetPPQPosFromProjTime(tk, ptime) - ppq0) / ppq_per_step
            local px = lx + key_w + pstep * step_px - scroll_x
            local py = env_y + (1 - clamp(pval, 0, 1)) * (env_h - 6) + 3
            if psel then sel_count = sel_count + 1 end
            pts[#pts + 1] = {idx = i, time = ptime, step = pstep, val = clamp(pval, 0, 1), shape = pshape, tens = ptens, sel = psel, x = px, y = py}
          end
        end

        if #pts == 0 then
          local def_y = env_y + (env_h - 6) * 0.5 + 3
          ImGui.ImGui_DrawList_AddLine(dl, lx + key_w, def_y, lx + roll_w, def_y, th.note_rim, 2)
        else
          if pts[1].x > lx + key_w then
            ImGui.ImGui_DrawList_AddLine(dl, lx + key_w, pts[1].y, pts[1].x, pts[1].y, th.note_rim, 2)
          end
          for i = 1, #pts - 1 do
            local a, b = pts[i], pts[i + 1]
            if a.shape == 5 and math.abs(a.tens or 0) > 0.001 then
              local prevx, prevy = a.x, a.y
              for s = 1, 16 do
                local u = s / 16
                local sx = a.x + (b.x - a.x) * u
                local sv = eval_env_seg(a.val, b.val, a.shape, a.tens, u)
                local sy = env_y + (1 - sv) * (env_h - 6) + 3
                ImGui.ImGui_DrawList_AddLine(dl, prevx, prevy, sx, sy, th.note_rim, 2)
                prevx, prevy = sx, sy
              end
            else
              ImGui.ImGui_DrawList_AddLine(dl, a.x, a.y, b.x, b.y, th.note_rim, 2)
            end
          end
          if pts[#pts].x < lx + roll_w then
            ImGui.ImGui_DrawList_AddLine(dl, pts[#pts].x, pts[#pts].y, lx + roll_w, pts[#pts].y, th.note_rim, 2)
          end
          for _, p in ipairs(pts) do
            if p.x >= lx + key_w and p.x <= lx + roll_w then
              ImGui.ImGui_DrawList_AddCircleFilled(dl, p.x, p.y, p.sel and 5.0 or 3.8, p.sel and 0xFCD34DFF or th.accent)
              if p.sel then ImGui.ImGui_DrawList_AddCircle(dl, p.x, p.y, 5.5, 0xFFFFFFFF, 0, 1.2) end
              local pct_str = math.floor(p.val * 100 + 0.5) .. "%"
              local ty = (p.y - 14 >= env_y) and (p.y - 14) or (p.y + 4)
              ImGui.ImGui_DrawList_AddText(dl, p.x + 5, ty, th.text, pct_str)
            end
          end
        end

        local fx_del_x1, fx_del_y1, fx_del_x2, fx_del_y2 = nil, nil, nil, nil
        if sel_count > 0 then
          local lbl = sel_count > 1 and ("Del (" .. sel_count .. ")") or "Del"
          local bw = sel_count > 1 and 48 or 28
          local bh = 16
          fx_del_x1 = lx + key_w + (roll_w - key_w - bw) * 0.5
          fx_del_y1 = env_y + 3
          fx_del_x2 = fx_del_x1 + bw
          fx_del_y2 = fx_del_y1 + bh
          local hov = lhov and mx >= fx_del_x1 and mx <= fx_del_x2 and my >= fx_del_y1 and my <= fx_del_y2
          ImGui.ImGui_DrawList_AddRectFilled(dl, fx_del_x1, fx_del_y1, fx_del_x2, fx_del_y2, hov and 0xF43F5EFF or 0xE11D48FF, 3)
          ImGui.ImGui_DrawList_AddText(dl, fx_del_x1 + 4, fx_del_y1 + 1, 0xFFFFFFFF, lbl)
          if hov then ImGui.ImGui_SetMouseCursor(ctx, ImGui.ImGui_MouseCursor_Hand()) end
        end

        if fx_marquee then
          ImGui.ImGui_DrawList_AddRectFilled(dl, math.min(fx_marquee.x1, fx_marquee.x2), math.min(fx_marquee.y1, fx_marquee.y2), math.max(fx_marquee.x1, fx_marquee.x2), math.max(fx_marquee.y1, fx_marquee.y2), 0x7E6BB826)
          ImGui.ImGui_DrawList_AddRect(dl, math.min(fx_marquee.x1, fx_marquee.x2), math.min(fx_marquee.y1, fx_marquee.y2), math.max(fx_marquee.x1, fx_marquee.x2), math.max(fx_marquee.y1, fx_marquee.y2), th.accent, 0, 0, 1)
        end

        if lhov and my < loop_y and mod_shift then
          ImGui.ImGui_SetMouseCursor(ctx, ImGui.ImGui_MouseCursor_ResizeNS())
        elseif lhov and my >= loop_y and my < env_y and mod_shift then
          ImGui.ImGui_SetMouseCursor(ctx, ImGui.ImGui_MouseCursor_ResizeNS())
        elseif lhov and mx >= lx + key_w then
          if my < loop_y then
            ImGui.ImGui_SetMouseCursor(ctx, ImGui.ImGui_MouseCursor_Hand())
          elseif my < env_y then
            if fx_loop_s and fx_loop_e and fx_loop_e > fx_loop_s then
              local flx1 = lx + key_w + fx_loop_s * step_px - scroll_x
              local flx2 = lx + key_w + fx_loop_e * step_px - scroll_x
              if math.abs(mx - flx1) <= 8 or math.abs(mx - flx2) <= 8 then
                ImGui.ImGui_SetMouseCursor(ctx, ImGui.ImGui_MouseCursor_ResizeEW())
              else
                ImGui.ImGui_SetMouseCursor(ctx, ImGui.ImGui_MouseCursor_Hand())
              end
            else
              ImGui.ImGui_SetMouseCursor(ctx, ImGui.ImGui_MouseCursor_Hand())
            end
          elseif my >= bot_y then
            ImGui.ImGui_SetMouseCursor(ctx, ImGui.ImGui_MouseCursor_Hand())
          else
            for _, p in ipairs(pts) do
              if math.abs(mx - p.x) <= 7 and math.abs(my - p.y) <= 7 then
                ImGui.ImGui_SetMouseCursor(ctx, ImGui.ImGui_MouseCursor_Hand())
                break
              end
            end
          end
        end

        if lhov and my < loop_y and mod_shift and ImGui.ImGui_IsMouseClicked(ctx, 0) then
          drag = {kind = "lane-ruler-resize", sy = my, oh = lane_ruler_h}
        elseif lhov and my >= loop_y and my < env_y and mod_shift and ImGui.ImGui_IsMouseClicked(ctx, 0) then
          drag = {kind = "fx-loop-resize", sy = my, oh = fx_loop_h}
        elseif lhov and mx >= lx + key_w then
          if my < loop_y then
            if ImGui.ImGui_IsMouseClicked(ctx, 1) then
              ImGui.ImGui_OpenPopup(ctx, "fx_timeline_ctx")
            elseif ImGui.ImGui_IsMouseClicked(ctx, 0) then
              if mod_ctrl then
                drag = {kind = "ruler-zoom", sx = mx, sy = my, opx = step_px, anchor = (mx - (lx + key_w) + scroll_x) / step_px, coff = mx - (lx + key_w)}
              else
                fx_drag = {kind = "fx-ruler-pan", sx = mx, osx = scroll_x}
              end
            end
          elseif my < env_y then
            if ImGui.ImGui_IsMouseClicked(ctx, 1) then
              ImGui.ImGui_OpenPopup(ctx, "fx_loop_ctx")
            elseif ImGui.ImGui_IsMouseClicked(ctx, 0) then
              local st_click = snap_step(math.max(0, (mx - (lx + key_w) + scroll_x) / step_px), mod_alt)
              if fx_loop_s and fx_loop_e and fx_loop_e > fx_loop_s then
                local flx1 = lx + key_w + fx_loop_s * step_px - scroll_x
                local flx2 = lx + key_w + fx_loop_e * step_px - scroll_x
                if math.abs(mx - flx1) <= 8 then fx_drag = {kind = "fx-loop-left", ls = fx_loop_s, le = fx_loop_e}
                elseif math.abs(mx - flx2) <= 8 then fx_drag = {kind = "fx-loop-right", ls = fx_loop_s, le = fx_loop_e}
                elseif mx > flx1 + 8 and mx < flx2 - 8 then fx_drag = {kind = "fx-loop-move", sx = mx, ls = fx_loop_s, le = fx_loop_e}
                else fx_drag = {kind = "fx-loop-draw", anchor = st_click} end
              else
                fx_drag = {kind = "fx-loop-draw", anchor = st_click}
              end
            end
          elseif my >= bot_y then
            if ImGui.ImGui_IsMouseClicked(ctx, 1) then
              ImGui.ImGui_OpenPopup(ctx, "fx_red_ctx")
            elseif ImGui.ImGui_IsMouseClicked(ctx, 0) then
              local st_click = snap_step(math.max(0, (mx - (lx + key_w) + scroll_x) / step_px), mod_shift)
              fx_drag = {kind = "fx-red-draw", anchor = st_click, sx = mx, old_s = fx_sel_s, old_e = fx_sel_e}
            end
          elseif fx_del_x1 and ImGui.ImGui_IsMouseClicked(ctx, 0) and mx >= fx_del_x1 and mx <= fx_del_x2 and my >= fx_del_y1 and my <= fx_del_y2 then
            for i = #pts, 1, -1 do
              if pts[i].sel then
                reaper.DeleteEnvelopePointRange(fx_env, pts[i].time - 0.001, pts[i].time + 0.001)
              end
            end
            reaper.Envelope_SortPoints(fx_env)
          elseif ImGui.ImGui_IsMouseClicked(ctx, 1) then
            fx_marquee = {x1 = mx, y1 = my, x2 = mx, y2 = my}
          elseif ImGui.ImGui_IsMouseClicked(ctx, 0) then
            local dbl = ImGui.ImGui_IsMouseDoubleClicked(ctx, 0)
            local hit_pt = nil
            for _, p in ipairs(pts) do
              if math.abs(mx - p.x) <= 7 and math.abs(my - p.y) <= 7 then hit_pt = p; break end
            end

            if dbl and hit_pt then
              reaper.DeleteEnvelopePointRange(fx_env, hit_pt.time - 0.001, hit_pt.time + 0.001)
              reaper.Envelope_SortPoints(fx_env)
            elseif fx_group_move and mod_ctrl and mod_alt then
              local sel_pts = {}
              for _, p in ipairs(pts) do
                if p.sel then sel_pts[#sel_pts + 1] = {time = p.time, step = p.step, val = p.val, shape = p.shape, tens = p.tens} end
              end
              if #sel_pts > 0 then
                local st_click = snap_step(math.max(0, (mx - (lx + key_w) + scroll_x) / step_px), mod_shift and mod_ctrl)
                local v_click = clamp(1 - (my - env_y - 3) / (env_h - 6), 0, 1)
                fx_drag = {kind = "copy-move", step0 = st_click, v0 = v_click, items = sel_pts, last_ds = 0, last_dv = 0}
              end
            elseif hit_pt then
              if fx_group_move and hit_pt.sel and sel_count > 1 then
                local sel_pts = {}
                for _, p in ipairs(pts) do
                  if p.sel then sel_pts[#sel_pts + 1] = {idx = p.idx, step = p.step, val = p.val} end
                end
                fx_drag = {kind = "pts-move", step0 = hit_pt.step, v0 = hit_pt.val, items = sel_pts}
              else
                fx_drag = {kind = "pt", idx = hit_pt.idx}
              end
            elseif mod_ctrl and not mod_shift and not mod_alt then
              fx_drag = {kind = "freehand"}
            elseif mod_alt and not mod_ctrl then
              local st_click = snap_step(math.max(0, (mx - (lx + key_w) + scroll_x) / step_px), mod_shift)
              local t_click = reaper.MIDI_GetProjTimeFromPPQPos(tk, ppq0 + st_click * ppq_per_step)
              for i = 1, #pts - 1 do
                if t_click >= pts[i].time and t_click <= pts[i + 1].time then
                  fx_drag = {kind = "bend", idx = pts[i].idx, sy = my, otens = pts[i].tens or 0}
                  break
                end
              end
            else
              local st = snap_step(math.max(0, (mx - (lx + key_w) + scroll_x) / step_px), mod_shift and mod_ctrl)
              local val = clamp(1 - (my - env_y - 3) / (env_h - 6), 0, 1)
              local ptime = reaper.MIDI_GetProjTimeFromPPQPos(tk, ppq0 + st * ppq_per_step)
              reaper.InsertEnvelopePoint(fx_env, ptime, val, 0, 0, false, true)
              reaper.Envelope_SortPoints(fx_env)
              local ncnt = reaper.CountEnvelopePoints(fx_env)
              local new_idx = 0
              for i = 0, ncnt - 1 do
                local _, pt_t = reaper.GetEnvelopePoint(fx_env, i)
                if math.abs(pt_t - ptime) < 0.001 then new_idx = i; break end
              end
              fx_drag = {kind = "pt", idx = new_idx}
            end
          end
        end

        if ImGui.ImGui_BeginPopup(ctx, "fx_loop_ctx") then
          if ImGui.ImGui_MenuItem(ctx, "Copy", nil, false, fx_loop_s ~= nil and fx_loop_e ~= nil and fx_loop_e > fx_loop_s) then
            local cnt = copy_fx_to_clipboard(fx_env, tk, fx_loop_s, fx_loop_e)
            status_msg = "Copied " .. cnt .. " pts"
          end
          if ImGui.ImGui_MenuItem(ctx, "Paste at Cursor", nil, false, fx_clipboard ~= nil and #fx_clipboard.pts > 0) then
            local cnt = paste_fx_from_clipboard(fx_env, tk, fx_edit_step)
            status_msg = "Pasted " .. cnt .. " pts"
          end
          if ImGui.ImGui_MenuItem(ctx, "Clear Loop") then
            fx_loop_s, fx_loop_e = nil, nil
          end
          ImGui.ImGui_EndPopup(ctx)
        end

        if ImGui.ImGui_BeginPopup(ctx, "fx_red_ctx") then
          if ImGui.ImGui_MenuItem(ctx, "Copy", nil, false, fx_sel_s ~= nil and fx_sel_e ~= nil and fx_sel_e > fx_sel_s) then
            local cnt = copy_fx_to_clipboard(fx_env, tk, fx_sel_s, fx_sel_e)
            status_msg = "Copied " .. cnt .. " pts"
          end
          if ImGui.ImGui_MenuItem(ctx, "Paste at Cursor", nil, false, fx_clipboard ~= nil and #fx_clipboard.pts > 0) then
            local cnt = paste_fx_from_clipboard(fx_env, tk, fx_edit_step)
            status_msg = "Pasted " .. cnt .. " pts"
          end
          if ImGui.ImGui_MenuItem(ctx, "Clear Selection") then
            fx_sel_s, fx_sel_e = nil, nil
          end
          ImGui.ImGui_EndPopup(ctx)
        end

        if ImGui.ImGui_BeginPopup(ctx, "fx_timeline_ctx") then
          local cs = (fx_sel_s and fx_sel_e and fx_sel_e > fx_sel_s) and fx_sel_s or fx_loop_s
          local ce = (fx_sel_s and fx_sel_e and fx_sel_e > fx_sel_s) and fx_sel_e or fx_loop_e
          if ImGui.ImGui_MenuItem(ctx, "Copy", nil, false, cs ~= nil and ce ~= nil and ce > cs) then
            local cnt = copy_fx_to_clipboard(fx_env, tk, cs, ce)
            status_msg = "Copied " .. cnt .. " pts"
          end
          if ImGui.ImGui_MenuItem(ctx, "Paste at Cursor", nil, false, fx_clipboard ~= nil and #fx_clipboard.pts > 0) then
            local cnt = paste_fx_from_clipboard(fx_env, tk, fx_edit_step)
            status_msg = "Pasted " .. cnt .. " pts"
          end
          ImGui.ImGui_EndPopup(ctx)
        end

        if fx_marquee then
          fx_marquee.x2, fx_marquee.y2 = mx, my
          if math.abs(fx_marquee.x2 - fx_marquee.x1) >= 4 or math.abs(fx_marquee.y2 - fx_marquee.y1) >= 4 then
            local minx, maxx = math.min(fx_marquee.x1, fx_marquee.x2), math.max(fx_marquee.x1, fx_marquee.x2)
            local miny, maxy = math.min(fx_marquee.y1, fx_marquee.y2), math.max(fx_marquee.y1, fx_marquee.y2)
            for _, p in ipairs(pts) do
              local sel = (p.x >= minx and p.x <= maxx and p.y >= miny and p.y <= maxy)
              reaper.SetEnvelopePoint(fx_env, p.idx, nil, nil, nil, nil, sel, true)
            end
            reaper.Envelope_SortPoints(fx_env)
          end
          if not ImGui.ImGui_IsMouseDown(ctx, 1) then
            if math.abs(fx_marquee.x2 - fx_marquee.x1) < 4 and math.abs(fx_marquee.y2 - fx_marquee.y1) < 4 then
              ImGui.ImGui_OpenPopup(ctx, "fx_timeline_ctx")
            end
            fx_marquee = nil
          end
        end

        if fx_drag then
          local free_move = mod_shift and mod_ctrl
          if fx_drag.kind == "fx-ruler-pan" then
            ImGui.ImGui_SetMouseCursor(ctx, ImGui.ImGui_MouseCursor_Hand())
            scroll_x = math.max(0, fx_drag.osx - (mx - fx_drag.sx))
          elseif fx_drag.kind == "fx-loop-left" then
            ImGui.ImGui_SetMouseCursor(ctx, ImGui.ImGui_MouseCursor_ResizeEW())
            local st = snap_step(math.max(0, (mx - (lx + key_w) + scroll_x) / step_px), mod_alt)
            if st < fx_drag.le - 0.125 then fx_loop_s = st end
          elseif fx_drag.kind == "fx-loop-right" then
            ImGui.ImGui_SetMouseCursor(ctx, ImGui.ImGui_MouseCursor_ResizeEW())
            local st = snap_step(math.max(0, (mx - (lx + key_w) + scroll_x) / step_px), mod_alt)
            if st > fx_drag.ls + 0.125 then fx_loop_e = st end
          elseif fx_drag.kind == "fx-loop-move" then
            ImGui.ImGui_SetMouseCursor(ctx, ImGui.ImGui_MouseCursor_Hand())
            local d = snap_step(fx_drag.ls + (mx - fx_drag.sx) / step_px, mod_alt) - fx_drag.ls
            local span = fx_drag.le - fx_drag.ls
            fx_loop_s = math.max(0, fx_drag.ls + d)
            fx_loop_e = fx_loop_s + span
          elseif fx_drag.kind == "fx-loop-draw" then
            local st = snap_step(math.max(0, (mx - (lx + key_w) + scroll_x) / step_px), mod_alt)
            local ls, le = math.min(fx_drag.anchor, st), math.max(fx_drag.anchor, st)
            if le - ls >= 0.125 then fx_loop_s, fx_loop_e = ls, le end
          elseif fx_drag.kind == "fx-red-draw" then
            if math.abs(mx - fx_drag.sx) >= 4 then
              local st = snap_step(math.max(0, (mx - (lx + key_w) + scroll_x) / step_px), mod_shift)
              fx_sel_s, fx_sel_e = math.min(fx_drag.anchor, st), math.max(fx_drag.anchor, st)
            end
          elseif fx_drag.kind == "freehand" then
            local st = math.max(0, (mx - (lx + key_w) + scroll_x) / step_px)
            local val = clamp(1 - (my - env_y - 3) / (env_h - 6), 0, 1)
            local ptime = reaper.MIDI_GetProjTimeFromPPQPos(tk, ppq0 + st * ppq_per_step)
            reaper.DeleteEnvelopePointRange(fx_env, ptime - 0.015, ptime + 0.015)
            reaper.InsertEnvelopePoint(fx_env, ptime, val, 0, 0, false, true)
            reaper.Envelope_SortPoints(fx_env)
          elseif fx_drag.kind == "pt" then
            ImGui.ImGui_SetMouseCursor(ctx, ImGui.ImGui_MouseCursor_Hand())
            local st = snap_step(math.max(0, (mx - (lx + key_w) + scroll_x) / step_px), free_move)
            local val = clamp(1 - (my - env_y - 3) / (env_h - 6), 0, 1)
            local ptime = reaper.MIDI_GetProjTimeFromPPQPos(tk, ppq0 + st * ppq_per_step)
            reaper.SetEnvelopePoint(fx_env, fx_drag.idx, ptime, val, nil, nil, false, true)
            reaper.Envelope_SortPoints(fx_env)
          elseif fx_drag.kind == "pts-move" then
            ImGui.ImGui_SetMouseCursor(ctx, ImGui.ImGui_MouseCursor_Hand())
            local raw_st = math.max(0, (mx - (lx + key_w) + scroll_x) / step_px)
            local st_cur = snap_step(raw_st, free_move)
            local d_step = st_cur - (free_move and fx_drag.step0 or snap_step(fx_drag.step0, false))
            local v_cur = clamp(1 - (my - env_y - 3) / (env_h - 6), 0, 1)
            local dv = v_cur - fx_drag.v0
            for _, it in ipairs(fx_drag.items) do
              local new_st = math.max(0, it.step + d_step)
              local new_t = reaper.MIDI_GetProjTimeFromPPQPos(tk, ppq0 + new_st * ppq_per_step)
              reaper.SetEnvelopePoint(fx_env, it.idx, new_t, clamp(it.val + dv, 0, 1), nil, nil, true, true)
            end
            reaper.Envelope_SortPoints(fx_env)
          elseif fx_drag.kind == "bend" then
            local tens = clamp(fx_drag.otens + (fx_drag.sy - my) / 28, -1, 1)
            reaper.SetEnvelopePoint(fx_env, fx_drag.idx, nil, nil, 5, tens, nil, true)
            reaper.Envelope_SortPoints(fx_env)
          elseif fx_drag.kind == "copy-move" then
            ImGui.ImGui_SetMouseCursor(ctx, ImGui.ImGui_MouseCursor_Hand())
            local st_cur = snap_step(math.max(0, (mx - (lx + key_w) + scroll_x) / step_px), free_move)
            local v_cur = clamp(1 - (my - env_y - 3) / (env_h - 6), 0, 1)
            local ds = st_cur - fx_drag.step0
            local dv = v_cur - fx_drag.v0
            if fx_drag.spawned then
              for _, it in ipairs(fx_drag.items) do
                local old_t = reaper.MIDI_GetProjTimeFromPPQPos(tk, ppq0 + math.max(0, it.step + fx_drag.last_ds) * ppq_per_step)
                reaper.DeleteEnvelopePointRange(fx_env, old_t - 0.001, old_t + 0.001)
              end
            end
            for _, it in ipairs(fx_drag.items) do
              local new_t = reaper.MIDI_GetProjTimeFromPPQPos(tk, ppq0 + math.max(0, it.step + ds) * ppq_per_step)
              reaper.InsertEnvelopePoint(fx_env, new_t, clamp(it.val + dv, 0, 1), it.shape, it.tens, true, true)
            end
            reaper.Envelope_SortPoints(fx_env)
            fx_drag.spawned = true
            fx_drag.last_ds = ds
            fx_drag.last_dv = dv
          end
          if not ImGui.ImGui_IsMouseDown(ctx, 0) then
            if fx_drag.kind == "fx-ruler-pan" and math.abs(mx - fx_drag.sx) < 4 then
              fx_edit_step = snap_step(math.max(0, (mx - (lx + key_w) + scroll_x) / step_px), mod_alt)
            elseif fx_drag.kind == "fx-red-draw" and math.abs(mx - fx_drag.sx) < 4 then
              fx_edit_step = snap_step(math.max(0, (mx - (lx + key_w) + scroll_x) / step_px), mod_shift)
              fx_sel_s, fx_sel_e = fx_drag.old_s, fx_drag.old_e
            end
            fx_drag = nil
          end
        end
      end
      ImGui.ImGui_DrawList_PopClipRect(dl)
    end
  end
  ImGui.ImGui_End(ctx)

  ImGui.ImGui_PopStyleColor(ctx, 12)
  if open then
    reaper.defer(loop)
  else
    if active_take_ptr then save_take_state(active_take_ptr) end
  end
end

reaper.defer(loop)