workspace extends bookstore-system.dsl {
	model {
		// Deployment Diagram
		production = deploymentEnvironment "Production" {
			deploymentNode "Amazon Web Services" {
				tags "Amazon Web Services - AWS Cloud"

				route53 = infrastructureNode "Amazon Route 53" {
					description "Routes DNS requests."
					tags "Amazon Web Services - Route 53"
				}

				deploymentNode "Singapore" {
					description "ap-southeast-1"
					tags "Amazon Web Services - Region"

					cloudFront = infrastructureNode "Amazon CloudFront" {
						description "Forwards front-store requests."
						tags "Amazon Web Services - CloudFront"
					}

					deploymentNode "Amazon S3" {
						description "Hosts the Front-store Application."
						tags "Amazon Web Services - S3 on Outposts"

						frontStoreInstance = containerInstance frontStoreApplication
					}

					deploymentNode "Production VPC" {
						tags "Amazon Web Services - Virtual private cloud VPC"

						applicationLoadBalancer = infrastructureNode "Application Load Balancer" {
							description "Routes requests to services on EKS."
							tags "Amazon Web Services - Load Balancing"
						}

						deploymentNode "Amazon EKS" {
							tags "Amazon Web Services - Elastic Kubernetes Service"

							deploymentNode "private-net-a" {
								description "Private subnet"
								tag "Amazon Web Services - Private subnet"

								deploymentNode "ec2-a" {
									tags "Amazon Web Services - EC2"

									backOfficeInstance = containerInstance backOfficeApplication
									searchApiInstance = containerInstance searchApi
									adminWebApiInstance = containerInstance adminWebApi
									publicWebApiInstance = containerInstance publicWebApi
									containerInstance publisherRecurrentUpdater
								}
							}

							deploymentNode "private-net-b" {
								description "Private subnet"
								tags "Amazon Web Services - Private subnet"

								deploymentNode "ec2-b" {
									tags "Amazon Web Services - EC2"

									containerInstance bookEventConsumer
									containerInstance bookEventSystem
								}

								deploymentNode "Amazon RDS" {
									description "PostgreSQL for the Bookstore Database."
									tags "Amazon Web Services - RDS"

									containerInstance bookstoreDatabase
								}

								deploymentNode "Amazon OpenSearch" {
									description "Search Database."
									tags "Amazon Web Services - OpenSearch Service"

									containerInstance searchDatabase
								}
							}
						}
					}
				}
			}

			// Relationship between Deployment Nodes
			route53 -> cloudFront "Routes front-store DNS" "DNS"
			route53 -> applicationLoadBalancer "Routes DNS requests" "DNS"
			cloudFront -> frontStoreInstance "Forwards requests to" "HTTPS"
			applicationLoadBalancer -> backOfficeInstance "Forwards requests to" "HTTPS"
			applicationLoadBalancer -> searchApiInstance "Forwards requests to" "HTTPS"
			applicationLoadBalancer -> adminWebApiInstance "Forwards requests to" "HTTPS"
			applicationLoadBalancer -> publicWebApiInstance "Forwards requests to" "HTTPS"
		}
	}

	views {
		// Deployment Diagram
		deployment bookstoreSystem production "ProductionDeployment" "Production deployment on AWS (ap-southeast-1)" {
			include *
			autoLayout lr 400 300
		}

		theme "https://raw.githubusercontent.com/structurizr/structurizr/main/structurizr-themes/amazon-web-services-2025.07/theme.json"

		styles {
			element "Dynamic Element" {
				background #ffffff
			}
		}
	}
}
