#!/bin/bash
# Copy the nightly database and Popolo JSON dumps to the media bucket,
# which is where the links on /help/api point.

set -euf -o pipefail

for dir in dumps popolo_json; do
    aws s3 sync --cache-control max-age=3600 --exclude 'tmp*' \
        "/data/media_root/${dir}/" "s3://${AWS_STORAGE_BUCKET_NAME}/${dir}/"
done
