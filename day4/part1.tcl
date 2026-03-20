#!/usr/bin/env tclsh

set fp [open input.txt r]
set data [read $fp]
close $fp

puts $data

set lines [lrange [split $data \n] 0 end-1]
set rows [llength $lines]
set cols [string length [lindex $lines 0]]

set cells {
	{-1 -1} {-1 0} {-1 1}
	{ 0 -1}        { 0 1}
	{ 1 -1} { 1 0} { 1 1}
}

proc neighbors {ox oy} {
	global rows
	global cols
	global cells

	set foo {}

	foreach cell $cells {
		set dx [lindex $cell 0]
		set dy [lindex $cell 1]

		set x [expr {$ox + $dx}]
		set y [expr {$oy + $dy}]

		if {
			$x < 0 ||
			$y < 0 ||
			$x >= $cols ||
			$y >= $rows
		} {
			continue
		}

		lappend foo "$x $y"
	}

	return $foo
}

proc fetch {x y} {
	global lines
	set line [lindex $lines $y]
	set char [string index $line $x]
	return $char
}

proc count coords {
	set u 0

	foreach coord $coords {
		set x [lindex $coord 0]
		set y [lindex $coord 1]
		set char [fetch $x $y]
		if {$char eq "@"} {
			incr u
		}
	}

	return $u
}

set result 0

for {set y 0} {$y < $rows} {incr y} {
	for {set x 0} {$x < $cols} {incr x} {
		set origin [fetch $x $y]
		if {$origin eq "@"} {
			set coords [neighbors $x $y]
			set u [count $coords]
			if {$u < 4} {
				incr result
				puts -nonewline x
			} else {
				puts -nonewline @
			}
		} else {
			puts -nonewline .
		}
	}
	puts ""
}

puts "result: $result"
