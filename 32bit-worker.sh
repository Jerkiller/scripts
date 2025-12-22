# Switch to 32bit worker to downgrade the app service plan to free
az webapp config set --resource-group <ResourceGroup> --name <FunctionAppName> --use-32bit-worker-process true
