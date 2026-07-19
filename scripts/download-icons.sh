#!/bin/bash

# Download official technology icons/logos
# This script downloads SVG icons from official sources and CDNs

set -e

ICONS_DIR="$(dirname "$0")/../assets/icons"
mkdir -p "$ICONS_DIR"/{cloud,infrastructure,devops,monitoring,security,programming,ai-ml}

echo "Downloading technology icons..."

# Function to download and save icon
download_icon() {
    local url="$1"
    local output="$2"
    echo "Downloading: $output"
    curl -sL "$url" -o "$output"
}

# Cloud icons
download_icon "https://cdn.simpleicons.org/amazonaws/FF9900" "$ICONS_DIR/cloud/aws.svg"
download_icon "https://cdn.simpleicons.org/googlecloud/4285F4" "$ICONS_DIR/cloud/gcp.svg"
download_icon "https://cdn.simpleicons.org/amazonec2/FF9900" "$ICONS_DIR/cloud/ec2.svg"
download_icon "https://cdn.simpleicons.org/amazoneks/FF9900" "$ICONS_DIR/cloud/eks.svg"
download_icon "https://cdn.simpleicons.org/awslambda/FF9900" "$ICONS_DIR/cloud/lambda.svg"
download_icon "https://cdn.simpleicons.org/amazons3/569A31" "$ICONS_DIR/cloud/s3.svg"
download_icon "https://cdn.simpleicons.org/amazonrds/527FFF" "$ICONS_DIR/cloud/rds.svg"

# Infrastructure icons
download_icon "https://cdn.simpleicons.org/kubernetes/326CE5" "$ICONS_DIR/infrastructure/kubernetes.svg"
download_icon "https://cdn.simpleicons.org/docker/2496ED" "$ICONS_DIR/infrastructure/docker.svg"
download_icon "https://cdn.simpleicons.org/terraform/7B42BC" "$ICONS_DIR/infrastructure/terraform.svg"
download_icon "https://cdn.simpleicons.org/helm/0F1689" "$ICONS_DIR/infrastructure/helm.svg"
download_icon "https://cdn.simpleicons.org/linux/FCC624" "$ICONS_DIR/infrastructure/linux.svg"
download_icon "https://cdn.simpleicons.org/ansible/EE0000" "$ICONS_DIR/infrastructure/ansible.svg"

# DevOps icons
download_icon "https://cdn.simpleicons.org/githubactions/2088FF" "$ICONS_DIR/devops/github-actions.svg"
download_icon "https://cdn.simpleicons.org/git/F05032" "$ICONS_DIR/devops/git.svg"
download_icon "https://cdn.simpleicons.org/jenkins/D24939" "$ICONS_DIR/devops/jenkins.svg"
download_icon "https://cdn.simpleicons.org/argo/EF7B4D" "$ICONS_DIR/devops/argocd.svg"
download_icon "https://cdn.simpleicons.org/gitlab/FC6D26" "$ICONS_DIR/devops/gitlab.svg"

# Monitoring icons
download_icon "https://cdn.simpleicons.org/prometheus/E6522C" "$ICONS_DIR/monitoring/prometheus.svg"
download_icon "https://cdn.simpleicons.org/grafana/F46800" "$ICONS_DIR/monitoring/grafana.svg"
download_icon "https://cdn.simpleicons.org/elastic/005571" "$ICONS_DIR/monitoring/elasticsearch.svg"
download_icon "https://cdn.simpleicons.org/kibana/005571" "$ICONS_DIR/monitoring/kibana.svg"

# Security icons
download_icon "https://cdn.simpleicons.org/amazoniam/DD344C" "$ICONS_DIR/security/iam.svg"
download_icon "https://cdn.simpleicons.org/vault/000000" "$ICONS_DIR/security/vault.svg"

# Programming icons
download_icon "https://cdn.simpleicons.org/python/3776AB" "$ICONS_DIR/programming/python.svg"
download_icon "https://cdn.simpleicons.org/gnubash/4EAA25" "$ICONS_DIR/programming/bash.svg"
download_icon "https://cdn.simpleicons.org/javascript/F7DF1E" "$ICONS_DIR/programming/javascript.svg"
download_icon "https://cdn.simpleicons.org/postgresql/4169E1" "$ICONS_DIR/programming/sql.svg"
download_icon "https://cdn.simpleicons.org/yaml/CB171E" "$ICONS_DIR/programming/yaml.svg"

# AI/ML Infrastructure icons
download_icon "https://cdn.simpleicons.org/amazonsagemaker/FF9900" "$ICONS_DIR/ai-ml/sagemaker.svg"

echo "✓ All icons downloaded successfully!"
echo "Icons saved to: $ICONS_DIR"
