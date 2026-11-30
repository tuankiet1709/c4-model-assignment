workspace {
	model {
		// People/Actors
		publicUser = person "Public User" "A visitor who browses and purchases books without an account." "User"
		authorizedUser = person "Authorized User" "A registered user who searches books and places orders." "User"
		internalUser = person "Internal User" "A staff user who manages books and purchases." "User"
		developer = person "Developer" "Commits and pushes changes to the source code repository." "User"

		// Software Systems
		bookstoreSystem = softwareSystem "Bookstore System" "Lets public and authorized users find and buy books, and lets internal users manage the catalog and purchases."
		cicdWorkflow = softwareSystem "CI/CD Workflow" "Builds and deploys the Bookstore System with AWS services."

		// External Software Systems
		identityProviderSystem = softwareSystem "Identity Provider System" "Authorizes authorized users and internal users." "External System"
		publisherSystem = softwareSystem "Publisher System" "Provides published book details to the bookstore." "External System"
		shippingService = softwareSystem "Shipping Service" "Delivers purchased books to customers." "External System"
	}

	views {
		!include ../styles.dsl
	}
}
