#!/bin/bash

INPUT_FILE="$1"
ENCRYPTED_FILE="$2"
AES_KEY="aes.key"

if [ -z "$INPUT_FILE" ] || [ -z "$ENCRYPTED_FILE" ]; then
        echo "Enter files: $0 <input_file> <output_file>"
       exit 1
fi

openssl enc -aes-256-cbc -pbkdf2 \
        -in "$INPUT_FILE" \
        -out "$ENCRYPTED_FILE" \
        -pass file:"$AES_KEY"

echo "File encrypted"


