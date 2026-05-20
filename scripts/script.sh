# #!/bin/bash

# ENV=$1

# if [[ -z "$ENV" ]]; then
#   echo "Usage: ./script.sh <dev|stage|prod>"
#   exit 1
# fi

# LOCATION="centralus"

# RESOURCE_GROUP_NAME="AZURE-CICD-RG-${ENV^^}"
# STORAGE_ACCOUNT_NAME="tf${ENV}statebackend"
# CONTAINER_NAME="tfstate"

# echo "Creating resources for environment: $ENV"

# # Create resource group
# az group create \
#   --name "$RESOURCE_GROUP_NAME" \
#   --location "$LOCATION"

# # Create storage account
# az storage account create \
#   --resource-group "$RESOURCE_GROUP_NAME" \
#   --name "$STORAGE_ACCOUNT_NAME" \
#   --sku Standard_LRS \
#   --encryption-services blob

# # Get storage account key
# ACCOUNT_KEY=$(az storage account keys list \
#   --resource-group "$RESOURCE_GROUP_NAME" \
#   --account-name "$STORAGE_ACCOUNT_NAME" \
#   --query "[0].value" \
#   --output tsv)

# # Create container
# az storage container create \
#   --name "$CONTAINER_NAME" \
#   --account-name "$STORAGE_ACCOUNT_NAME" \
#   --account-key "$ACCOUNT_KEY"

# echo "Completed successfully for $ENV"


#!/bin/bash

## Usage ---------------
# ./script.sh dev
# ./script.sh staging
# ./script.sh prod



ENV=$1

if [[ -z "$ENV" ]]; then
  echo "Usage: ./script.sh <dev|staging|prod>"
  exit 1
fi

LOCATION="centralus"

RESOURCE_GROUP_NAME="AZURE-TF-STATE-RG-${ENV^^}"
STORAGE_ACCOUNT_NAME="tf${ENV}statebackend"
CONTAINER_NAME="tfstate"

echo "Creating resources for environment: $ENV"

# -----------------------------
# Create Resource Group
# -----------------------------
az group create \
  --name "$RESOURCE_GROUP_NAME" \
  --location "$LOCATION"

# -----------------------------
# Create Storage Account
# -----------------------------
az storage account create \
  --resource-group "$RESOURCE_GROUP_NAME" \
  --name "$STORAGE_ACCOUNT_NAME" \
  --sku Standard_LRS \
  --encryption-services blob

# -----------------------------
# Enable Blob Versioning
# -----------------------------
echo "Enabling Blob Versioning..."

az storage account blob-service-properties update \
  --account-name "$STORAGE_ACCOUNT_NAME" \
  --resource-group "$RESOURCE_GROUP_NAME" \
  --enable-versioning true

# -----------------------------
# Get storage account key
# -----------------------------
ACCOUNT_KEY=$(az storage account keys list \
  --resource-group "$RESOURCE_GROUP_NAME" \
  --account-name "$STORAGE_ACCOUNT_NAME" \
  --query "[0].value" \
  --output tsv)

# -----------------------------
# Create container
# -----------------------------
az storage container create \
  --name "$CONTAINER_NAME" \
  --account-name "$STORAGE_ACCOUNT_NAME" \
  --account-key "$ACCOUNT_KEY"

echo "Completed successfully for $ENV"

echo "Resource Group = $RESOURCE_GROUP_NAME"

echo "Storage account = $STORAGE_ACCOUNT_NAME"

echo "Container name = $CONTAINER_NAME"
