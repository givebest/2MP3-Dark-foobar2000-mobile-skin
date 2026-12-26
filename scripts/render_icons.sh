#!/bin/sh
# Vector sources for the mobile skin. Render with librsvg's rsvg-convert.
set -eu
cd "$(dirname "$0")/../skin"

neutral='#e5e5e7'
accent='#28a745'
pressed='#54ce73'

draw_skin_icon() {
    # Header images fill a larger touch target. Keep the glyph at list scale.
    case "$1" in
        Header-*) view="-6 -6 36 36"; size=240 ;;
        repeat*|shuffle*) view="-1.5 -1.5 27 27"; size=235 ;;
        menu*)    view="0 0 24 24";   size=400 ;;
        *)        view="0 0 24 24";   size=235 ;;
    esac
    rsvg-convert -o "$1.png" <<EOF
<svg xmlns="http://www.w3.org/2000/svg" viewBox="$view" width="$size" height="$size"
     color="${3:-$neutral}" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round">
$2
</svg>
EOF
}

# Library. Shared controls use the same paths in the list, header and player.
shuffle_icon='<path d="M3.2 6.4h1.6c2.2 0 3.5 1.1 4.9 3M14.3 14.6c1.4 1.9 2.7 3 4.9 3h1.5M3.2 17.6h1.6c6.8 0 7.6-11.2 14.4-11.2h1.5M17.8 3.5l2.9 2.9-2.9 2.9M17.8 14.7l2.9 2.9-2.9 2.9"/>'
add_icon='<path d="M3.5 12h17M12 3.5v17"/>'
menu_icon='<g fill="currentColor" stroke="none"><circle cx="5" cy="12" r="1.9"/><circle cx="12" cy="12" r="1.9"/><circle cx="19" cy="12" r="1.9"/></g>'

