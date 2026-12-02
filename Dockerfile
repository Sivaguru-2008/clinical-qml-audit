# syntax=docker/dockerfile:1.7
#
# Reviewer reproduction container for:
# "Reported quantum advantages in clinical machine learning do not survive symmetric re-evaluation"
#
# Build:
#   docker build -t clinical-qml-audit .
#
# Run default reviewer demo (CKD symmetric audit + planted-advantage positive control):
#   docker run --rm clinical-qml-audit
#
# Regenerate all tables, figures, manifests, and manuscript drift checks:
#   docker run --rm clinical-qml-audit python reproduce_paper.py

FROM python:3.11-slim

ENV PIP_NO_CACHE_DIR=1 \
    PIP_DISABLE_PIP_VERSION_CHECK=1 \
    PYTHONUNBUFFERED=1 \
    PYTHONDONTWRITEBYTECODE=1 \
    MPLBACKEND=Agg \
    MPLCONFIGDIR=/tmp/matplotlib

RUN apt-get update && apt-get install -y --no-install-recommends \
        make \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

RUN pip install --upgrade pip setuptools wheel \
    && pip install --index-url https://download.pytorch.org/whl/cpu "torch>=2.2,<3"

COPY requirements.txt ./requirements.txt
RUN pip install -r requirements.txt

COPY . /app

# Verify manuscript & artifact drift tests at build time
RUN python -m pytest -q -p no:cacheprovider aura/tests/test_manuscript_tex_numbers.py aura/tests/test_doc_numbers.py

CMD ["make", "reviewer-demo"]
