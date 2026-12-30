clear
$attempts = 0
$password = "abc123"
write-host "@hollowaytech on GitHub" -foregroundcolor cyan
write-host "!!!FIND MY FLAG!!!`n`n" -foregroundcolor cyan
write-host "Enter password to gain administrator access: " -foregroundcolor yellow -nonewline
$passinput = read-host
while ($passinput -ne $password -and $attempts -lt 9) {
	write-host "Incorrect" -foregroundcolor red -nonewline
	write-host ", try again: " -foregroundcolor yellow
	$passinput = read-host
	$attempts++
}
if ($attempts -eq 9) {
	clear
	write-host "Administrator access denied, terminating program...`n" -foregroundcolor red
	exit
}
write-host "`nCorrect" -foregroundcolor green -nonewline
write-host ", administrator access granted.`n" -foregroundcolor yellow
write-host "ADMIN COMMANDS" -foregroundcolor yellow
write-host "c - clear" -foregroundcolor yellow
write-host "ls - see contents of area" -foregroundcolor yellow
write-host "make - make 'secret' directory with 'secret' file" -foregroundcolor yellow
write-host "nettest - test connection of an IP or domain" -foregroundcolor yellow
write-host "e - exits script" -foregroundcolor yellow
write-host "enter - attempt to enter flag to get 'secret' message" -foregroundcolor yellow
write-host "nav - navigates to 'secret' directory if it exists and reads contents" -foregroundcolor yellow
write-host "rm - prompts to remove 'secret' directory`n" -foregroundcolor yellow
write-host "Input> " -nonewline
$cmdinput = read-host
while ($cmdinput -ne "e") {
	if ($cmdinput -eq "c") {
		clear
		write-host "ADMIN COMMANDS" -foregroundcolor yellow
		write-host "c - clear" -foregroundcolor yellow
		write-host "ls - see contents of area" -foregroundcolor yellow
		write-host "make - make 'secret' directory with 'secret' file" -foregroundcolor yellow
		write-host "nettest - test connection of an IP or domain" -foregroundcolor yellow
		write-host "e - exits script" -foregroundcolor yellow
		write-host "enter - attempt to enter flag to get 'secret' message" -foregroundcolor yellow
		write-host "nav - navigates to 'secret' directory if it exists and reads contents" -foregroundcolor yellow
		write-host "rm - prompts to remove 'secret' directory`n" -foregroundcolor yellow
	}
	elseif ($cmdinput -eq "ls") {
		ls
	}
	elseif ($cmdinput -eq "make") {
		mkdir Secret
		cd Secret
		"FLAG: FLAG{I_AM_HACKER}" | out-file dontlook.txt
		cd ..
	}
	elseif ($cmdinput -eq "nettest") {
		write-host "Enter IP: " -foregroundcolor yellow -nonewline
		$ip = read-host
		ping $ip
	}
	elseif ($cmdinput -eq "enter") {
		write-host "Enter flag: " -foregroundcolor yellow -nonewline
		$flag = read-host
		if ($flag -eq "FLAG{I_AM_HACKER}") {
			write-host "`n!!!CORRECT!!!" -foregroundcolor green
			write-host "Secret message:" -foregroundcolor green
			write-host "You are so smart :O" -foregroundcolor green
			exit
		}
		else {
			write-host "!!!INCORRECT!!!" -foregroundcolor red
		}
	}
	elseif ($cmdinput -eq "nav") {
		cd Secret
		$text = get-content dontlook.txt
		write-host "Content: $text" -foregroundcolor yellow
		cd ..
	}
	elseif ($cmdinput -eq "rm") {
		rm Secret
	}
	else {
		write-host "Invalid input" -foregroundcolor red
	}
	write-host "`nInput> " -nonewline
	$cmdinput = read-host
}
clear
write-host "Script terminated." -foregroundcolor red
