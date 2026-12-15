#!/usr/bin/env python3
"""Backward-compatible wrapper. Prefer: python3 tool/check_samples.py --course flutter"""
import os
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
if __name__ == '__main__':
    sys.exit(subprocess.call([sys.executable, os.path.join(HERE, 'check_samples.py'), '--course', 'flutter']))