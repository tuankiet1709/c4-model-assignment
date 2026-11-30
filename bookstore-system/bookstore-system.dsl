workspace extends system-catalog.dsl {
	name "Bookstore System"
	description "C4 model of the Bookstore System."

	model {
		!element bookstoreSystem {
			// Level 2: Containers
			frontStoreApplication = container "Front-store Application" "Bookstore functions for public and authorized users. Searches books and places orders." "JavaScript, React" "Web Browser"
			backOfficeApplication = container "Back-office Application" "Administration functions for internal users." "JavaScript, React" "Web Browser"
			searchApi = container "Search API" "Lets authorized users search books over HTTPS. Requests are authorized by the Identity Provider System." "Go"
			publicWebApi = container "Public Web API" "Lets public users search books and place orders over HTTPS." "Go"
			adminWebApi = container "Admin Web API" "Lets internal users manage books and purchases over HTTPS. Requests are authorized by the Identity Provider System." "Go" {
				// Level 3: Components
				bookService = component "Book Service" "Administers book details. Reads and writes the Bookstore Database." "Go"
				authorizer = component "Authorizer" "Authorizes internal users with the Identity Provider System." "Go"
				bookEventsPublisher = component "Book Events Publisher" "Publishes book events to the Book Event System." "Go"
			}
			searchDatabase = container "Search Database" "Stores searchable book data produced by the Book Event Consumer." "Elasticsearch" "Database"
			bookstoreDatabase = container "Bookstore Database" "Stores books, orders, and purchases." "PostgreSQL" "Database"
			bookEventSystem = container "Book Event System" "Receives book events and forwards them to the Book Event Consumer." "Apache Kafka 3.0"
			bookEventConsumer = container "Book Event Consumer" "Handles book update events and writes them to the Search Database." "Go"
			publisherRecurrentUpdater = container "Publisher Recurrent Updater" "Listens to the Publisher System and sends book changes to the Admin Web API." "Go"
		}

		!element cicdWorkflow {
			// Dynamic Diagram
			sourceCodeRepository = container "Source Code Repository" "Stores the Bookstore System source code." "Git"
			codePipeline = container "AWS CodePipeline" "Builds and deploys after a repository webhook." "AWS CodePipeline" "Amazon Web Services - CodePipeline"
			codeBuild = container "AWS CodeBuild" "Builds and tags a Docker image, then pushes it to Amazon ECR." "AWS CodeBuild" "Amazon Web Services - CodeBuild"
			containerRegistry = container "Amazon ECR" "Stores the container image tagged with the commit hash." "Amazon ECR" "Amazon Web Services - Elastic Container Registry"
			eksCluster = container "Amazon EKS" "Runs the deployed container image." "Amazon EKS" "Amazon Web Services - Elastic Container Service"
		}

		// Relationship between Users and Containers
		publicUser -> frontStoreApplication "Browses and purchases books" "HTTPS"
		authorizedUser -> frontStoreApplication "Searches books and places orders" "HTTPS"
		internalUser -> backOfficeApplication "Manages books and purchases" "HTTPS"

		// Relationship between Containers
		frontStoreApplication -> publicWebApi "Searches books and places orders" "JSON/HTTPS"
		frontStoreApplication -> searchApi "Searches books. This call happens only when the user is authorized" "JSON/HTTPS"
		searchApi -> searchDatabase "Reads book search data"
		publicWebApi -> bookstoreDatabase "Reads and writes books and orders"
		bookEventSystem -> bookEventConsumer "Forwards book events" {
			tags "Async Request"
		}
		bookEventConsumer -> searchDatabase "Writes searchable book data"

		// Relationship between Containers and External Software Systems
		searchApi -> identityProviderSystem "Authorizes the user" "JSON/HTTPS"
		publicWebApi -> shippingService "Requests delivery of purchased books" "JSON/HTTPS"
		publisherSystem -> publisherRecurrentUpdater "Sends published book updates" {
			tags "Async Request"
		}

		// Relationship between Components
		backOfficeApplication -> bookService "Manages books and purchases" "JSON/HTTPS"
		publisherRecurrentUpdater -> bookService "Updates book changes" "JSON/HTTPS"
		bookService -> authorizer "Authorizes the request"
		bookService -> bookstoreDatabase "Reads and writes book and purchase data"
		bookService -> bookEventsPublisher "Asks to publish book events"

		// Relationship between Components and Other Containers
		authorizer -> identityProviderSystem "Authorizes internal users" "JSON/HTTPS"
		bookEventsPublisher -> bookEventSystem "Publishes book events" {
			tags "Async Request"
		}

		// Dynamic Diagram
		developer -> sourceCodeRepository "Commits and pushes changes"
		sourceCodeRepository -> codePipeline "Webhook triggers the pipeline"
		codePipeline -> codeBuild "Downloads the source code and starts the build"
		codeBuild -> containerRegistry "Pushes the image tagged with the commit hash"
		codeBuild -> codePipeline "Returns the build result"
		codePipeline -> eksCluster "Deploys the image"
	}

	views {
		// Level 1
		systemContext bookstoreSystem "SystemContext" {
			include *
			autoLayout lr
		}

		// Level 2
		container bookstoreSystem "Containers" {
			include *
			autoLayout lr
		}

		// Level 3
		component adminWebApi "Components" {
			include *
			autoLayout lr
		}

		// Dynamic Diagram
		dynamic cicdWorkflow "CiCdWorkflow" "CI/CD workflow using AWS services" {
			developer -> sourceCodeRepository "Commits and pushes changes"
			sourceCodeRepository -> codePipeline "Webhook triggers CodePipeline"
			codePipeline -> codeBuild "Downloads the source code and starts the build"
			codeBuild -> containerRegistry "Builds the image, tags it with the commit hash, and pushes it"
			codeBuild -> codePipeline "Returns the build result"
			codePipeline -> eksCluster "Deploys the image on Amazon EKS"
			autoLayout lr
		}
	}
}
