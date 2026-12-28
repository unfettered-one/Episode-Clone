locals {
  lambda_zip_path = var.lambda_zip_path != "" ? var.lambda_zip_path : "${var.service_name}-package.zip"
}

module "episode" {
  source = "github.com/unfettered-one/Infra//core?ref=v1.2.0"

  service_name = var.service_name
  stage        = var.stage
  region       = var.region

  use_container = var.use_container
  use_zip       = var.use_zip
  use_ecr       = false

  lambda_image_uri = var.lambda_image_uri
  lambda_zip_path  = local.lambda_zip_path
  lambda_runtime   = var.lambda_runtime
  lambda_handler   = "episode.main.mangum_handler"

  lambda_execution_policy_arn = aws_iam_policy.lambda_dynamodb_policy.arn
  environment_variables = {
    ENVIRONMENT              = var.stage
    JWT_SECRET_KEY           = data.aws_ssm_parameter.jwt_secret.value
    GEMINI_API_KEY           = data.aws_ssm_parameter.GEMINI_API_KEY.value
    HUGGINGFACEHUB_API_TOKEN = data.aws_ssm_parameter.HUGGINGFACEHUB_API_TOKEN.value
    story_docs_path          = "./${var.service_name}/story_docs"
    vector_db_path           = "./${var.service_name}/vector_db"
    gemini_model_name        = "gemini-2.5-flash"
    base_url                 = data.aws_ssm_parameter.episode_base_url.value
    DYNAMODB_TABLE_NAME      = "${var.service_name}-${var.stage}-story-sessions"
  }

  create_http_api = false
  dynamodb_tables = {
    "${var.service_name}-${var.stage}-story-sessions" = {
      sort_key = true
    }
  }
}
