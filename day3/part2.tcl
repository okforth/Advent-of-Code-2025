#!/usr/bin/env tclsh

set fp [open "input.txt" r]
set data [read $fp]
close $fp

proc search {token init limit} {
	set digit 0
	for {set i $init} {$i < $limit} {incr i} {
		set test [string index $token $i]
		if {$test > $digit} {
			set digit $test
			set index $i
		}

	}
	incr index
	return [list $digit $index]
}

set tokens [regexp -all -inline {\S+} $data]
set length [string length [lindex $tokens 0]]

set sum 0

foreach token $tokens {
	set start 0
	set value {}
	for {set i 11} {$i >= 0} {incr i -1} {
		set end [expr {$length - $i}]
		set values [search $token $start $end]
		lassign $values digit start
		append value $digit
	}
	puts $value
	incr sum $value
}

puts "Answer: $sum"
