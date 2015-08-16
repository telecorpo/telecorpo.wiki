#!/bin/sh

seqdiag seq1.diag -o images/seq1.png
seqdiag seq2.diag -o images/seq2.png

montage -mode concatenate -tile x1 images/seq1.png images/seq2.png \
    images/diagram1.png
