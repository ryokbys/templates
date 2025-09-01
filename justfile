host := `uname`

default:
  @just --list

hello:
	@echo "Hello, world!"

# Help message for this task.
say-hello HOGE:
	@echo "Hello, {{HOGE}} from {{host}}."

alias say := say-hello

