import fastify from "fastify";

const server = fastify({
	logger: true,
});

server.get("/", (request, reply) => {
	reply.send("hi");
});

server.listen({ port: 3000 }, (err) => {
	if (err) {
		server.log.error(err);
		process.exit(1);
	}
});
