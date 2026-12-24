# Linux Kingdom Architecture

## 1. System Overview

Linux Kingdom is a command-line Linux systems simulator written in C. It models services, resources,
networks, containers and clusters using application-managed state. Its initial version does not 
replace the Linux kernel or start real services.

The architecture separates user input, coordination, feature behaviour and state. 
This helps us add features independently and test them without tying everything to the command-line 
interface.

## 2. Architecture Layers

1. **CLI (`src/cli/`)**: Parses commands, validates their syntax and formats responses.It does not directly edit simulated state.
2. **Core engine (`src/core/`)**: Coordinates requests and applies shared policies, such as simulated resource limits, when those features exist.
3. **Feature modules (`src/services/`, `src/network/`, `src/container/`, `src/cluster/`)**: Own feature-specific rules and operations.
4. **Simulated state**: C data structures owned by the appropriate modules. For example, the service manager maintains service names, IDs and lifecycle states.

The state layer is a logical responsibility, not necessarily a separate directory in the first version.

## 3. Module Responsibilities

| Module | Responsibility |
| --- | --- |
| CLI | Interpret user commands and display results and errors. |
| Core | Route requests and coordinate cross-module behaviour. |
| Services | Create, start, stop and list simulated services; enforce valid lifecycle transitions. |
| Resources (planned) | Track simulated memory and CPU budgets. |
| Network (planned) | Model nodes, links and packet routing. |
| Container (planned) | Model container lifecycle and isolation concepts. |
| Cluster (planned) | Model nodes, workloads, placement and recovery. |
| Yocto-inspired build component (planned) | Model recipes, layers, packages and image assembly. |

## 4. Command Execution Flow

Example command: `kingdom start nginx`

1. The CLI parses the operation `start` and argument `nginx`.
2. The core engine forwards the request to the service manager.
3. The service manager looks up `nginx` and checks whether starting it is a valid state transition.
4. If valid, the service manager updates its simulated state to `RUNNING`; otherwise it returns an error such as `ALREADY_RUNNING` or `NOT_FOUND`.
5. The result returns through the core engine to the CLI.
6. The CLI prints a user-friendly message.

**Design rule:** The service manager decides whether a service is already running. The CLI displays the result but does not make that decision.

## 5. Initial Design Decisions

- **C language**: Learn structs, pointers, memory ownership and modular interfaces.
- **Header/source separation**: Public declarations live in `include/`; implementations live in `src/`.
- **CLI separated from logic**: Feature modules can later be tested without interactive input.
- **In-memory simulation first**: Begin with deterministic service states before introducing real Linux system calls.
- **Incremental scope**: Start with one command-line executable and a small service representation; extend only after tests pass.
- **Errors are explicit**: Operations should report results rather than silently changing state.

## 6. Future Extensions

After the service simulator works, add simulated resource accounting and networking. Then model container lifecycle and basic cluster scheduling. The embedded phase will introduce a Yocto-inspired recipe and image workflow. Real Linux APIs, containers and Yocto tools may be explored through separate labs; their behaviour must not be confused with simulation.

## 7. Current Status

**Phase 0: Foundation.** Repository folders and README have been created. This document records the intended design; feature modules and commands are not yet implemented.

