# <block> <params>{
#   args
# }

resource "local_file" "my_file" {
  filename = "automate.txt"
  content  = "learning terraform"
}
