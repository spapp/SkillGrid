#!/usr/bin/env python3
"""Backward-compatible wrapper. Prefer: python3 tool/build_course.py --course flutter"""
import os
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
if __name__ == '__main__':
    sys.exit(subprocess.call([sys.executable, os.path.join(HERE, 'build_course.py'), '--course', 'flutter']))