#!/bin/bash

accessions=(
NC_004003.1
NC_004002.1
KX764643.1
KX764645.1
KX764644.1
MW435866.1
MN636843.1
KX683219.1
NC_003027.1
KX894508.1
MH893760.2
MN642592.1
AF409137.1
MT007950.1
)

FA_FILE="refseqs.fasta"
META_FILE="refseqs_metadata.tsv"

rm -f "$FA_FILE" "$META_FILE"
echo -e "Accession\tOrganism\tCountry\tCollectionDate\tLength" > "$META_FILE"

for acc in "${accessions[@]}"; do
    echo "[+] Downloading FASTA for $acc"
    curl -s \
      "https://eutils.ncbi.nlm.nih.gov/entrez/eutils/efetch.fcgi?db=nucleotide&id=${acc}&rettype=fasta&retmode=text" \
      >> "$FA_FILE"

    echo "[+] Fetching metadata for $acc"
    curl -s \
      "https://eutils.ncbi.nlm.nih.gov/entrez/eutils/esummary.fcgi?db=nucleotide&id=${acc}&retmode=json" \
      | jq -r '.result | to_entries[]
          | select(.key!="uids")
          | [.value.accessionversion,
             .value.organism,
             (.value.country // "NA"),
             (.value.collectiondate // "NA"),
             .value.slen] | @tsv' \
      >> "$META_FILE"
done

echo "Done. FASTA → $FA_FILE, metadata → $META_FILE"