draw_skin_icon iconfolder '<path d="M3.1 6.7a2.3 2.3 0 0 1 2.3-2.3H9l2.7 2.8h6.9a2.3 2.3 0 0 1 2.3 2.3v7.8a2.3 2.3 0 0 1-2.3 2.3H5.4a2.3 2.3 0 0 1-2.3-2.3Z"/>'
draw_skin_icon Folder-Album '<circle cx="12" cy="12" r="8.9"/><circle cx="12" cy="12" r="1.5"/><path d="M6.7 12A5.3 5.3 0 0 1 12 6.7M17.3 12a5.3 5.3 0 0 1-5.3 5.3"/>'
draw_skin_icon Folder-All '<rect x="3.4" y="3.4" width="6.7" height="6.7" rx="1.6"/><rect x="13.9" y="3.4" width="6.7" height="6.7" rx="1.6"/><rect x="3.4" y="13.9" width="6.7" height="6.7" rx="1.6"/><rect x="13.9" y="13.9" width="6.7" height="6.7" rx="1.6"/>'
draw_skin_icon Folder-Artist '<circle cx="12" cy="12" r="8.9"/><circle cx="12" cy="9.8" r="2.85"/><path d="M6.2 18.6c.7-2 2.5-3.1 4.8-3.1h2c2.3 0 4.1 1.1 4.8 3.1"/>'
draw_skin_icon Folder-Bits '<rect x="5.7" y="5.7" width="12.6" height="12.6" rx="2.3"/><rect x="9.7" y="9.7" width="4.6" height="4.6" rx=".6"/><path d="M9.5 3v2.7m5-2.7v2.7M9.5 18.3V21m5-2.7V21M3 9.5h2.7M3 14.5h2.7m12.6-5H21m-2.7 5H21"/>'
draw_skin_icon Folder-Chorus '<rect x="8.6" y="3" width="6.8" height="11.2" rx="3.4"/><path d="M5 11a7 7 0 0 0 14 0M12 18v3m-3 0h6"/>'
draw_skin_icon Folder-Compilation '<rect x="7.3" y="7.3" width="13.5" height="13.5" rx="2.4"/><circle cx="14.05" cy="14.05" r="3.1"/><path d="M16.8 3.2H6a2.8 2.8 0 0 0-2.8 2.8v10.8"/>'
draw_skin_icon Folder-Composer '<path d="m3.2 20.8 6.4-6.4M4.7 19.3l1.4-9L15 6.5l2.5 2.5-3.8 8.9ZM15 6.5l3.2-3.2 2.5 2.5L17.5 9"/><circle cx="10.6" cy="13.4" r="1.3"/>'
draw_skin_icon Folder-Genre '<path d="M3.2 5.3a2.1 2.1 0 0 1 2.1-2.1h6.1a2.4 2.4 0 0 1 1.7.7l7.2 7.2a2.2 2.2 0 0 1 0 3.1l-6.1 6.1a2.2 2.2 0 0 1-3.1 0l-7.2-7.2a2.4 2.4 0 0 1-.7-1.7Z"/><circle cx="8.3" cy="8.3" r="1.45" fill="currentColor" stroke="none"/>'
draw_skin_icon Folder-Instrument '<rect x="3.1" y="4.8" width="17.8" height="14.4" rx="2.2"/><path d="M9 12v7m6-7v7"/><path stroke-width="3.2" d="M9 5.8v6m6-6v6"/>'
draw_skin_icon Folder-Orchestra '<circle cx="12" cy="8.1" r="3.6"/><path d="M5.6 19.5v-.9a4.1 4.1 0 0 1 4.1-4.1h4.6a4.1 4.1 0 0 1 4.1 4.1v.9M5 5.9a3 3 0 0 0 0 5.8M19 5.9a3 3 0 0 1 0 5.8M2.3 18a4.4 4.4 0 0 1 1.9-3.7M21.7 18a4.4 4.4 0 0 0-1.9-3.7"/>'
draw_skin_icon Folder-Period '<circle cx="12" cy="12" r="8.9"/><path d="M12 6.8V12l3.7 2.3"/>'
draw_skin_icon Folder-Playlist '<path d="M3.2 5h11.2M3.2 10h8.3M3.2 15h5.2M17 17.9V8.4l4 1.4"/><ellipse cx="14" cy="17.9" rx="3" ry="2.55"/>'
draw_skin_icon Folder-Rating '<path d="M11.1 3.7q.9-1.8 1.8 0l2.3 4.7 5.2.8q1.8.3.5 1.6l-3.8 3.7.9 5.2q.3 1.8-1.3.9L12 18.1l-4.7 2.5q-1.6.9-1.3-.9l.9-5.2-3.8-3.7q-1.3-1.3.5-1.6l5.2-.8Z"/>'
draw_skin_icon Folder-Shuffle "$shuffle_icon"
draw_skin_icon Folder-Style '<path d="M3.4 10v4m4.3-10v16M12 6.5v11M16.3 10v4m4.3-6v8"/>'
draw_skin_icon Folder-Title '<ellipse cx="6.4" cy="18" rx="3.1" ry="2.6"/><ellipse cx="17.1" cy="15.7" rx="3.1" ry="2.6"/><path d="M9.5 18V6l10.7-2.6v12.3M9.5 9.8l10.7-2.6"/>'
draw_skin_icon Folder-Type '<path d="M13.8 3H7a2.1 2.1 0 0 0-2.1 2.1v13.8A2.1 2.1 0 0 0 7 21h10a2.1 2.1 0 0 0 2.1-2.1V8.3ZM13.8 3v5.3h5.3M8.6 14v1.6m3.4-4.2v5.4m3.4-3.6v2.4"/>'
draw_skin_icon Folder-Year '<rect x="3.5" y="5.3" width="17" height="15.3" rx="2.4"/><path d="M8 3v4.4M16 3v4.4M3.5 10.8h17M8 15.6h2"/>'
draw_skin_icon Folder-UPnP '<path d="M3.1 8.3V6.5a2 2 0 0 1 2-2h13.8a2 2 0 0 1 2 2v11a2 2 0 0 1-2 2h-4M3.2 11.8a7.7 7.7 0 0 1 7.7 7.7M3.2 15.8a3.7 3.7 0 0 1 3.7 3.7M3.2 19.5h.1"/>'
draw_skin_icon Folder-Radio '<path d="M3.4 9.8Q3.4 8.3 5.2 7.6L18.6 3"/><rect x="3.4" y="8" width="17.2" height="12.3" rx="2.5"/><circle cx="9" cy="14.15" r="2.7" stroke-width="1.7"/><path d="M14.7 12.4h2.8m-2.8 3.5h1.5" stroke-width="1.7"/>'
draw_skin_icon Folder-Network '<rect x="8.8" y="3.4" width="6.4" height="5.4" rx="1.3"/><rect x="3.4" y="15.4" width="6.4" height="5.2" rx="1.3"/><rect x="14.2" y="15.4" width="6.4" height="5.2" rx="1.3"/><path d="M12 8.9v3.2m-5.4 3.1v-2.1q0-1 1-1h8.8q1 0 1 1v2.1"/>'

