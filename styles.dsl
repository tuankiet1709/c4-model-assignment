styles {
	element "Person" {
		shape Person
		background #08427b
		color #ffffff
	}
	element "Software System" {
		background #1168bd
		color #ffffff
	}
	element "External System" {
		background #999999
		color #ffffff
	}
	element "Container" {
		background #438dd5
		color #ffffff
	}
	element "Component" {
		background #85bbf0
		color #000000
	}
	element "Database" {
		shape Cylinder
		background #438dd5
		color #ffffff
	}
	element "Web Browser" {
		shape WebBrowser
	}
	element "Deployment Node" {
		background #000000
		color #ffffff
		stroke #ffffff
	}
	element "Infrastructure Node" {
		background #000000
		color #ffffff
		stroke #ffffff
	}
	element "Dynamic Element" {
		background #ffffff
	}
	relationship "Relationship" {
		dashed false
	}
	relationship "Async Request" {
		dashed true
	}
}
