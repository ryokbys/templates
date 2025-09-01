#!/bin/bash
#
#  Shell script template.
#

function usage {
    cat <<EOF
Template shellscript.

Usage:
    $(basename ${0}) [<options>] ARGUMENT

Options:
    -v     print $(basename ${0}) version.
    -h     print this.
    -s     set some value.
EOF
}

function version {
    echo "$(basename ${0}) revision 241007 "
}

function main() {
    echo "main ${1} ${2}"
}

some_value=1
while getopts "hVs:" opt;
do
    case "$opt" in

        h)
            usage
            exit 0
            ;;

        V)
            version
            exit 0
            ;;

        s)
            some_value="$OPTARG"
            ;;

        \?)
            usage
            exit 1
        ;;
    esac
    shift
done

main  $1 $some_value
