#!/bin/bash

set -e

cd /home/runner/actions-runner

REPO_URL=https://github.com/smeeton1/qcempy
while IFS= read -r line; do
    RUNNER_TOKEN=$line
done < "token"

if [ ! -f .runner ]; then

    echo "Registering GitHub Actions runner..."

    ./config.sh \
        --url "$REPO_URL" \
        --token "$RUNNER_TOKEN" \
        --name "$RUNNER_NAME" \
        --labels "$RUNNER_LABELS" \
        --work _work \
        --unattended \
        --replace
fi

echo "Starting GitHub Actions runner..."

exec ./run.sh

