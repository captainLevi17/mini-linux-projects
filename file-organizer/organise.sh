#!/bin/bash

TITLE="MLSG's File Organiser"
CYAN='\033[1;36m'
BLUE='\033[1;34m'
RED='\033[0;31m'
GREEN='\033[1;32m'
NC='\033[0m'

if [ $# -gt 1 ]
then
echo -e "${RED}Sorry, only one directory at a time please"
echo -e "Exiting now...${NC}"
sleep 1s
exit
fi

echo -e "${CYAN}╔══════════════════════════════════════════════════════════════╗${NC}"
printf "${CYAN}║${BLUE} %-58s ${CYAN}  ║${NC}\n" "$TITLE"
echo -e "${CYAN}╚══════════════════════════════════════════════════════════════╝${NC}"
sleep 0.5s


if [ $1 ]
then
echo "=============================================================="
echo "I see you wanted to organise the $1 directory"
TARGET_DIR=$1
else
echo "=============================================================="
echo "Please type the directory to organise (NO Relative path):"
read TARGET_DIR
fi

sleep 1.2s
echo "=============================================================="
echo "Let me just verify if the directory is valid..."
sleep 1s
if [ -d "$TARGET_DIR" ]
then
	echo "=============================================================="
	echo -e "${GREEN}Great, let's get started!${NC}"
else
	echo "=============================================================="
	echo -e "${RED}Sorry, not a valid directory. Exiting now...${NC}"
	sleep 1.5s
	exit
fi

for file in "$TARGET_DIR"/*
do
	if [ -f "$file" ]
	then
	filename=$(basename "$file")
	ext="${filename##*.}"
	# Create a directory for the extension if it doesn't exist
		if [ -d "$TARGET_DIR/$ext" ]
		then
			mv "$file" "$TARGET_DIR/$ext/"
			echo "Moved $filename to $ext/"
		else
			mkdir -p "$TARGET_DIR/$ext.d"
			mv "$file" "$TARGET_DIR/$ext.d/"
			echo "Moved $filename to $ext.d/"
		fi
	fi
done

echo -e "${GREEN} ALL DONE! ${NC}"
