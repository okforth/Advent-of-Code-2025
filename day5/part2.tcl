#!/usr/bin/env tclsh

set fp [open input.txt]
set data [read $fp]
close $fp

set lines [split $data "\n"]

set ranges {}

set type range
foreach line $lines {
	if {$line eq ""} break
	lappend ranges $line
}

foreach range $ranges {
	set bounds [split $range -]
	lassign $bounds lower upper
	lappend lranges "$lower $upper"
	lappend values $lower $upper
}

set values [lsort -integer -unique $values]
set vlength [llength $values]

proc within_range {value range} {
	lassign $range lower upper
	return [expr {$value >= $lower && $value <= $upper}]
}

proc within_ranges {value ranges} {
	foreach range $ranges {
		if [within_range $value $range] {
			return true
		}
	}
	return false
}

set lower_i 0
set upper_i 1

while true {
	if {$upper_i >= $vlength} break

	set lower [lindex $values $lower_i]
	set upper [lindex $values $upper_i]
	set test [expr {$upper + 1}]

	if [within_ranges $test $lranges] {
		incr upper_i
		continue
	}

	lappend sorted_ranges "$lower $upper"
	set lower_i [expr {$upper_i + 1}]
	set upper_i [expr {$upper_i + 2}]
}

foreach range $sorted_ranges {
	lassign $range lower upper
	incr result [expr {$upper - $lower + 1}]
}

puts "result: $result"
