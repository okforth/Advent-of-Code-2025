#!/usr/bin/env tclsh

set fp [open input.txt]
set data [read $fp]
close $fp

set lines [split $data "\n"]

set ranges {}
set values {}

set type range
foreach line $lines {
	if {$line eq ""} {set type value; continue}
	if {$type eq "range"} {lappend ranges $line; continue}
	lappend values $line
}

set lranges {} 
foreach range $ranges {
	set bounds [split $range -]
	set lower [lindex $bounds 0]
	set upper [lindex $bounds 1]
	lappend lranges "$lower $upper"
}

set fresh 0
foreach value $values {
	foreach range $lranges {
		set lower [lindex $range 0]
		set upper [lindex $range 1]
		if {$value >= $lower && $value <= $upper} {incr fresh; break}
	}
}

puts $fresh
