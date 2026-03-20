#!/usr/bin/env tclsh

proc decr arg {
	upvar $arg x
	set x [incr x -1]
}

set fp [open "input.txt" r]
set data [read $fp]
close $fp

set tokens [regexp -all -inline {\S+} $data]

set dial 50 ;# initial position
set password 0

foreach token $tokens {
	set dir [string index $token 0]
	set val [string range $token 1 end]

	if {$dir == "L"} { set neg 0 } else { set neg 1 }

	# this is an inelegant solution
	# however it catches all edge cases
	for {set i $val} {$i > 0 } {decr i} {
		if $neg { decr dial } else { incr dial }
		if {$dial == -1} {set dial 99}
		if {$dial == 100} {set dial 0}
	}

	if {$dial == 0} { incr password }
	
	puts "$token > $dial ($password)"
}