# Actions and navigation
draw_skin_icon Add "$add_icon"
draw_skin_icon Remove '<path d="M3.5 12h17"/>'
draw_skin_icon Sliders '<path d="M3.3 7.4h3.1m5.2 0h9.1M3.3 16.6h9.1m5.2 0h3.1"/><circle cx="9" cy="7.4" r="2.6"/><circle cx="15" cy="16.6" r="2.6"/>'
draw_skin_icon Speaker '<path d="M3 9h3.9l5.5-4.5v15L6.9 15H3ZM16 8.8a5 5 0 0 1 0 6.4M18.9 6a9 9 0 0 1 0 12"/>'
draw_skin_icon IconMenu "$menu_icon"
draw_skin_icon List '<path d="M8.8 5.7h11.9M8.8 12h11.9M8.8 18.3h11.9"/><path stroke-width="2.8" d="M3.8 5.7h.1m-.1 6.3h.1m-.1 6.3h.1"/>'
draw_skin_icon Skin '<path d="M8.7 3.9a3.45 3.45 0 0 0 6.6 0l3.5 1.2q.85.3 1.1 1.1l1.3 4.9-3.7 1.1v7.1q0 1.1-1.1 1.1H7.6q-1.1 0-1.1-1.1v-7.1l-3.7-1.1 1.3-4.9q.25-.8 1.1-1.1Z"/>'
draw_skin_icon Password '<rect x="4.7" y="9.8" width="14.6" height="10.8" rx="2.5"/><path d="M7.8 9.7V7.4a4.2 4.2 0 0 1 8.4 0v2.3M12 14.4v2.2"/><circle cx="12" cy="14.4" r=".5" fill="currentColor"/>'
back_icon='<path d="M10.8 4.5 3.3 12l7.5 7.5M4 12h16.7"/>'
draw_skin_icon Back "$back_icon"
draw_skin_icon Refresh '<path d="M20.3 9.5a8.5 8.5 0 1 0 .05 5.1M20.4 4.4v5.2h-5.2"/>'
tools_icon='<path stroke-width="1.75" d="m9.9 3.2-.5 2a7.3 7.3 0 0 0-2 1.2l-2-.6-2.1 3.7L4.8 11a7 7 0 0 0 0 2l-1.5 1.5 2.1 3.7 2-.6a7.3 7.3 0 0 0 2 1.2l.5 2h4.2l.5-2a7.3 7.3 0 0 0 2-1.2l2 .6 2.1-3.7-1.5-1.5a7 7 0 0 0 0-2l1.5-1.5-2.1-3.7-2 .6a7.3 7.3 0 0 0-2-1.2l-.5-2Z"/><circle cx="12" cy="12" r="3.1"/>'
draw_skin_icon Tools "$tools_icon"
draw_skin_icon Info '<circle cx="12" cy="12" r="8.65"/><path d="M12 11.5v5"/><circle cx="12" cy="7.8" r="1.2" stroke="none" fill="currentColor"/>'

draw_skin_icon Header-Back "$back_icon"
draw_skin_icon Header-Tools "$tools_icon"
draw_skin_icon Header-Help '<circle cx="12" cy="12" r="8.65"/><path d="M9.4 9.4c.2-1.4 1.3-2.3 2.7-2.3 1.6 0 2.7.95 2.7 2.4 0 2.15-2.8 2.35-2.8 4" stroke-width="1.75"/><circle cx="12" cy="16.8" r="1.05" stroke="none" fill="currentColor"/>'
draw_skin_icon Header-Search '<circle cx="10.35" cy="10.35" r="6.95"/><path d="m15.4 15.4 5.3 5.3"/>'
draw_skin_icon Header-Edit '<path d="m4.5 15.4 11.6-11.6a1.9 1.9 0 0 1 2.7 0l1.4 1.4a1.9 1.9 0 0 1 0 2.7L8.6 19.5l-5.4 1.3ZM14 6l4 4"/>'
draw_skin_icon Header-Bookmarks '<path d="M5.5 20.7V5.6a2.1 2.1 0 0 1 2.1-2.1h8.8a2.1 2.1 0 0 1 2.1 2.1v15.1L12 16.6Z"/>'
draw_skin_icon Header-Save '<path d="M17 3.5H5.9a2.4 2.4 0 0 0-2.4 2.4v12.2a2.4 2.4 0 0 0 2.4 2.4h12.2a2.4 2.4 0 0 0 2.4-2.4V7ZM8 3.5v5h7v-5m-7 17V14h8v6.5"/>'
draw_skin_icon Header-Trash '<path d="M3.7 6.35h16.6M9 6V4.45c0-.8.5-1.3 1.3-1.3h3.4c.8 0 1.3.5 1.3 1.3V6M5.65 6.6l.9 12.05q.15 2 2.1 2h6.7q1.95 0 2.1-2l.9-12.05M10.1 10.55l.3 6.05m3.5-6.05-.3 6.05" stroke-width="1.75"/>'
draw_skin_icon Header-Add "$add_icon"
draw_skin_icon Header-Clear '<path d="M4.7 4.7l14.6 14.6M19.3 4.7 4.7 19.3"/>'

