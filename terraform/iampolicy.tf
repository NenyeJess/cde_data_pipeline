#Create IAM policy
data "aws_iam_policy_document" "airflow-access" {
  statement {
    actions   = ["s3:ListBucket"]
    resources = ["arn:aws:s3:::cdebite-raw-data-nenyejessi"]
    effect = "Allow"
  }
  statement {
    actions   = [	"s3:PutObject",
				"s3:GetObject",
				"s3:DeleteObject",
				"s3:PutObjectAcl"]
    resources =  [
				"arn:aws:s3:::cdebite-raw-data-nenyejessi/*"
			]
    effect = "Allow"
  }
}

 resource "aws_iam_policy" "policy" {
   name        = "airflow-databricks-policy"
   description = "My test policy"
  policy = data.aws_iam_policy_document.airflow-access.json
  }

#Create IAM User

resource "aws_iam_role" "airflow_role" {
  name               = "airflow_role"
  assume_role_policy = data.aws_iam_policy_document.airflow-access.json

}


