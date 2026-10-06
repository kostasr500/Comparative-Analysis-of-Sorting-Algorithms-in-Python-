#!/bin/bash

# Δημιουργούμε τον φάκελο για τα αποτελέσματα (ή χρησιμοποιούμε τον υπάρχοντα)
mkdir -p results_output

# Ψάχνουμε ΜΟΝΟ μέσα στον υπο-φάκελο INPUT_ALL
for filepath in INPUT_ALL/*.csv; do
    
    # Έλεγχος σε περίπτωση που ο φάκελος είναι άδειος
    if [ ! -e "$filepath" ]; then
        echo "Δεν βρέθηκαν αρχεία .csv στον φάκελο INPUT_ALL."
        break
    fi

    # Απομονώνουμε μόνο το όνομα του αρχείου (π.χ. από INPUT_ALL/test.csv κρατάμε το test.csv)
    filename=$(basename "$filepath")

    echo "=========================================="
    echo "Ξεκινάει η εκτέλεση για το αρχείο: $filename"
    echo "=========================================="
    
    # Καθαρίζουμε τυχόν προηγούμενο προσωρινό αρχείο αποτελεσμάτων
    rm -f results.csv 
    
    # Τρέχουμε το python script. 
    # ΠΡΟΣΟΧΗ: Περνάμε όλο το διαδρομή ($filepath) στην python για να βρει το αρχείο!
    printf "%s\n99\n00\n" "$filepath" | python3 -u sort.py
    
    # Μεταφέρουμε το results.csv στον φάκελο εξόδου, βάζοντας το "results_" μπροστά στο καθαρό όνομα
    if [ -f results.csv ]; then
        mv results.csv "results_output/results_${filename}"
        echo "--> Έτοιμο! Τα αποτελέσματα είναι στο: results_output/results_${filename}"
    fi
    
    # ΠΑΥΣΗ 10 δευτερολέπτων για να μην πέσει η απόδοση του επεξεργαστή (Thermal Throttling)
    echo "Αναμονή 1 δευτερολέπτων για να 'ξεκουραστεί' ο επεξεργαστής (Cool down)..."
    sleep 1
    echo ""
done

echo "Όλα τα αρχεία από το INPUT_ALL επεξεργάστηκαν με επιτυχία!"