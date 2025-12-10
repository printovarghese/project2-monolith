# __generated__ by Terraform
# Please review these resources and move them into your main configuration files.

# __generated__ by Terraform
resource "aws_launch_template" "lt-web" {
  default_version                      = 1
  description                          = "v1"
  disable_api_stop                     = false
  disable_api_termination              = false
  ebs_optimized                        = null
  image_id                             = "ami-02b8269d5e85954ef"
  instance_initiated_shutdown_behavior = null
  instance_type                        = "t2.nano"
  kernel_id                            = null
  key_name                             = "captainamerica"
  name                                 = "lt-web"
  name_prefix                          = null
  ram_disk_id                          = null
  region                               = "ap-south-1"
  #  security_group_names                 = []
  tags                   = {}
  tags_all               = {}
  update_default_version = null
  user_data              = "IyEvYmluL2Jhc2gKYXB0IHVwZGF0ZSAteQphcHQgaW5zdGFsbCAteSBhcGFjaGUyCnN5c3RlbWN0bCBlbmFibGUgYXBhY2hlMgpzeXN0ZW1jdGwgc3RhcnQgYXBhY2hlMgplY2hvICJXZWIgc2VydmVyICQoaG9zdG5hbWUpIiA+IC92YXIvd3d3L2h0bWwvaW5kZXguaHRtbAo="
  vpc_security_group_ids = ["sg-01c427fb4554caefc", "sg-0fd2359357f2bf34b"]
  metadata_options {
    http_endpoint               = "enabled"
    http_protocol_ipv6          = null
    http_put_response_hop_limit = 2
    http_tokens                 = "required"
    instance_metadata_tags      = null
  }
}
