#!/bin/bash

# Cleanup script to remove generated files and directories


BUCKET="my-upload-bucket"
FILE="notes.txt"

echo "Deleting $FILE from $BUCKET..."

aws --endpoint-url=http://localhost:4566 \
s3 rm s3://$BUCKET/$FILE

echo "Cleanup completed"
