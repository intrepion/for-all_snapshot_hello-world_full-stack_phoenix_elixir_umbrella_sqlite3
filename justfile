ci-test:
    cd hello_world_umbrella && mix test

initial_create:
    @if [ -d "hello_world_umbrella" ]; then \
        echo "Error: hello_world_umbrella directory exists"; \
        exit 1; \
    fi; \
    mix phx.new hello_world --database sqlite3 --umbrella

initial_destroy:
    rm -rf hello_world_umbrella

install:
    cd hello_world_umbrella && mix setup

run:
    cd hello_world_umbrella && mix phx.server
