module "eks" {
  # eks 모듈에서 사용할 변수 정의
  source          = "./modules/eks-cluster"
  cluster_name    = "curry-cluster"
  cluster_version = "1.31"
  vpc_id          = "vpc-06245c146436e000e"

  private_subnets = ["subnet-012684f688b662589", "subnet-024e162e5672173fa"]
  public_subnets  = ["subnet-0467fe229fdde3015", "subnet-0ec8c91d56e0442b1"]
}
