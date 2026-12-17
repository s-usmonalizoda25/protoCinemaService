# protoCinemaService

Shared gRPC contracts for [CinemaProject](https://github.com/s-usmonalizoda25/CinemaProject):
`.proto` files and the Go code generated from them.

| Package | Service |
| --- | --- |
| `gen/user` | `UserService` — register, login, get and update a user |
| `gen/movie` | `MovieService` — movie CRUD |
| `gen/booking` | `BookingService` — create, get, list and cancel bookings |

## Regenerate code

Install `protoc`, then:

```bash
go install google.golang.org/protobuf/cmd/protoc-gen-go@latest
go install google.golang.org/grpc/cmd/protoc-gen-go-grpc@latest
make gen
```

Services import the generated code as a Go module:

```go
import userpb "github.com/s-usmonalizoda25/protoCinemaService/gen/user"
```
