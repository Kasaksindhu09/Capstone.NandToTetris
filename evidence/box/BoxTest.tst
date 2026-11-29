// CPU Emulator test for Kasak's K=92 Box.hack
// Start row 92 = SCREEN + 32*60 = 19328; one word per row; 20 rows.
load Box.hack,
output-file BoxTest.out,
compare-to BoxTest.cmp,
output-list RAM[24576]%D2.5.2 RAM[19328]%D2.5.2 RAM[19360]%D2.5.2 RAM[19936]%D2.5.2 RAM[19329]%D2.5.2;

// Key released -> white
set RAM[24576] 0;
repeat 800 { ticktock; }
output;

// Key pressed -> black box
set RAM[24576] 75;
repeat 800 { ticktock; }
output;

// Key released -> erase
set RAM[24576] 0;
repeat 800 { ticktock; }
output;

// Key pressed again -> redraw
set RAM[24576] 89;
repeat 800 { ticktock; }
output;
