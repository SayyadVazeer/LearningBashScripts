#! /bin/bash

VAR="Hello"

my_function() {
	echo "Inside function: $VAR"
	local VAR="Bye"
	echo "$VAR"
}

echo "$VAR"
my_function
