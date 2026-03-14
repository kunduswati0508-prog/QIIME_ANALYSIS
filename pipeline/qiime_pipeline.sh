#!/bin/bash

# Import data
qiime tools import \
--type 'SampleData[SequencesWithQuality]' \
--input-path manifest.tsv \
--output-path demux-single.qza \
--input-format SingleEndFastqManifestPhred33V2

# DADA2 denoising
qiime dada2 denoise-single \
--i-demultiplexed-seqs demux-single.qza \
--p-trim-left 0 \
--p-trunc-len 150 \
--o-representative-sequences rep-seqs.qza \
--o-table table.qza \
--o-denoising-stats denoising-stats.qza

# Taxonomy classification
qiime feature-classifier classify-sklearn \
--i-classifier silva-138-99-classifier.qza \
--i-reads rep-seqs.qza \
--o-classification taxonomy.qza
