#!/usr/bin/env python
import os,sys
import numpy as np

__description__="""
Description about this program.
"""

__author__ = "RYO KOBAYASHI"
__version__ = ""

def main():
    import argparse
    # Create arg parser
    parser = argparse.ArgumentParser(description=__description__)
    # Necessary argument
    parser.add_argument("filename", help="Input file name.")
    # Optional argument
    parser.add_argument("-v", "--verbose", action="store_true",
                        help="Verbose output.")
    parser.add_argument("-o", "--output", help="Output file name.")
    parser.add_argument("-r", "--rcut", help="Cutoff radius. (default: %(default)s)",
                        default=5.0)
    # Analyze argument
    args = parser.parse_args()
    # Use argument hereafter
    print(f"Input file: {args.filename}")
    if args.verbose:
        print("Verbose mode on.")
    if args.output:
        print(f"Output file: {args.output}")
    print(f'Cutoff radius: {float(args.rcut)}  {type(args.rcut)}')

if __name__ == "__main__":

    main()
