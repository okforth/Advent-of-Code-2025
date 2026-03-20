#!/usr/bin/env tclsh

set fp [open input.txt r]
set data [read $fp]
close $fp

set lines [lrange [split $data \n] 0 end-1]
set x_max [llength $lines]
set y_max [string length [lindex $lines 0]]
set input [split [join $lines ""] ""]

proc disp {x y} {
	global x_max
	global y_max

	return [expr {$y * $y_max + $x}]
}

proc fetch {x y grid} {
	set i [disp $x $y]
	return [lindex $grid $i]
}

proc store {x y grid char} {
	set i [disp $x $y]
	return [lreplace $grid $i $i $char]
}

proc newline {} { puts "" }

proc print grid {
	global x_max
	global y_max

	for {set y 0} {$y < $y_max} {incr y} {
		for {set x 0} {$x < $x_max} {incr x} {
			set char [fetch $x $y $grid]
			puts -nonewline $char
		}
		newline
	}
}

proc neighbors {x_origin y_origin grid} {
	global x_max
	global y_max

	set count 0

	set cells {
		{-1 -1} {-1 0} {-1 1}
		{ 0 -1}        { 0 1}
		{ 1 -1} { 1 0} { 1 1}
	}

	foreach cell $cells {
		set dx [lindex $cell 0]
		set dy [lindex $cell 1]

		set x [expr {$x_origin + $dx}]
		set y [expr {$y_origin + $dy}]

		if { $x < 0 || $y < 0 || $x >= $x_max || $y >= $y_max } {
			continue;
		}

		set char [fetch $x $y $grid]

		if {$char eq "@"} {
			incr count
		}
	}

	return $count
}


print $input

set output $input

set result 0

proc iterate {} {
	global input
	global output
	global result

	global x_max
	global y_max

	set temp 0

	set input $output

	for {set y 0} {$y < $y_max} {incr y} {
		for {set x 0} {$x < $x_max} {incr x} {
			set char [fetch $x $y $input]

			if {$char ne "@"} {
				set output [store $x $y $output .]
				continue;
			}

			set count [neighbors $x $y $input]

			if {$count < 4} {
				set output [store $x $y $output x]
				incr temp
				incr result
			}
		}
	}

	newline
	print $output

	if {$temp} { iterate }
}

iterate

puts "result: $result"
