#!/usr/bin/env tclsh

set fp [open "input.txt" r]
set data [read $fp]
close $fp

set tokens [regexp -all -inline {\S+} $data]

set sum 0

proc search {token init limit} {
	set digit 0
	for {set i $init} {$i < $limit} {incr i} {
		set test [string index $token $i]
		if {$test > $digit} {
			set digit $test
			set index $i
		}

	}
	return [list $digit $index]
}

foreach token $tokens {
	puts $token

	set first_digit 0
	set last_digit 0

	set length [string length $token]

	set values [search $token 0 [expr {$length - 1}]]
	lassign $values first_digit first_index

	set last_index [expr {$first_index + 1}]
	set values [search $token $last_index $length]
	lassign $values last_digit last_index

	puts "$first_digit$last_digit ($first_index, $last_index)"
	incr sum $first_digit$last_digit
}

puts $sum
