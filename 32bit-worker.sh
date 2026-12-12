#!/usr/bin/env bash
# Switch an Azure App Service worker to the 32-bit process model.
# This lowers the app service plan to the free tier.
# Replace the placeholder resource group and app name before running it.

# Switch to 32bit worker to downgrade the app service plan to free
az webapp config set --resource-group <ResourceGroup> --name <FunctionAppName> --use-32bit-worker-process true
