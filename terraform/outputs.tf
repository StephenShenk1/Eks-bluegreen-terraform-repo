output "alb_arn" {
  value = aws_lb.alb.arn
}

output "alb_dns" {
  value = aws_lb.alb.dns_name
}

output "tg_blue_arn" {
  value = aws_lb_target_group.tg_blue.arn
}

output "tg_green_arn" {
  value = aws_lb_target_group.tg_green.arn
}

output "listener_arn" {
  value = aws_lb_listener.http_listener.arn
}
