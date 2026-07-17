# unix-cheatsheet

- [unix-cheatsheet](#unix-cheatsheet)
  - [UNIX SYSTEM](#unix-system)
    - [display unix processes](#display-unix-processes)
    - [snapshot current process](#snapshot-current-process)
    - [display amount free memory](#display-amount-free-memory)
    - [list processes by RAM used](#list-processes-by-ram-used)
    - [kill process](#kill-process)
    - [list TCP sockets](#list-tcp-sockets)
    - [check OS version](#check-os-version)
    - [leave command running](#leave-command-running)
    - [add alias](#add-alias)
    - [check port in use](#check-port-in-use)
    - [background commands](#background-commands)
  - [DISK SPACES](#disk-spaces)
    - [list disk space](#list-disk-space)
    - [display file size](#display-file-size)
    - [estimate directory size](#estimate-directory-size)
    - [sort all by size in current directory](#sort-all-by-size-in-current-directory)
    - [list file by size in current directory and subdirectory](#list-file-by-size-in-current-directory-and-subdirectory)
  - [GREP](#grep)
    - [grep with no permission denied](#grep-with-no-permission-denied)
    - [search in all files in a directory](#search-in-all-files-in-a-directory)
    - [grep two different word (egrep)](#grep-two-different-word-egrep)
    - [saving grep output to a file](#saving-grep-output-to-a-file)
    - [concatenate grep output to a file](#concatenate-grep-output-to-a-file)
    - [return lines before or after match](#return-lines-before-or-after-match)
    - [grep and return number of matching line](#grep-and-return-number-of-matching-line)
    - [grep and return line number of the string in a file](#grep-and-return-line-number-of-the-string-in-a-file)
  - [FIND](#find)
    - [list file/directory](#list-filedirectory)
    - [list of all txt files in a subdirectory](#list-of-all-txt-files-in-a-subdirectory)
    - [count all file in a directory](#count-all-file-in-a-directory)
    - [list large file](#list-large-file)
    - [list file/directory ordered by name and creation asc](#list-filedirectory-ordered-by-name-and-creation-asc)
    - [search files](#search-files)
  - [LESS](#less)
    - [follow a file](#follow-a-file)
    - [read file with line number](#read-file-with-line-number)
  - [CAT](#cat)
    - [cat file with line numbers](#cat-file-with-line-numbers)
    - [combine files into one](#combine-files-into-one)
  - [SED](#sed)
    - [print n file lines](#print-n-file-lines)
    - [print particular line](#print-particular-line)
    - [delete line](#delete-line)
  - [FILES](#files)
    - [determine file type](#determine-file-type)
    - [display stats of file](#display-stats-of-file)
    - [display info about file's filesystem](#display-info-about-files-filesystem)
    - [show file's owner and group](#show-files-owner-and-group)
    - [checksum files](#checksum-files)
    - [check dependencies](#check-dependencies)
    - [reading inside binary file](#reading-inside-binary-file)
    - [secure copy a file](#secure-copy-a-file)
    - [remove files](#remove-files)
  - [ZIP](#zip)
    - [compress one or more file](#compress-one-or-more-file)
    - [compress more than one file into one archive](#compress-more-than-one-file-into-one-archive)
    - [list content of compressed files](#list-content-of-compressed-files)
    - [decompress archive](#decompress-archive)
  - [VIM](#vim)
    - [open/create/edit file](#opencreateedit-file)
    - [file management](#file-management)
    - [movement](#movement)
    - [insertion](#insertion)
    - [editing](#editing)
  - [CRONTAB](#crontab)
    - [list crontab](#list-crontab)
    - [create/edit crontab](#createedit-crontab)
  - [SWAPFILE](#swapfile)

## UNIX SYSTEM

### display unix processes

```sh
top

htop

# "press M (uppercase) to sort by memory usage"
# "press e (lowercase) to change the memory size's display"
# "press Z (uppercase) for colors"
# "press W (uppercase) to write current settings"
# "press h (lowercase) for help"
# "press q (lowercase) to quit"
```

### snapshot current process

```sh
ps aux
ps -edalf
ps -edalf | grep 'boo'
```

### display amount free memory

```sh
watch "free -h --si"
```

### list processes by RAM used

```sh
echo -e "Memory Usage (MB)\tPID\t\tProcess Name\t\tFull Command"; ps aux | awk '{printf "%8.3f MB\t\t%-10s\t%-20s\t%s\n", $6/1024, $2, $11, $0}' | sort -nr
```

### kill process

```sh
kill -9 $PID
```

### list TCP sockets

```sh
netstat -nlp | grep LISTEN | grep $IP_ADDRESS
```

### check OS version

```sh
egrep "PRETTY_NAME" /etc/os-release
```

### leave command running

```sh
watch -n 5 ls -alf
```

### add alias

```sh
alias ll="ls -alf"
source ~/.bashrc
```

### check port in use

```sh
netstat -tuln

netstat -an | grep :$PORT

lsof -i
```

### background commands

```sh
# run command in background
vi filename.txt &

# check what is in background
jobs

# open what is in background with relative ID
fg $ID
```

## DISK SPACES

### list disk space

```sh
df -Tha --total
```

### display file size

```sh
df -ha --total /path/to/file/filename.txt
```

### estimate directory size

```sh
du -hc /path/to/directory
```

### sort all by size in current directory

```sh
du -sk * 2> /dev/null | sort -rn
```

### list file by size in current directory and subdirectory

```sh
find . -type f -exec du -ah {} + 2>/dev/null | grep -v "/$" | sort -rh | head -160

find /path/to/files/. -type f -exec du -ah {} + 2>/dev/null | grep -v "/$" | sort -rh | head -160
```

## GREP

### grep with no permission denied

```sh
grep "boo" 2>/dev/null
```

### search in all files in a directory

```sh
grep -r "boo"
```

### grep two different word (egrep)

```sh
egrep -w "boo1|boo2" *.txt
```

### saving grep output to a file

```sh
grep "boo" filename.txt > mytext.txt
```

### concatenate grep output to a file

```sh
grep "boo" filename.txt >> mytext.txt
```

### return lines before or after match

```sh
# return 3 line before and after match
grep -C 3 "boo"

# return 3 line before match
grep -B 3 "boo"

# return 3 line after match
grep -A 3 "boo"
```

### grep and return number of matching line

```sh
grep -c "boo" *.txt
```

### grep and return line number of the string in a file

```sh
grep -n "boo" *.txt
```

## FIND

### list file/directory

```sh
# find file
find . -type f

# find directory
find . -type d
```

### list of all txt files in a subdirectory

```sh
find . -name "*.txt" -ls
```

### count all file in a directory

```sh
find . -type f | wc -l
```

### list large file

```sh
find . -type f -size +100m
```

### list file/directory ordered by name and creation asc

```sh
# file
find . -type f -iname "*boo*" 2>/dev/null | sort -n

# directory
find . -type d -iname "*boo*" 2>/dev/null | sort -n
```

### search files

```sh
# display file from 3 days before current date --> wed-thu-fri
start=20250101; end=$(date -d "3 days ago" +%Y%m%d); for (( date=$start; date<=$end; date++ )); do find /path/to/files/* -type f -name "*$date*"; find /path/to/files/* -type f -name "*$date*"; done

# display file from 5 days before current date --> mon-tue
start=20250101; end=$(date -d "5 days ago" +%Y%m%d); for (( date=$start; date<=$end; date++ )); do find /path/to/files/* -type f -name "*$date*"; find /path/to/files/* -type f -name "*$date*"; done
```

## LESS

### follow a file

```sh
less +F filename.txt

tail -f filename .txt
```

### read file with line number

```sh
less -N filename.txt

less +N 50 filename.txt
```

## CAT

### cat file with line numbers

```sh
cat -n filename.txt
```

### combine files into one

```sh
cat filename* > /path/to/file/combined.txt
```

## SED

### print n file lines

```sh
sed -n "10,33p" filename.txt
```

### print particular line

```sh
sed -n -e "123p" filename.txt
```

### delete line

```sh
# delete single line
sed -i "267d" filename.txt

# delete multiple line
sed -i "5d;6d;8d" filename.txt

# delete range of line
sed -i "1,5d" filename.txt

# remove lines with string
sed "boo" filename.txt
```

## FILES

### determine file type

```sh
file /path/to/file/filename.txt
```

### display stats of file

```sh
stat filename.txt
```

### display info about file's filesystem

```sh
stat -f filename.txt
```

### show file's owner and group

```sh
stat --format="%U %G %n"
```

### checksum files

```sh
cksum filename.txt
```

### check dependencies

```sh
ldd filename.txt
```

### reading inside binary file

```sh
strings filename
```

### secure copy a file

```sh
scp -pr filename.txt /path/to/file/filename.txt
```

### remove files

```sh
# remove file from 3 days before current date --> wed-thu-fri
start=20260101; end=$(date -d "3 days ago" +%Y%m%d); for (( date=$start; date<=$end; date++ )); do find /path/to/files/* -type f -name "*$date*" -exec rm {} \;; find /path/to/files/* -type d -name "*$date*" -exec rm -r {} \;; done 2>/dev/null

# remove file from 5 days before current date --> mon-tue
start=20260101; end=$(date -d "5 days ago" +%Y%m%d); for (( date=$start; date<=$end; date++ )); do find /path/to/files/* -type f -name "*$date*" -exec rm {} \;; find /path/to/files/* -type d -name "*$date*" -exec rm -r {} \;; done 2>/dev/null
```

## ZIP

### compress one or more file

```sh
# gzip
gzip filename.txt

# gzip to another directory
gzip filename.txt /path/to/file/filename.txt.gz

# zip
zip filename.zip filename.txt

# automation gzip
find -name "*filename.txt.[0-9]*" -exec gzip -v {} \;
```

### compress more than one file into one archive

```sh
tar -zcvf filename.tgz *.txt
```

### list content of compressed files

```sh
# gzip
gzip -l filename.gz

# zip
unzip -l filename.zip

# tar
tar -ztvf filename.tgz

# cat
zcat filename.gz

# grep
gzip -d -c filename.gz | grep "boo"
```

### decompress archive

```sh
# gzip
gunzip filename.gz

gzip -d filename.gz

# zip
unzip filename.zip

# zip to other directory
unzip filename.zip -d /path/to/file/directory

# tar
tar -zxvf filename.tgz
```

## VIM

### open/create/edit file

```sh
vi filename.txt
```

### file management

| DESCR                       | COMMAND         |
|-----------------------------|-----------------|
| reload file                 | `:e`            |
| quit                        | `:q`            |
| quit without saving changes | `:q!`           |
| write file                  | `:w`            |
| write new file              | `:w {filename}` |
| write and exit              | `:x`            |

### movement

| DESCR                          | COMMAND|
|--------------------------------|--------|
| next start word                | `w`    |
| next start whitespace word     | `W`    |
| next end word                  | `e`    |
| next end whitespace word       | `E`    |
| previous start word            | `b`    |
| previous start whitespace word | `B`    |
| start line                     | `0`    |
| end line                       | `$`    |
| last file line                 | `G`    |

### insertion

| DESCR                 | COMMAND               |
|-----------------------|-----------------------|
| enter insert mode     | `[INSERT]`            |
| exit insert mode      | `[ESC]` or `[Ctrl+C]` |
| insert after cursor   | `a`                   |
| insert end line       | `A`                   |
| insert before cursor  | `i`                   |
| insert begin line     | `I`                   |
| new line under cursor | `o`                   |
| new line above cursor | `O`                   |
| enter replacing mode  | `R`                   |

### editing

| DESCR                       | COMMAND           |
|-----------------------------|-------------------|
| undo                        | `u`               |
| copy a line                 | `yy`              |
| copy line that moves over   | `y[motion]`       |
| past after cursor           | `p`               |
| past before cursor          | `P`               |
| delete a character          | `[Del]`           |
| delete line                 | `dd`              |
| delete text that moves over | `d[motion]`       |

## CRONTAB

### list crontab

```sh
crontab -l
```

### create/edit crontab

```sh
crontab -e
```

## SWAPFILE

```sh
# check swapfile usage
swapon --show
free -h

# turn off swap
sudo swapoff /swapfile

# remove old swapfile
sudo rm -f /swapfile

# create new, smaller swapfile (e.g.: 4GB)
sudo fallocate -l 4G /swapfile
# if fallcoate doesn't work
sudo dd if=/dev/zero of=/swapfile bs=1M count=4096

# set correct permission
sudo chmod 600 /swapfile

# format as swap
sudo mkswap /swapfile

# enable it
sudo swapon /swapfile

# check that 
/etc/fstab
#contains
/swapfile none swap sw 0 0
# or
/swapfile swap swap sw 0 0
```
