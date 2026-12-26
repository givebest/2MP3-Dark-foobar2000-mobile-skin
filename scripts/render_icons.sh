#!/bin/sh
# Vector sources for the additional browse and navigation icons in v1.1.
set -eu
cd "$(dirname "$0")/../skin"

draw_skin_icon() {
    # Header images fill a larger touch target. Keep the glyph at list scale.
    case "$1" in
        Header-*) view="-6 -6 36 36"; size=240 ;;
        *)        view="0 0 24 24";   size=235 ;;
    esac
    rsvg-convert -o "$1.png" <<EOF
<svg xmlns="http://www.w3.org/2000/svg" viewBox="$view" width="$size" height="$size"
     fill="none" stroke="#e5e5e7" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round">
$2
</svg>
EOF
}

draw_skin_icon Folder-Radio '<path d="M3.4 9.8Q3.4 8.3 5.2 7.6L18.6 3"/><rect x="3.4" y="8" width="17.2" height="12.3" rx="2.5"/><circle cx="9" cy="14.15" r="2.7" stroke-width="1.7"/><path d="M14.7 12.4h2.8m-2.8 3.5h1.5" stroke-width="1.7"/>'
draw_skin_icon Folder-Network '<rect x="8.8" y="3.4" width="6.4" height="5.4" rx="1.3"/><rect x="3.4" y="15.4" width="6.4" height="5.2" rx="1.3"/><rect x="14.2" y="15.4" width="6.4" height="5.2" rx="1.3"/><path d="M12 8.9v3.2m-5.4 3.1v-2.1q0-1 1-1h8.8q1 0 1 1v2.1"/>'
draw_skin_icon Skin '<path d="M8.7 3.9a3.45 3.45 0 0 0 6.6 0l3.5 1.2q.85.3 1.1 1.1l1.3 4.9-3.7 1.1v7.1q0 1.1-1.1 1.1H7.6q-1.1 0-1.1-1.1v-7.1l-3.7-1.1 1.3-4.9q.25-.8 1.1-1.1Z"/>'
draw_skin_icon Password '<rect x="4.7" y="9.8" width="14.6" height="10.8" rx="2.5"/><path d="M7.8 9.7V7.4a4.2 4.2 0 0 1 8.4 0v2.3M12 14.4v2.2"/><circle cx="12" cy="14.4" r=".5" fill="#e5e5e7"/>'
back_icon='<path d="M10.8 4.5 3.3 12l7.5 7.5M4 12h16.7"/>'
draw_skin_icon Back "$back_icon"
draw_skin_icon Refresh '<path d="M20.3 9.5a8.5 8.5 0 1 0 .05 5.1M20.4 4.4v5.2h-5.2"/>'
tools_icon='<path stroke-width="1.75" d="m9.9 3.2-.5 2a7.3 7.3 0 0 0-2 1.2l-2-.6-2.1 3.7L4.8 11a7 7 0 0 0 0 2l-1.5 1.5 2.1 3.7 2-.6a7.3 7.3 0 0 0 2 1.2l.5 2h4.2l.5-2a7.3 7.3 0 0 0 2-1.2l2 .6 2.1-3.7-1.5-1.5a7 7 0 0 0 0-2l1.5-1.5-2.1-3.7-2 .6a7.3 7.3 0 0 0-2-1.2l-.5-2Z"/><circle cx="12" cy="12" r="3.1"/>'
draw_skin_icon Tools "$tools_icon"
draw_skin_icon Info '<circle cx="12" cy="12" r="8.65"/><path d="M12 11.5v5"/><circle cx="12" cy="7.8" r="1.2" stroke="none" fill="#e5e5e7"/>'

draw_skin_icon Header-Back "$back_icon"
draw_skin_icon Header-Tools "$tools_icon"
draw_skin_icon Header-Help '<circle cx="12" cy="12" r="8.65"/><path d="M9.4 9.4c.2-1.4 1.3-2.3 2.7-2.3 1.6 0 2.7.95 2.7 2.4 0 2.15-2.8 2.35-2.8 4" stroke-width="1.75"/><circle cx="12" cy="16.8" r="1.05" stroke="none" fill="#e5e5e7"/>'
draw_skin_icon Header-Search '<circle cx="10.35" cy="10.35" r="6.95"/><path d="m15.4 15.4 5.3 5.3"/>'
draw_skin_icon Header-Edit '<path d="m4.5 15.4 11.6-11.6a1.9 1.9 0 0 1 2.7 0l1.4 1.4a1.9 1.9 0 0 1 0 2.7L8.6 19.5l-5.4 1.3ZM14 6l4 4"/>'
draw_skin_icon Header-Bookmarks '<path d="M5.5 20.7V5.6a2.1 2.1 0 0 1 2.1-2.1h8.8a2.1 2.1 0 0 1 2.1 2.1v15.1L12 16.6Z"/>'
draw_skin_icon Header-Save '<path d="M17 3.5H5.9a2.4 2.4 0 0 0-2.4 2.4v12.2a2.4 2.4 0 0 0 2.4 2.4h12.2a2.4 2.4 0 0 0 2.4-2.4V7ZM8 3.5v5h7v-5m-7 17V14h8v6.5"/>'
draw_skin_icon Header-Trash '<path d="M3.7 6.35h16.6M9 6V4.45c0-.8.5-1.3 1.3-1.3h3.4c.8 0 1.3.5 1.3 1.3V6M5.65 6.6l.9 12.05q.15 2 2.1 2h6.7q1.95 0 2.1-2l.9-12.05M10.1 10.55l.3 6.05m3.5-6.05-.3 6.05" stroke-width="1.75"/>'
draw_skin_icon Header-Add '<path d="M3.5 12h17M12 3.5v17"/>'
draw_skin_icon Header-Clear '<path d="M4.7 4.7l14.6 14.6M19.3 4.7 4.7 19.3"/>'
