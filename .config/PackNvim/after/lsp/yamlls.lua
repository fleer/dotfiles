return {
  settings = {
    yaml = {
      schemaStore = {
        url = "https://www.schemastore.org/api/json/catalog.json",
        enable = true,
      },
      schemas = {
        ["https://raw.githubusercontent.com/instrumenta/kubernetes-json-schema/master/master-standalone-strict/all.json"] = "*-k8s.yaml",
        ["https://raw.githubusercontent.com/bitol-io/open-data-contract-standard/main/schema/odcs-json-schema-latest.json"] = "datacontract.yaml",
        ["https://json.schemastore.org/github-workflow.json"] = "/.github/workflows/*",
        ["https://raw.githubusercontent.com/argoproj/argo-workflows/master/api/jsonschema/schema.json"] = "/Workflow/*",
        ["https://azuremlschemas.azureedge.net/latest/MLTable.schema.json"] = "MLTable",
      },
      schemaDownload = { enable = true },
      validate = true,
      redhat = {
        telemetry = {
          enabled = false,
        },
      },
    },
  },
}
