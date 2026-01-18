run:
	java -jar wiremock-jre8-standalone-2.35.0.jar --port 8089 --global-response-templating

run-verbose:
	java -jar wiremock-jre8-standalone-2.35.0.jar --port 8089 --verbose --global-response-templating

run-postman:
	newman run postman/Wiremock.postman_collection.json -e postman/Wiremock.variables_postman.json

