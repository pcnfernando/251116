import ballerina/ai;
import ballerina/http;

listener ai:Listener HRListener = new (listenOn = check http:getDefaultListener());

service /HR on HRListener {
    private final ai:Agent HRAgent;

    function init() returns error? {
        self.HRAgent = check new (
            systemPrompt = {role: string ``, instructions: string ``}, model = HRModel, tools = []
        );
    }

    resource function post chat(@http:Payload ai:ChatReqMessage request) returns ai:ChatRespMessage|error {
        string stringResult = check self.HRAgent.run(request.message, request.sessionId);
        return {message: stringResult};
    }
}
