## Setup

export TF_VAR_cloudflare_api_token="your_token"
export TF_VAR_domain_name="danya.pp.ua"
export TF_VAR_key_name="your_key_name"

terraform init
terraform plan
terraform apply
