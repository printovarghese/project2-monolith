# __generated__ by Terraform
# Please review these resources and move them into your main configuration files.

# __generated__ by Terraform
resource "aws_autoscaling_group" "web_asg" {
  availability_zones               = ["ap-south-1a", "ap-south-1b"]
  capacity_rebalance               = false
  context                          = null
  default_cooldown                 = 300
  default_instance_warmup          = 0
  desired_capacity                 = 2
  desired_capacity_type            = null
  enabled_metrics                  = []
  force_delete                     = null
  force_delete_warm_pool           = null
  health_check_grace_period        = 300
  health_check_type                = "EC2"
  ignore_failed_scaling_activities = null
  launch_configuration             = null
  load_balancers                   = []
  max_instance_lifetime            = 0
  max_size                         = 4
  metrics_granularity              = "1Minute"
  min_elb_capacity                 = null
  min_size                         = 2
  name                             = "asg-web"
  name_prefix                      = null
  placement_group                  = null
  protect_from_scale_in            = false
  region                           = "ap-south-1"
  service_linked_role_arn          = "arn:aws:iam::079485644222:role/aws-service-role/autoscaling.amazonaws.com/AWSServiceRoleForAutoScaling"
  suspended_processes              = []
  target_group_arns                = []
  termination_policies             = []
  #  vpc_zone_identifier              = ["subnet-02bc9ed1b4a619eaa", "subnet-08aa2f2163465283f"]
  wait_for_capacity_timeout = null
  wait_for_elb_capacity     = null
  availability_zone_distribution {
    capacity_distribution_strategy = "balanced-best-effort"
  }
  capacity_reservation_specification {
    capacity_reservation_preference = "default"
  }
  launch_template {
    id = "lt-089b5cd83c7f414da"
    #    name    = "lt-web"
    version = "$Default"
  }
}
