# __generated__ by Terraform
resource "aws_lb_target_group" "tg-web" {

  name        = "tr-web"
  port        = 80
  protocol    = "HTTP"
  target_type = "instance"
  vpc_id      = "vpc-0bc0c0504858858ce"

  health_check {
    enabled             = true
    healthy_threshold   = 5
    interval            = 30
    matcher             = "200"
    path                = "/"
    port                = "traffic-port"
    protocol            = "HTTP"
    timeout             = 5
    unhealthy_threshold = 2
  }

  # ❌ The below attributes create plan errors, so comment them
  # connection_termination             = null
  # deregistration_delay               = "300"
  # ip_address_type                    = "ipv4"
  # lambda_multi_value_headers_enabled = null
  # load_balancing_algorithm_type      = "round_robin"
  # load_balancing_anomaly_mitigation  = "off"
  # load_balancing_cross_zone_enabled  = "use_load_balancer_configuration"
  # preserve_client_ip                 = null
  # protocol_version                   = "HTTP1"
  # proxy_protocol_v2                  = null
  # slow_start                         = 0
  # target_control_port                = 0

  # stickiness block — optional, comment to avoid drift
  # stickiness {
  #   cookie_duration = 86400
  #   cookie_name     = null
  #   enabled         = false
  #   type            = "lb_cookie"
  # }

  # ❌ Remove these entire blocks (Terraform expects required attributes)
  # target_failover {}
  # target_group_health {}
  # target_health_state {}

  tags = {
    Name = "tr-web"
  }
}
