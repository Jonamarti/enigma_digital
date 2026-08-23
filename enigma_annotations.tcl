# enigma_annotations.tcl
# GTKWave annotation script for Enigma VHDL simulation
# Run with: gtkwave enigma.vcd -S enigma_annotations.tcl
# (-S/--script is GTKWave's Tcl script flag; this is what simulate.ps1 -view uses.)
#
# Markers placed at setup (clk=0) and capture (clk=1) timestamps.
# Setup markers show c=m cases; capture markers show c≠m cases.
#
# Data flow: msg -> sum=(c+msg)%10 -> rot -> ref -> inv -> out=(inv-c)%10
# All six stages are decoded as integers in the VCD (msg_int .. out_int).

# ── Setup phases (c = m, clk = 0) ──────────────────────────────
# These are the "stable" read points before the counter advances.

gtkwave::setNamedMarker A 3000010  "c=0 m=0 | 0->0->2->7->6->6"
gtkwave::setNamedMarker B 5000010  "c=1 m=1 | 1->2->6->3->1->0"
gtkwave::setNamedMarker C 7000010  "c=2 m=2 | 2->4->0->9->5->3"
gtkwave::setNamedMarker D 9000010  "c=3 m=3 | 3->6->7->2->0->7"
gtkwave::setNamedMarker E 11000010 "c=4 m=4 | 4->8->5->4->7->3"
gtkwave::setNamedMarker F 13000010 "c=5 m=5 | 5->0->2->7->6->1"
gtkwave::setNamedMarker G 15000010 "c=6 m=6 | 6->2->6->3->1->5"
gtkwave::setNamedMarker H 17000010 "c=7 m=7 | 7->4->0->9->5->8"
gtkwave::setNamedMarker I 19000010 "c=8 m=8 | 8->6->7->2->0->2"
gtkwave::setNamedMarker J 21000010 "c=9 m=9 | 9->8->5->4->7->8"

# ── Capture phases (c just advanced, clk = 1) ──────────────────
# Counter has advanced by 1; msg is still the previous value.

gtkwave::setNamedMarker K 4000010  "c=1 m=0 | 0->1->3->6->2->1"
gtkwave::setNamedMarker L 6000010  "c=2 m=1 | 1->3->8->1->9->7"
gtkwave::setNamedMarker M 8000010  "c=3 m=2 | 2->5->9->0->4->1"
gtkwave::setNamedMarker N 10000010 "c=4 m=3 | 3->7->4->5->8->4"
gtkwave::setNamedMarker O 12000010 "c=5 m=4 | 4->9->1->8->3->8"
gtkwave::setNamedMarker P 14000010 "c=6 m=5 | 5->1->3->6->2->6"
gtkwave::setNamedMarker Q 16000010 "c=7 m=6 | 6->3->8->1->9->2"
gtkwave::setNamedMarker R 18000010 "c=8 m=7 | 7->5->9->0->4->6"
gtkwave::setNamedMarker S 20000010 "c=9 m=8 | 8->7->4->5->8->9"
gtkwave::setNamedMarker T 22000010 "c=0 m=9 | 9->9->1->8->3->3"

# ── Zoom to fit all test cases ──────────────────────────────────
gtkwave::zoom full
