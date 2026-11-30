# Bookstore System — C4 Model Assignment

This workspace documents the **Bookstore System** with the [C4 model](https://c4model.com/), written as [Structurizr DSL](https://docs.structurizr.com/dsl).

The system lets a **public user** browse and buy books, an **authorized user** search the catalog and place orders, and an **internal user** manage books and purchases. It uses an external **Identity Provider System** for authorization, collects book details from an external **Publisher System**, and asks a third-party **Shipping Service** to deliver orders.

## Requirements

The assignment is to document the Bookstore System with the C4 model. The full brief is in [Requirements](assignments.md). It asks for these views:

- **System context.** Three users (Public, Authorized, and Internal), plus the Identity Provider System, the Publisher System, and the Shipping Service.
- **Containers.** The technologies and how the pieces connect: React front-store and back-office, Go APIs, PostgreSQL, Elasticsearch, Apache Kafka 3.0, the Book Event Consumer, and the Publisher Recurrent Updater. Only an authorized user searches through the Search API, and only an internal user manages books through the Admin Web API.
- **Components.** Inside the Admin Web API: Book Service, Authorizer, and Book Events Publisher.
- **Deployment (optional).** Production on AWS EKS in Singapore (`ap-southeast-1`), with Route 53, an application load balancer, CloudFront, S3, private subnets `private-net-a` and `private-net-b`, RDS, and OpenSearch. The Identity Provider System and the Publisher System are left out of this diagram.
- **Dynamic (optional).** The CI/CD path from a developer commit through CodePipeline, CodeBuild, Amazon ECR, and Amazon EKS.

## Quick Start

The diagrams are viewed with Structurizr Local. Docker is the only dependency.

Open a terminal in this repository, the directory that contains `workspace.dsl`, and start Structurizr:

```bash
docker run -it --rm -p 8080:8080 -v "$PWD":/usr/local/structurizr structurizr/structurizr local
```

The first run downloads the image. Leave this terminal open, then open [http://localhost:8080](http://localhost:8080).

If that command stops with `Data directory /usr/local/structurizr is not writable`, the image is running as its own user and that user cannot write to this folder. Run the same command as your user instead:

```bash
docker run -it --rm -p 8080:8080 --user "$(id -u):$(id -g)" -v "$PWD":/usr/local/structurizr structurizr/structurizr local
```

`$(id -u)` and `$(id -g)` are your user and group ids, so Structurizr can write its local files into the repository.

The workspace has five views:

- System Context
- Containers
- Components
- Production Deployment
- CI/CD Workflow

Use the diagram list in the left panel to switch views. Press `Ctrl+C` in the terminal to stop.

Change a `.dsl` file, then refresh the browser. Structurizr reloads the workspace on its own.

| Change | File |
| --- | --- |
| People or software systems | `bookstore-system/system-catalog.dsl` |
| Containers, components, or relationships | `bookstore-system/bookstore-system.dsl` |
| AWS deployment | `bookstore-system/workspace.dsl` |
| Colors and shapes | `styles.dsl` |

## Diagrams

### System context

The three users, the Bookstore System, and the three external systems.

![System context](materials/SystemContext-dark.png)
![System context key](materials/SystemContext-dark-key.png)

### Containers

React front-store and back-office, the Go APIs, PostgreSQL, Elasticsearch, Kafka, and the Go event worker and publisher updater.

![Containers](materials/Containers-dark.png)
![Containers key](materials/Containers-dark-key.png)

### Components

Admin Web API: Book Service, Authorizer, and Book Events Publisher.

![Components](materials/Components-dark.png)
![Components key](materials/Components-dark-key.png)

### Deployment

Production on AWS in Singapore (`ap-southeast-1`): Route 53, CloudFront, S3, an ALB, and EKS workers in `private-net-a` and `private-net-b`.

The Identity Provider System and the Publisher System stay outside this diagram. Their workloads are external.

The Publisher Recurrent Updater is not given a host in the deployment notes. It runs on `ec2-a` with the other Go services that call the Admin Web API.

![Production deployment](materials/Deployment-dark.png)
![Production deployment key](materials/Deployment-dark-key.png)

### CI/CD workflow

CI/CD from a source commit through CodePipeline, CodeBuild, Amazon ECR, and Amazon EKS.

![CI/CD workflow](materials/CiCdWorkflow-dark.png)
![CI/CD workflow key](materials/CiCdWorkflow-dark-key.png)

## Layout

- `workspace.dsl` — workspace entry point
- `bookstore-system/system-catalog.dsl` — people and software systems
- `bookstore-system/bookstore-system.dsl` — containers, components, relationships, and views
- `bookstore-system/workspace.dsl` — production deployment
- `styles.dsl` — shared element styles

## More Reference Resources
- [Structurizr Document Reference](https://docs.structurizr.com/)
- [Structurizr Example](https://docs.structurizr.com/dsl/example)
- [Structurizr Github](https://github.com/structurizr)