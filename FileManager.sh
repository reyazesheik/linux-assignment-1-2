#!/bin/bash

command=$1

case $command in

addDir)
    path=$2
    dirname=$3

    if mkdir "$path/$dirname"
    then
        echo "Directory Created"
    else
        echo "Directory Already Exists"
    fi
    ;;

deleteDir)
    path=$2
    dirname=$3

    if rmdir "$path/$dirname"
    then
        echo "Directory Deleted"
    else
        echo "Directory Not Found or Not Empty"
    fi
    ;;

listAll)
    path=$2

    ls "$path"
    ;;

listFiles)
    path=$2

    for item in "$path"/*
    do
        if [ -f "$item" ]
        then
            basename "$item"
        fi
    done
    ;;

listDirs)
    path=$2

    for item in "$path"/*
    do
        if [ -d "$item" ]
        then
            basename "$item"
        fi
    done
    ;;

addFile)
    path=$2
    filename=$3
    content=$4

    touch "$path/$filename"

    if [ ! -z "$content" ]
    then
        echo "$content" > "$path/$filename"
    fi

    echo "File Created"
    ;;

addContentToFile)
    path=$2
    filename=$3
    content=$4

    echo "$content" >> "$path/$filename"

    echo "Content Added"
    ;;

addContentToFileBegining)
    path=$2
    filename=$3
    content=$4

    tempFile="$path/temp.txt"

    echo "$content" > "$tempFile"

    cat "$path/$filename" >> "$tempFile"

    mv "$tempFile" "$path/$filename"

    echo "Content Added At Beginning"
    ;;

showFileBeginingContent)
    path=$2
    filename=$3
    n=$4

    head -n "$n" "$path/$filename"
    ;;

showFileEndContent)
    path=$2
    filename=$3
    n=$4

    tail -n "$n" "$path/$filename"
    ;;

showFileContentAtLine)
    path=$2
    filename=$3
    line=$4

    head -n "$line" "$path/$filename" | tail -n 1
    ;;

showFileContentForLineRange)
    path=$2
    filename=$3
    start=$4
    end=$5

    head -n "$end" "$path/$filename" | tail -n +"$start"
    ;;

moveFile)
    source=$2
    destination=$3

    mv "$source" "$destination"

    echo "File Moved"
    ;;

copyFile)
    source=$2
    destination=$3

    cp "$source" "$destination"

    echo "File Copied"
    ;;

clearFileContent)
    path=$2
    filename=$3

    > "$path/$filename"

    echo "File Content Cleared"
    ;;

deleteFile)
    path=$2
    filename=$3

    rm "$path/$filename"

    echo "File Deleted"
    ;;

*)
    echo "Invalid Command"
    ;;

esac
