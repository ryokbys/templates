#!/usr/bin/env python
import os,sys
import numpy as np

__description__="""
Description about this program.
"""

__author__ = "RYO KOBAYASHI"
__version__ = ""

def handle_subcommand(args):
    if args.output:
        output = args.output
    print(f'Output of subcommand is {output}')
    return None

def main():
    import argparse
    # Create arg parser
    parser = argparse.ArgumentParser(description=__description__)

    subparsers = parser.add_subparsers(title="sub-command", dest="command")
    subcommand = subparsers.add_parser('subcommand', help="Subcommand")
    subcommand.add_argument("file1", help="1st-file")
    subcommand.add_argument("-o", "--output",
                         type=str,
                         help="output file name.",
                         default="outfname")
    subcommand.set_defaults(func=handle_subcommand)
    
    
    # Analyze argument
    args = parser.parse_args()

    if args.command is None:
        parser.print_help()
    else:
        args.func(args)
    return None

if __name__ == "__main__":

    main()
