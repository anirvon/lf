#!/usr/bin/bash
#inspired by https://superuser.com/questions/474334/count-of-files-in-each-sub-directories

#Comment #1: This is sad, but this is all I know about scripting in bash:
#Comment #2: Okay, after looking up a bit more about scripting in bash, it is now a bit better.
#Comment #3: Code is straight-forward. Nothing crazy going on here.

#only change this whenever needed
col_width=40 

#calculate some constants using col_width. Dont change these.
col_width_first=$col_width
table_width=$(( 3*col_width + 7 ))
col_width_2=$(( col_width/2 )) #for last two columns

#check if directory exists. If not, produce error and exit.
if [[ ! -d $1 ]] ; then
  echo "ERROR: Directory $1 does not exist."
  exit 1
fi

#check if sub-directories exists. If not, produce error and exit.
nChildDir="$(ls -l $1 | grep -c ^d)"
if [ "$nChildDir" = "0" ] ; then
  echo "$1 contains no sub-directories."
  exit 2
fi


#check if string length of directory names is longer than 40 characters
chrlen=${#1}
if (( chrlen > $((col_width - 20)) )); then
    col_width_first=$(( chrlen + 30 )) #30 is arbitrary. We assume that most directory names are less than 30 characters. 
	table_width=$(( col_width_first + col_width + 2*col_width_2 +7)) #since we changed width of first column, now we need to adjust the table_width as well
fi

printf "Total size: $(du -sh "$1"| cut -f1)"; printf "\n"
printf "Current date and time: ";date +"%m-%d-%Y %H:%M:%S"
eval printf '_%.0s' {1..$table_width}; printf "\n"
printf "%-${col_width_first}s| %${col_width}s|  %${col_width_2}s| %${col_width_2}s \n" "Directory" "Date and time of last modification" "Size" "Number of files"
eval printf "_%.0s" {1..${col_width_first}}; printf "|"; eval printf '_%.0s' {1..$((col_width+1))}; printf "|";
eval printf '_%.0s' {1..$((col_width_2+2))}; printf "|"; eval printf '_%.0s' {1..$((col_width_2+1))}; printf "\n"

find $1 -maxdepth 1 -mindepth 1 -type d | sort -V | while read dir; do
  size_string="$(du -sh "$dir"| cut -f1)"
  date_string="$(date -r "$dir" "+%m-%d-%Y %H:%M:%S")"
  file_string="$(find "$dir" -type f | wc -l)"
  printf "%-${col_width_first}.${col_width_first}s| %${col_width}s|  %${col_width_2}s| %${col_width_2}s\n" "$dir" "$date_string" "$size_string" "$file_string"
done

eval printf '"\u203e"%.0s' {1..$table_width}; printf "\n" #print overline or "upper-score" heh.