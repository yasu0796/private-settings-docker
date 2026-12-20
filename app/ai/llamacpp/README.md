# llama.cpp

- [ggml-org/llama.cpp: LLM inference in C/C++](https://github.com/ggml-org/llama.cpp)
- [llama.cpp/docs/docker.md at master · ggml-org/llama.cpp](https://github.com/ggml-org/llama.cpp/blob/master/docs/docker.md)

## Port

The standalone version runs on port 9931, while the Docker version runs on port 8080.

Setting `LLAMA_ARG_PORT` would cause the health check to fail, the Docker port publishing settings are used to translate the ports.
