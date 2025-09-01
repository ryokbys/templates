#!/usr/bin/env python
"""
Test code

Usage:
  python_test.py [options]

Options:
  -h, --help  Show this message and exit.
"""
from __future__ import print_function

import os,sys
from docopt import docopt
import numpy as np
import unittest

__author__ = "RYO KOBAYASHI"
__version__ = ""

class TestNN(unittest.TestCase):

    def setUp(self):
        self._obj = hoge

    def test_hoge(self):
        self.assertEqual(self._obj.someFunc(),someValue)

    def dearDown(self):
        self._obj.finalize()
        

if __name__ == "__main__":

    args = docopt(__doc__)

    unittest.main()
    
