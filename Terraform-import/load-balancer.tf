# __generated__ by Terraform
# Please review these resources and move them into your main configuration files.

# __generated__ by Terraform
resource "aws_lb" "alb-web" {
  client_keep_alive                = 3600
  desync_mitigation_mode           = "defensive"
  enable_cross_zone_load_balancing = true
  enable_deletion_protection       = false
  enable_http2                     = true
  idle_timeout                     = 60
  internal                         = false
  ip_address_type                  = "ipv4"
  load_balancer_type               = "application"
  name                             = "alb-web"
  xff_header_processing_mode       = "append"

  # Not required / computed → comment
  # customer_owned_ipv4_pool                                     = null
  # dns_record_client_routing_policy                             = null
  # drop_invalid_header_fields                                   = false
  # enable_tls_version_and_cipher_suite_headers                  = false
  # enable_waf_fail_open                                         = false
  # enable_xff_client_port                                       = false
  # enable_zonal_shift                                           = false
  # enforce_security_group_inbound_rules_on_private_link_traffic = null
  # name_prefix                                                  = null
  # preserve_host_header                                         = false
  # region                                                       = "ap-south-1"
  # secondary_ips_auto_assigned_per_subnet                       = null
  # tags_all                                                     = {}

  # Hardcoded SG → use Terraform reference
  # security_groups = ["sg-05785d1a5ea3f7867"]
  security_groups = [
    aws_security_group.sg_alb.id
  ]

  # Hardcoded subnets → use Terraform references
  # subnets = ["subnet-02b12f8e8207d17e0", "subnet-0604fc3137d2eb710"]
  subnets = [
    aws_subnet.public-web-a.id,
    aws_subnet.public-web-b.id,
  ]

  tags = {
    Name = "alb-web"
  }

  # Logs are fine like this (disabled)
  access_logs {
    bucket  = ""
    enabled = false
    prefix  = null
  }

  connection_logs {
    bucket  = ""
    enabled = false
    prefix  = null
  }

  health_check_logs {
    bucket  = ""
    enabled = false
    prefix  = null
  }

  # ❌ This caused the error: you can't have both subnet_mapping and subnets
  # subnet_mapping {
  #   allocation_id        = null
  #   ipv6_address         = null
  #   private_ipv4_address = null
  #   subnet_id            = "subnet-02b12f8e8207d17e0"
  # }
  # subnet_mapping {
  #   allocation_id        = null
  #   ipv6_address         = null
  #   private_ipv4_address = null
  #   subnet_id            = "subnet-0604fc3137d2eb710"
  # }
}