# The second image pair in each layout is used while the toggle is on.
repeat_icon='<path d="M3.7 12V10a3.5 3.5 0 0 1 3.5-3.5h12.4m-3.2-3.2 3.2 3.2-3.2 3.2M20.3 12v2a3.5 3.5 0 0 1-3.5 3.5H4.4m3.2-3.2-3.2 3.2 3.2 3.2"/>'
draw_skin_icon repeat "$repeat_icon"
draw_skin_icon repeat-d "$repeat_icon" "$accent"
draw_skin_icon repeat-h "$repeat_icon" "$pressed"
draw_skin_icon shuffle "$shuffle_icon"
draw_skin_icon shuffle-d "$shuffle_icon" "$accent"
draw_skin_icon shuffle-h "$shuffle_icon" "$pressed"
draw_skin_icon menu "$menu_icon"
draw_skin_icon menu-h "$menu_icon" "$pressed"

# Retain the original solid transport shapes. List badges use transparent corners.
draw_transport() {
    rsvg-convert -o "$1.png" <<EOF
<svg xmlns="http://www.w3.org/2000/svg" width="500" height="500" fill="$2">
$3
</svg>
EOF
}

base='<rect x="70" y="86" width="360" height="328" rx="130"/>'
play_shape="$base"'<path fill="black" d="M205 186Q205 173 217 179L321 243Q331 250 321 257L217 321Q205 327 205 314Z"/>'
pause_shape="$base"'<g fill="black"><rect x="190" y="185" width="51" height="130" rx="16"/><rect x="259" y="185" width="51" height="130" rx="16"/></g>'
skip_shape='<path id="arrow" d="M107 155Q107 132 131 144L238 239Q250 250 238 261L131 356Q107 368 107 345Z"/><use xmlns:xlink="http://www.w3.org/1999/xlink" xlink:href="#arrow" x="150"/>'
prev_shape='<g transform="translate(500 0) scale(-1 1)">'"$skip_shape"'</g>'
draw_transport play "$accent" "$play_shape"
draw_transport play-h "$pressed" "$play_shape"
draw_transport pause "$accent" "$pause_shape"
draw_transport pause-h "$pressed" "$pause_shape"
draw_transport iconplay "$accent" "$play_shape"
draw_transport iconpause "$accent" "$pause_shape"
draw_transport skipnext "$neutral" "$skip_shape"
draw_transport skipnext-h "$pressed" "$skip_shape"
draw_transport skipprev "$neutral" "$prev_shape"
draw_transport skipprev-h "$pressed" "$prev_shape"

# Keep the full height for hit testing. Only the visible track and knob shrink.
draw_track() {
    rsvg-convert -o "position-$1-140$2.png" <<EOF
<svg xmlns="http://www.w3.org/2000/svg" width="$1" height="140">
  <rect y="57" width="$1" height="26" rx="13" fill="$3"/>
</svg>
EOF
}
for width in 2150 3850; do
    draw_track "$width" '' '#3a3a3c'
    draw_track "$width" '-highlighted' "$accent"
done
# The player offsets each endpoint by half the knob width. Keep both sides flush.
rsvg-convert -o position-marker-140.png <<EOF
<svg xmlns="http://www.w3.org/2000/svg" width="86" height="140">
  <circle cx="43" cy="70" r="43" fill="$neutral"/>
</svg>
EOF
