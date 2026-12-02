"""Single source of truth for where the manuscript sources live.

Resolution order: $AURA_MANUSCRIPT_DIR; else ``<repo>/manuscript``.
"""
from __future__ import annotations

import os
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]


def manuscript_dir() -> Path:
    env = os.environ.get("AURA_MANUSCRIPT_DIR")
    if env:
        return Path(env)
    return ROOT / "manuscript"


MS = manuscript_dir()
MIRROR = ROOT / "manuscript"
