#!/bin/bash
set -euo pipefail

BASE_URL="https://graspfactory.s3.us-west-2.amazonaws.com"

echo "Which dataset would you like to download & extract?"
echo "1) FrankaPanda (3 parts)"
echo "2) Robotiq (6 parts)"
read -p "Enter 1 or 2: " choice

if [ "$choice" == "1" ]; then
    DATASET="FrankaPanda"
    PARTS=(00 01 02)
elif [ "$choice" == "2" ]; then
    DATASET="robotiq"
    PARTS=(00 01 02 03 04 05)
else
    echo "Invalid choice. Exiting."
    exit 1
fi

echo "Downloading $DATASET parts..."
mkdir -p "$DATASET"
cd "$DATASET"

for p in "${PARTS[@]}"; do
    FILE="${DATASET}.tar.part_${p}"
    echo "Downloading $FILE ..."
    wget -c "${BASE_URL}/${FILE}"
done

echo "Recombining parts in correct order..."
cat $(for p in "${PARTS[@]}"; do echo "${DATASET}.tar.part_${p}"; done) > ${DATASET}.tar

echo "Extracting archive..."
tar -xvf ${DATASET}.tar

echo "Done! Extracted dataset is in: $DATASET/"
