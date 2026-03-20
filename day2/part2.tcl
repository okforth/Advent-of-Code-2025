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
		if {[regexp {^(.+)\1+$} $i]} {incr sum $i}
	}
}

puts "Answer: $sum"
