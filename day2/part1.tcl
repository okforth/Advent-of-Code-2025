#!/usr/bin/env tclsh

set fp [open "input.txt" r]
set data [read $fp]
close $fp

set tokens [split $data ,]
set sum 0

foreach token $tokens {
	puts "Testing: $token"

	set ranges [split $token -]
	lassign $ranges low high

	for {set i $low} {$i <= $high} {incr i} {
		set length [string length $i]
		if {$length % 2 != 0} continue;
		set half [expr {$length / 2}]
		set first [string range $i 0 $half-1]
		set last [string range $i $half end]
		set diff [string compare $first $last]
		if {$diff == 0} {incr sum $i}
	}
}

puts "Answer: $sum"
